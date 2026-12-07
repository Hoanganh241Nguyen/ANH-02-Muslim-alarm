part of '../tasbih_page.dart';

class _TasbihAppBar extends StatelessWidget {
  const _TasbihAppBar({required this.onAddDhikr, required this.onReset});

  final VoidCallback onAddDhikr;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final accent = _tasbihAccent(context);
    return AppTopBar(
      title: AppLocalizations.of(context).tasbih,
      titleColor: accent,
      padding: EdgeInsets.zero,
      actions: [
        AppTopBarIcon(
          icon: Icons.blur_circular_rounded,
          color: _tasbihInk(context),
          tooltip: AppLocalizations.of(context).skinChooseBeads,
          onTap: () => SkinPage.open(context, initialTab: 1),
        ),
        AppTopBarIcon(
          icon: AppIcons.add,
          color: _tasbihInk(context),
          onTap: onAddDhikr,
        ),
        AppTopBarIcon(
          icon: AppIcons.refresh,
          color: _tasbihInk(context),
          onTap: onReset,
        ),
        const AppSettingsButton(),
      ],
    );
  }
}
