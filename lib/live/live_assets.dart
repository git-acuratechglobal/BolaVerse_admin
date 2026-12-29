import 'package:country_flags/country_flags.dart';
import 'package:country_picker/country_picker.dart' show CountryService;
import 'package:flutter/material.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/live/web_image.dart';

/// Mirrors `Documents/Bola Versa/BolaVerse/lib/core/utils/competition_icon.dart`.
String competitionIconAsset(String? country) => switch (country) {
      'England' => 'assets/images/primier.png',
      'Indonesia' => 'assets/flags/indonesia.png',
      'Malaysia' => 'assets/flags/malaysia.png',
      _ => 'assets/images/cup.png',
    };

/// Mirrors `Documents/Bola Versa/BolaVerse/lib/core/utils/league_logo.dart`.
String? leagueLogoUrl(String? avatarKey) => avatarKey == null || avatarKey.isEmpty
    ? null
    : 'https://firebasestorage.googleapis.com/v0/b/bolaverse1.firebasestorage.app'
        '/o/custom_leagues_logo%2F$avatarKey.png?alt=media';

/// Displays a competition's network logo if available, otherwise falls back to
/// the exact local country flag / trophy asset used by the BolaVerse mobile app.
class CompetitionIconBadge extends StatelessWidget {
  const CompetitionIconBadge({
    super.key,
    required this.country,
    this.logoUrl,
    this.size = 24,
  });

  final String? country;
  final String? logoUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fallbackAsset = competitionIconAsset(country);
    final hasNetwork = logoUrl != null && logoUrl!.startsWith('http');
    final assetWidget = Image.asset(
      fallbackAsset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(
        Icons.public_rounded,
        size: size * 0.8,
        color: AppColors.accent,
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.25),
      child: SizedBox(
        width: size,
        height: size,
        child: hasNetwork
            ? PlatformNetworkImage(
                url: logoUrl!,
                width: size,
                height: size,
                fit: BoxFit.contain,
                fallback: assetWidget,
              )
            : assetWidget,
      ),
    );
  }
}

/// CORS-safe circular user avatar using `PlatformNetworkImage` (native HTML
/// `<img>` on Web) with a clean initial letter fallback and optional tap-to-view
/// full-screen image preview.
class UserAvatarBadge extends StatelessWidget {
  const UserAvatarBadge({
    super.key,
    required this.name,
    this.photoUrl,
    this.radius = 17,
    this.allowPreview = true,
  });

  final String name;
  final String? photoUrl;
  final double radius;
  final bool allowPreview;

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    final initial = name.trim().isEmpty ? '?' : name.trim().characters.first.toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.accentSoft,
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: TextStyle(
          color: AppColors.accent,
          fontSize: radius * 0.75,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    final url = photoUrl?.trim() ?? '';
    if (!url.startsWith('http')) return fallback;
    final avatar = ClipOval(
      child: PlatformNetworkImage(
        url: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        fallback: fallback,
      ),
    );
    if (!allowPreview) return avatar;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            IgnorePointer(child: avatar),
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _showFullImagePreview(context, name: name, url: url),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showFullImagePreview(
  BuildContext context, {
  required String name,
  required String url,
}) {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.88),
    builder: (ctx) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(24),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560, maxHeight: 560),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    color: AppColors.backgroundCard,
                    child: PlatformNetworkImage(
                      url: url,
                      width: 520,
                      height: 520,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '@$name',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              tooltip: 'Close',
              style: IconButton.styleFrom(
                backgroundColor: AppColors.backgroundCard,
                foregroundColor: AppColors.textPrimary,
              ),
              onPressed: () => Navigator.of(ctx).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Displays a custom league logo from Firebase Storage using `avatarKey`,
/// falling back to the BolaVerse trophy icon.
class LeagueLogoBadge extends StatelessWidget {
  const LeagueLogoBadge({
    super.key,
    this.avatarKey,
    this.size = 32,
  });

  final String? avatarKey;
  final double size;

  @override
  Widget build(BuildContext context) {
    final url = leagueLogoUrl(avatarKey);
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.25)),
      ),
      child: Icon(Icons.emoji_events_rounded, size: size * 0.54, color: AppColors.accent),
    );

    if (url == null) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.3),
      child: PlatformNetworkImage(
        url: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        fallback: fallback,
      ),
    );
  }
}

/// Mirrors `Documents/Bola Versa/BolaVerse/lib/features/leagues/presentation/models/league_model.dart`.
/// Resolves a stored profile nationality (country name like "Denmark" or legacy
/// demonym like "Thai") to an ISO country code for rendering flags.
String? nationalityToCountryCode(String? nationality) {
  if (nationality == null || nationality.trim().isEmpty) return null;
  final trimmed = nationality.trim();
  final byName = CountryService().findByName(trimmed)?.countryCode;
  if (byName != null && byName.isNotEmpty) return byName;
  const map = {
    'Bruneian': 'BN',
    'Cambodian': 'KH',
    'Indonesian': 'ID',
    'Lao': 'LA',
    'Malaysian': 'MY',
    'Myanmarese': 'MM',
    'Filipino': 'PH',
    'Singaporean': 'SG',
    'Thai': 'TH',
    'Vietnamese': 'VN',
    'Timorese': 'TL',
    'English': 'GB-ENG',
    'French': 'FR',
    'American': 'US',
    'Danish': 'DK',
  };
  return map[trimmed];
}

/// Renders the rectangular country flag using `country_flags` — identical to
/// `NationalityFlag` in the BolaVerse mobile app — so Thai, Denmark, Argentina,
/// Indonesia, and every other nationality renders cleanly.
class CountryFlagChip extends StatelessWidget {
  const CountryFlagChip({
    super.key,
    required this.country,
    this.width = 22,
    this.height = 15,
  });

  final String? country;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final code = nationalityToCountryCode(country);
    if (code == null || code.isEmpty) return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: CountryFlag.fromCountryCode(
        code,
        theme: ImageTheme(width: width, height: height),
      ),
    );
  }
}
