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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          Expanded(
            child: Text(
              context.l10n.languageLabel,
              style: const TextStyle(
                color: AppColors.onSurface,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.surface.withValues(alpha: 0.7),
              border: Border.all(
                color: AppColors.onSurface.withValues(alpha: 0.08),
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
                          ref
                              .read(localeProvider.notifier)
                              .setLocaleCode(opt.code);
                        }
                      },
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        curve: Curves.easeOut,
                        constraints: const BoxConstraints(
                          minWidth: 42,
                          minHeight: 36,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9),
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
                            letterSpacing: 0.5,
                            color: isSelected
                                ? AppColors.accent
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
