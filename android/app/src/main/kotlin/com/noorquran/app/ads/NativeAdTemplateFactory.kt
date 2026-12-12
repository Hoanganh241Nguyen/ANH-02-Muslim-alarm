package com.noorquran.app.ads

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.BitmapDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.view.LayoutInflater
import android.view.View
import android.widget.ImageView
import android.widget.TextView
import com.google.android.gms.ads.nativead.MediaView
import com.google.android.gms.ads.nativead.NativeAd
import com.google.android.gms.ads.nativead.NativeAdView
import com.noorquran.app.R
import io.flutter.plugins.googlemobileads.NativeAdFactory

class NativeAdTemplateFactory(
    private val context: Context,
    private val layoutResId: Int,
) : NativeAdFactory {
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
            val icon = nativeAd.icon?.drawable
            // Many ads come without an icon: a template with no picture of its own
            // shows the ad's image there, so the brand is never missing.
            val image = if (icon == null && mediaView == null) pictureOf(nativeAd) else null
            iconView.setImageDrawable(icon ?: image)
            iconView.visibility = if (icon ?: image == null) View.GONE else View.VISIBLE
            if (image != null) adView.imageView = iconView else adView.iconView = iconView
        }

        if (mediaView != null) {
            val scaleType = if (layoutResId == R.layout.layout_native_template_fullscreen) {
                ImageView.ScaleType.FIT_CENTER
            } else if (layoutResId == R.layout.layout_native_template_small) {
                fillMediaTile(adView, nativeAd)
            } else {
                ImageView.ScaleType.CENTER_CROP
            }
            mediaView.setImageScaleType(scaleType)
            adView.mediaView = mediaView
        }
        if (layoutResId == R.layout.layout_native_template_small) {
            val advertiserView = adView.findViewById<TextView>(R.id.ad_advertiser)
            val advertiser = nativeAd.advertiser?.takeIf { it.isNotBlank() }
            advertiserView.text = advertiser ?: nativeAd.store.orEmpty()
            if (advertiser != null) {
                adView.advertiserView = advertiserView
            } else {
                adView.storeView = advertiserView
            }
            fitBody(adView.findViewById(R.id.ad_texts), headlineView, bodyView)
        }

        adView.setNativeAd(nativeAd)
        return adView
    }

    private fun pictureOf(nativeAd: NativeAd): Drawable? =
        nativeAd.images.firstNotNullOfOrNull { it.drawable } ?: nativeAd.mediaContent?.mainImage

    /// The picture tile of the list template. A nearly square picture fills it; a wide or
    /// tall one is cropped by no more than the 20% AdMob allows, over a blurred copy of
    /// itself. Without a picture or video, the tile shows the icon, or goes away.
    private fun fillMediaTile(adView: NativeAdView, nativeAd: NativeAd): ImageView.ScaleType {
        val tile = adView.findViewById<View>(R.id.ad_media_tile)
        val backdrop = adView.findViewById<ImageView>(R.id.ad_media_backdrop)
        tile.clipToOutline = true
        val picture = pictureOf(nativeAd)
        val hasVideo = nativeAd.mediaContent?.hasVideoContent() == true
        if (picture == null && !hasVideo) {
            val icon = nativeAd.icon?.drawable
            tile.visibility = if (icon == null) View.GONE else View.VISIBLE
            if (icon != null) {
                adView.findViewById<View>(R.id.ad_media).visibility = View.GONE
                adView.findViewById<View>(R.id.ad_app_icon).visibility = View.GONE
                backdrop.setImageDrawable(icon.constantState?.newDrawable()?.mutate() ?: icon)
                backdrop.alpha = 1f
                backdrop.visibility = View.VISIBLE
                adView.iconView = backdrop
            }
            return ImageView.ScaleType.FIT_CENTER
        }
        val ratio = nativeAd.mediaContent?.aspectRatio?.takeIf { it > 0f }
            ?: picture?.let { it.intrinsicWidth.toFloat() / it.intrinsicHeight.coerceAtLeast(1) }
            ?: 1f
        if (ratio in 0.8f..1.25f) return ImageView.ScaleType.CENTER_CROP
        if (picture != null) {
            backdrop.setImageDrawable(blurred(picture))
            backdrop.visibility = View.VISIBLE
        }
        // As large as the 20% allows: the tile cuts 10% off both ends. Never a video.
        if (!hasVideo) {
            val long = (adView.findViewById<View>(R.id.ad_media_tile).layoutParams.width * 1.25f).toInt()
            val media = adView.findViewById<View>(R.id.ad_media)
            media.layoutParams = media.layoutParams.apply {
                if (ratio > 1f) width = long else height = long
            }
        }
        return ImageView.ScaleType.FIT_CENTER
    }

    /// A few pixels of [picture], smoothed when scaled up again: a cheap blur.
    private fun blurred(picture: Drawable): Drawable? = try {
        val bitmap = Bitmap.createBitmap(12, 12, Bitmap.Config.ARGB_8888)
        // A copy: drawing must not change the bounds of the one MediaView shows.
        val copy = picture.constantState?.newDrawable()?.mutate() ?: return null
        copy.setBounds(0, 0, 12, 12)
        copy.draw(Canvas(bitmap))
        BitmapDrawable(context.resources, bitmap).apply { isFilterBitmap = true }
    } catch (e: Exception) {
        null
    }

    /// Gives the body as many lines (2 at most) as the headline leaves room for, so no line
    /// is cut in half, also with a large system font.
    private fun fitBody(texts: View, headline: TextView, body: TextView) {
        if (body.visibility != View.VISIBLE) return
        texts.addOnLayoutChangeListener { view, _, top, _, bottom, _, _, _, _ ->
            val gap = (2 * context.resources.displayMetrics.density).toInt()
            val lines = ((bottom - top - headline.height - gap) / body.lineHeight).coerceIn(0, 2)
            val visibility = if (lines == 0) View.GONE else View.VISIBLE
            if (body.maxLines == lines.coerceAtLeast(1) && body.visibility == visibility) {
                return@addOnLayoutChangeListener
            }
            view.post {
                body.maxLines = lines.coerceAtLeast(1)
                body.visibility = visibility
            }
        }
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
