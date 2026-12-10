import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:gap/gap.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/models/adhan_sound.dart';
import '../../../../core/services/native_adhan_service.dart';
import '../../../../core/theming/app_color.dart';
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
    final l10n = context.l10n;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D1220),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border(
          top: BorderSide(
            color: accentColor.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 44.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          Gap(18.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.music_note_rounded,
                  color: accentColor,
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
                        color: Colors.white,
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Gap(2.h),
                    Text(
                      l10n.chooseAdhanSoundHint,
                      style: context.adaptiveFont(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(18.h),
          ...AdhanSound.all.map((sound) {
            final bool isSelected = sound.id == _selectedId;
            final bool isPlaying = sound.id == _playingId;

            return Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: InkWell(
                borderRadius: BorderRadius.circular(14.r),
                onTap: () => _selectSound(sound),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF121829),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: isPlaying
                          ? AppColors.primaryEmerald
                          : isSelected
                          ? accentColor
                          : Colors.white.withValues(alpha: 0.06),
                      width: (isSelected || isPlaying) ? 1.4 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: isSelected
                            ? accentColor
                            : Colors.white.withValues(alpha: 0.35),
                        size: 22.clampSp(),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sound.localizedName(l10n),
                              style: context.adaptiveFont(
                                color: isSelected ? accentColor : Colors.white,
                                fontSize: 14.5.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(2.h),
                            Text(
                              sound.localizedSubtitle(l10n),
                              style: context.adaptiveFont(
                                color: Colors.white.withValues(alpha: 0.5),
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      InkWell(
                        borderRadius: BorderRadius.circular(24.r),
                        onTap: () => _togglePreview(sound),
                        child: Container(
                          width: 38.w,
                          height: 38.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isPlaying
                                ? AppColors.primaryEmerald.withValues(
                                    alpha: 0.18,
                                  )
                                : accentColor.withValues(alpha: 0.14),
                            border: Border.all(
                              color: isPlaying
                                  ? AppColors.primaryEmerald
                                  : accentColor.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Icon(
                            isPlaying
                                ? Icons.stop_rounded
                                : Icons.play_arrow_rounded,
                            color: isPlaying
                                ? AppColors.primaryEmerald
                                : accentColor,
                            size: 22.clampSp(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          Gap(14.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _handleBack,
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 13.h),
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    l10n.backButton,
                    style: context.adaptiveFont(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: _handleSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryEmerald,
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
          ),
        ],
      ),
    );
  }
}
