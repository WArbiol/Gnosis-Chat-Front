import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gnosis_chat/core/constants/app_colors.dart';
import 'package:gnosis_chat/core/l10n/l10n_extensions.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';

/// Discrete, elegant PT / ES / EN language switcher used on LoginScreen (compact)
/// and ProfileBottomSheet (tile).
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({
    super.key,
    this.compact = false,
  });

  final bool compact;

  static const _options = [
    (code: 'pt', shortLabel: 'PT', fullLabel: 'Português'),
    (code: 'es', shortLabel: 'ES', fullLabel: 'Español'),
    (code: 'en', shortLabel: 'EN', fullLabel: 'English'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeState = ref.watch(localeProvider);
    final activeCode = localeState.languageCode;

    if (compact) {
      return _buildCompactPill(context, ref, activeCode);
    }

    return _buildProfileTile(context, ref, activeCode);
  }

  Widget _buildCompactPill(
    BuildContext context,
    WidgetRef ref,
    String activeCode,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: Colors.white.withValues(alpha: 0.06),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 0.8,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: _options.map((opt) {
              final isSelected = activeCode == opt.code;
              return Semantics(
                button: true,
                selected: isSelected,
                label: opt.fullLabel,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      if (!isSelected) {
                        ref.read(localeProvider.notifier).setLocaleCode(opt.code);
                      }
                    },
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 36,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: isSelected
                            ? AppColors.accent.withValues(alpha: 0.2)
                            : Colors.transparent,
                        border: isSelected
                            ? Border.all(
                                color: AppColors.accent.withValues(alpha: 0.45),
                                width: 0.8,
                              )
                            : null,
                      ),
                      child: Text(
                        opt.shortLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          letterSpacing: 0.6,
                          color: isSelected
                              ? AppColors.accent
                              : AppColors.onSurfaceVariant.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile(
    BuildContext context,
    WidgetRef ref,
    String activeCode,
  ) {
    final activeOption = _options.firstWhere(
      (opt) => opt.code == activeCode,
      orElse: () => _options.first,
    );

    return Semantics(
      button: true,
      label: '${context.l10n.languageLabel}: ${activeOption.fullLabel}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showLanguageDialog(context),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: AppColors.surfaceVariant.withValues(alpha: 0.4),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.language_rounded,
                  size: 22,
                  color: AppColors.onSurface,
                ),
                const SizedBox(width: 14),
                Text(
                  context.l10n.languageLabel,
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  activeOption.fullLabel,
                  style: TextStyle(
                    color: AppColors.onSurfaceVariant.withValues(alpha: 0.85),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.onSurface.withValues(alpha: 0.4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const _LanguagePickerDialog(),
    );
  }
}

class _LanguagePickerDialog extends ConsumerWidget {
  const _LanguagePickerDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeCode = ref.watch(localeProvider).languageCode;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,
          tween: Tween<double>(begin: 0.92, end: 1.0),
          builder: (context, scale, child) => Transform.scale(
            scale: scale,
            child: child,
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 380),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.onSurface.withValues(alpha: 0.12),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.6),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accent.withValues(alpha: 0.14),
                    border: Border.all(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      width: 1.2,
                    ),
                  ),
                  child: const Icon(
                    Icons.language_rounded,
                    color: AppColors.accent,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  context.l10n.languageLabel,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 18),
                ...LanguageSelector._options.asMap().entries.map((entry) {
                  final index = entry.key;
                  final opt = entry.value;
                  final isSelected = activeCode == opt.code;

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: index < LanguageSelector._options.length - 1
                          ? 8
                          : 0,
                    ),
                    child: Semantics(
                      button: true,
                      selected: isSelected,
                      label: opt.fullLabel,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            if (!isSelected) {
                              ref
                                  .read(localeProvider.notifier)
                                  .setLocaleCode(opt.code);
                            }
                            Navigator.of(context).pop();
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            constraints: const BoxConstraints(minHeight: 52),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: isSelected
                                  ? AppColors.accent.withValues(alpha: 0.12)
                                  : AppColors.surfaceVariant.withValues(
                                      alpha: 0.4,
                                    ),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.accent.withValues(alpha: 0.38)
                                    : Colors.transparent,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  opt.fullLabel,
                                  style: TextStyle(
                                    color: isSelected
                                        ? AppColors.accent
                                        : AppColors.onSurface,
                                    fontSize: 15,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                if (isSelected)
                                  const Icon(
                                    Icons.check_rounded,
                                    size: 20,
                                    color: AppColors.accent,
                                  )
                                else
                                  Text(
                                    opt.shortLabel,
                                    style: TextStyle(
                                      color: AppColors.onSurfaceVariant
                                          .withValues(alpha: 0.55),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
