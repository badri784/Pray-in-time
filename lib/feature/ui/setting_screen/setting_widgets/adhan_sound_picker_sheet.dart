import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/models/adhan_sound.dart';
import '../../../../core/services/native_adhan_service.dart';
import '../../../../core/theming/app_palette.dart';
import '../../../../core/utils/responsive_helper.dart';

class AdhanSoundPickerSheet extends StatefulWidget {
  const AdhanSoundPickerSheet({
    super.key,
    required this.initialSelectedId,
    required this.onSoundSelected,
  });

  final String initialSelectedId;
  final ValueChanged<String> onSoundSelected;

  @override
  State<AdhanSoundPickerSheet> createState() => _AdhanSoundPickerSheetState();
}

class _AdhanSoundPickerSheetState extends State<AdhanSoundPickerSheet> {
  late String _selectedId;
  String? _playingId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialSelectedId;
    NativeAdhanService.setOnPreviewCompleted(() {
      if (mounted) {
        setState(() {
          _playingId = null;
        });
      }
    });
  }

  @override
  void dispose() {
    NativeAdhanService.setOnPreviewCompleted(null);
    NativeAdhanService.stopPreview();
    super.dispose();
  }

  void _selectSound(AdhanSound sound) {
    setState(() {
      _selectedId = sound.id;
    });
  }

  Future<void> _handleSave() async {
    await NativeAdhanService.stopPreview();
    await AdhanSound.saveSelectedId(_selectedId);
    if (!mounted) return;
    widget.onSoundSelected(_selectedId);
    Navigator.pop(context);
  }

  Future<void> _handleBack() async {
    await NativeAdhanService.stopPreview();
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _togglePreview(AdhanSound sound) async {
    if (_playingId == sound.id) {
      await NativeAdhanService.stopPreview();
      if (!mounted) return;
      setState(() {
        _playingId = null;
      });
    } else {
      await NativeAdhanService.previewAdhan(sound.id);
      if (!mounted) return;
      setState(() {
        _playingId = sound.id;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: p.sheetBg,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            border: Border(
              top: BorderSide(
                color: p.gold.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
          ),
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: p.textMuted.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
                Gap(18.h),
                const _SheetHeader(),
                Gap(18.h),
                ...AdhanSound.all.map(
                  (sound) => _SoundOptionTile(
                    sound: sound,
                    isSelected: sound.id == _selectedId,
                    isPlaying: sound.id == _playingId,
                    onSelect: () => _selectSound(sound),
                    onTogglePreview: () => _togglePreview(sound),
                  ),
                ),
                Gap(14.h),
                _SheetActionButtons(onBack: _handleBack, onSave: _handleSave),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: p.iconContainerBg,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(
            Icons.mosque_rounded,
            color: p.iconContainerFg,
            size: 22.clampSp(),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.chooseAdhanSound,
                style: context.adaptiveFont(
                  color: p.textPrimary,
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Gap(2.h),
              Text(
                l10n.chooseAdhanSoundHint,
                style: context.adaptiveFont(
                  color: p.textMuted,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SoundOptionTile extends StatelessWidget {
  const _SoundOptionTile({
    required this.sound,
    required this.isSelected,
    required this.isPlaying,
    required this.onSelect,
    required this.onTogglePreview,
  });

  final AdhanSound sound;
  final bool isSelected;
  final bool isPlaying;
  final VoidCallback onSelect;
  final VoidCallback onTogglePreview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    final Color cardColor = isSelected && !p.isDark
        ? const Color(0xFFFFFBF2)
        : p.card;
    final Color leadingBg = isSelected
        ? p.gold.withValues(alpha: 0.16)
        : p.iconContainerBg;
    final Color leadingFg = isSelected ? p.gold : p.iconContainerFg;
    final Color playBorderColor = isPlaying
        ? p.emerald
        : isSelected
        ? p.gold.withValues(alpha: 0.55)
        : p.cardBorder;
    final Color playFgColor = isPlaying
        ? p.emerald
        : isSelected
        ? p.gold
        : p.textPrimary;

    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Material(
        color: cardColor,
        shape: p.cardShape(
          radius: 14.r,
          borderColor: isPlaying
              ? p.emerald
              : isSelected
              ? p.gold
              : p.cardBorder,
          borderWidth: (isSelected || isPlaying) ? 1.4 : 1,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onSelect,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: leadingBg,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    Icons.mosque_rounded,
                    color: leadingFg,
                    size: 20.clampSp(),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sound.localizedName(l10n),
                        style: context.adaptiveFont(
                          color: p.textPrimary,
                          fontSize: 14.5.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(2.h),
                      Text(
                        sound.localizedSubtitle(l10n),
                        style: context.adaptiveFont(
                          color: p.textMuted,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Material(
                  color: isPlaying
                      ? p.emerald.withValues(alpha: 0.14)
                      : isSelected
                      ? p.gold.withValues(alpha: 0.1)
                      : p.card,
                  shape: CircleBorder(side: BorderSide(color: playBorderColor)),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onTogglePreview,
                    child: SizedBox(
                      width: 38.w,
                      height: 38.w,
                      child: Icon(
                        isPlaying
                            ? Icons.stop_rounded
                            : Icons.play_arrow_rounded,
                        color: playFgColor,
                        size: 22.clampSp(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetActionButtons extends StatelessWidget {
  const _SheetActionButtons({required this.onBack, required this.onSave});

  final VoidCallback onBack;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.palette;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onBack,
            style: OutlinedButton.styleFrom(
              backgroundColor: p.isDark ? Colors.transparent : p.card,
              padding: EdgeInsets.symmetric(vertical: 13.h),
              side: BorderSide(color: p.cardBorder),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              l10n.backButton,
              style: context.adaptiveFont(
                color: p.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: onSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: p.emerald,
              padding: EdgeInsets.symmetric(vertical: 13.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
            child: Text(
              l10n.saveButton,
              style: context.adaptiveFont(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
