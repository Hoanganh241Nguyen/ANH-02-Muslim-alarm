package com.noorquran.app.ads

import android.content.Context
import android.graphics.drawable.GradientDrawable
import android.view.LayoutInflater
import android.view.View
import android.widget.ImageView
import android.widget.TextView
import com.google.android.gms.ads.nativead.MediaView
import com.google.android.gms.ads.nativead.NativeAd
import com.google.android.gms.ads.nativead.NativeAdView
import com.noorquran.app.R
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

class NativeAdTemplateFactory(
    private val context: Context,
    private val layoutResId: Int,
) : GoogleMobileAdsPlugin.NativeAdFactory {
    override fun createNativeAd(
        nativeAd: NativeAd,
        customOptions: MutableMap<String, Any>?,
    ): NativeAdView {
        val adView = LayoutInflater.from(context)
            .inflate(layoutResId, null) as NativeAdView

        val headlineView = adView.findViewById<TextView>(R.id.ad_headline)
        val bodyView = adView.findViewById<TextView>(R.id.ad_body)
        val callToActionView = adView.findViewById<TextView>(R.id.ad_call_to_action)
        val iconView = adView.findViewById<ImageView?>(R.id.ad_app_icon)
        val mediaView = adView.findViewById<MediaView?>(R.id.ad_media)

        headlineView.text = nativeAd.headline
        adView.headlineView = headlineView

        if (nativeAd.body == null) {
            bodyView.visibility = View.GONE
        } else {
            bodyView.visibility = View.VISIBLE
            bodyView.text = nativeAd.body
        }
        adView.bodyView = bodyView

        if (nativeAd.callToAction == null) {
            callToActionView.visibility = View.GONE
        } else {
            callToActionView.visibility = View.VISIBLE
            callToActionView.text = nativeAd.callToAction
        }
        adView.callToActionView = callToActionView
        applySkinCta(callToActionView, customOptions)
        // Room at the end of the header for a button Dart draws over the ad
        // (Home's collapse button), so it never covers the headline.
        (customOptions?.get("headerEndInsetDp") as? Number)?.let { inset ->
            adView.findViewById<View?>(R.id.ad_header)?.setPaddingRelative(
                0, 0, (inset.toFloat() * context.resources.displayMetrics.density).toInt(), 0,
            )
        }
        // The "Ad" label of the dark language template follows the accent
        // too; the small template's stays white on its amber pill.
        if (layoutResId == R.layout.layout_native_template_language) {
            colorOf(customOptions?.get("ctaAccent"))?.let { accent ->
                adView.findViewById<TextView?>(R.id.ad_badge)?.setTextColor(accent)
            }
        }

        if (iconView != null) {
            // Round the icon to its background shape where the layout gives one.
            iconView.clipToOutline = iconView.background != null
            if (nativeAd.icon == null) {
                iconView.visibility = View.GONE
            } else {
                iconView.visibility = View.VISIBLE
                iconView.setImageDrawable(nativeAd.icon?.drawable)
            }
            adView.iconView = iconView
        }

        if (mediaView != null) {
            val scaleType = if (layoutResId == R.layout.layout_native_template_fullscreen) {
                ImageView.ScaleType.FIT_CENTER
            } else {
                ImageView.ScaleType.CENTER_CROP
            }
            mediaView.setImageScaleType(scaleType)
            adView.mediaView = mediaView
        }

        adView.setNativeAd(nativeAd)
        return adView
    }

    /// Paints the CTA in the selected skin's colors (sent from Dart by
    /// nativeCtaColors): the brand color on the light templates, the accent on
    /// the dark ones. Without colors the XML background stays.
    private fun applySkinCta(cta: TextView, options: Map<String, Any>?) {
        val dark = layoutResId == R.layout.layout_native_template_language ||
            layoutResId == R.layout.layout_native_template_fullscreen
        val fill = colorOf(options?.get(if (dark) "ctaAccent" else "ctaPrimary")) ?: return
        val text = colorOf(options?.get(if (dark) "ctaOnAccent" else "ctaOnPrimary"))
        val radiusDp = when (layoutResId) {
            R.layout.layout_native_template_fullscreen -> 26f
            R.layout.layout_native_template_language -> 12f
            else -> 10f
        }
        val density = context.resources.displayMetrics.density
        cta.background = GradientDrawable().apply {
            setColor(fill)
            cornerRadius = radiusDp * density
            // Outline in the skin's highlight color.
            colorOf(options?.get("ctaBorder"))?.let { border ->
                setStroke((1.5f * density).toInt().coerceAtLeast(1), border)
            }
        }
        if (text != null) cta.setTextColor(text)
    }

    // Dart ints arrive as Int or Long depending on their size.
    private fun colorOf(value: Any?): Int? = when (value) {
        is Int -> value
        is Long -> value.toInt()
        else -> null
    }
}
