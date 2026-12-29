import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_common.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_sidebar.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_stat_card.dart';
import 'package:bola_verse/live/live_assets.dart';
import 'package:bola_verse/live/live_data.dart';
import 'package:bola_verse/live/live_lists.dart';

class OverviewSection extends ConsumerWidget {
  const OverviewSection({super.key, this.onNavigate});
  final ValueChanged<AdminSection>? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final numberFmt = NumberFormat.decimalPattern();
    final userCountAsync = ref.watch(liveUserCountProvider);
    final leaguesAsync = ref.watch(liveLeaguesProvider);
    final compsAsync = ref.watch(competitionsProvider);
    final livePatchesAsync = ref.watch(liveMatchPatchesProvider);
    final playersAsync = ref.watch(liveOverviewPlayersProvider);

    final totalUsersText = userCountAsync.when(
      data: (n) => numberFmt.format(n),
      loading: () => '…',
      error: (_, __) => '-',
    );
    final totalLeaguesText = leaguesAsync.when(
      data: (list) => numberFmt.format(list.length),
      loading: () => '…',
      error: (_, __) => '-',
    );
    final activeCompsText = compsAsync.when(
      data: (list) => '${list.where((c) => c.isActive).length}',
      loading: () => '…',
      error: (_, __) => '-',
    );
    final livePatches = livePatchesAsync.valueOrNull ?? const <String, LiveMatchPatch>{};
    final liveMatchesList = livePatches.values.toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Overview & Analytics', style: Theme.of(context).textTheme.headlineLarge),
                    const SizedBox(height: 4),
                    const Text(
                      'Live snapshot of BolaVerse activity from Data Connect and real-time Firestore streams.',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Live KPI Stat Cards Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final cross = constraints.maxWidth > 900 ? 4 : (constraints.maxWidth > 480 ? 2 : 1);
              return GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cross,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 122,
                ),
                children: [
                  AdminStatCard(
                    label: 'Total users',
                    value: totalUsersText,
                    icon: Icons.people_alt_rounded,
                    onTap: onNavigate == null ? null : () => onNavigate!(AdminSection.users),
                  ),
                  AdminStatCard(
                    label: 'Active leagues',
                    value: totalLeaguesText,
                    icon: Icons.emoji_events_rounded,
                    onTap: onNavigate == null ? null : () => onNavigate!(AdminSection.leagues),
                  ),
                  AdminStatCard(
                    label: 'Live matches now',
                    value: '${liveMatchesList.length}',
                    icon: Icons.sports_soccer_rounded,
                    onTap: onNavigate == null ? null : () => onNavigate!(AdminSection.matches),
                  ),
                  AdminStatCard(
                    label: 'Active competitions',
                    value: activeCompsText,
                    icon: Icons.public_rounded,
                    onTap: onNavigate == null ? null : () => onNavigate!(AdminSection.competitions),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),

          // Two-column layout for Players and Live Matches
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 900;

              final playersCard = AdminSectionCard(
                title: 'Registered players',
                // subtitle: 'Live profiles from Firebase Data Connect',
                child: playersAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(28),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (e, _) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text('Could not load players: $e', style: const TextStyle(color: AppColors.danger, fontSize: 13)),
                  ),
                  data: (players) => Column(
                    children: [
                      for (final p in players)
                        _LiveMiniPlayerRow(
                          uid: p.uid,
                          username: p.username,
                          displayName: p.displayName,
                          photoUrl: p.photoUrl,
                        ),
                      if (players.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(28),
                          child: Center(
                            child: Text('No players found.', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          ),
                        ),
                    ],
                  ),
                ),
              );

              final liveMatchesCard = AdminSectionCard(
                title: 'Matches in progress (${liveMatchesList.length})',
                // subtitle: 'Real-time scores streamed from Firestore liveMatches',
                child: Column(
                  children: [
                    for (final patch in liveMatchesList.take(8)) _LiveMatchOverviewRow(patch: patch),
                    if (liveMatchesList.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            'No matches currently live. Check the Matches tab for upcoming fixtures.',
                            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                          ),
                        ),
                      ),
                  ],
                ),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: playersCard),
                    const SizedBox(width: 16),
                    Expanded(child: liveMatchesCard),
                  ],
                );
              }
              return Column(children: [playersCard, const SizedBox(height: 16), liveMatchesCard]);
            },
          ),
        ],
      ),
    );
  }
}

class _LiveMiniPlayerRow extends ConsumerWidget {
  const _LiveMiniPlayerRow({
    required this.uid,
    required this.username,
    required this.displayName,
    required this.photoUrl,
  });

  final String uid;
  final String username;
  final String displayName;
  final String photoUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider(uid)).valueOrNull;
    final nat = profile?.nationality;
    final rank = profile?.globalRank;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          UserAvatarBadge(
            name: username,
            photoUrl: profile?.profilePictureUrl ?? photoUrl,
            radius: 17,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  '@$username',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          if (nat != null && nat.trim().isNotEmpty) ...[
            CountryFlagChip(country: nat, width: 20, height: 14),
            const SizedBox(width: 12),
          ],
          Text(
            rank != null ? '#$rank' : '-',
            style: const TextStyle(color: AppColors.accent, fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _LiveMatchOverviewRow extends ConsumerWidget {
  const _LiveMatchOverviewRow({required this.patch});
  final LiveMatchPatch patch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchAsync = ref.watch(liveMatchDetailProvider(patch.id));
    final m = matchAsync.valueOrNull;
    final title = m != null ? '${m.homeTeam.name}  vs  ${m.awayTeam.name}' : 'Match ${patch.id.substring(0, 8)}…';
    final sub = m != null
        ? [m.competition.name, if (m.matchday != null) m.matchday!].join(' • ')
        : 'Live from Firestore';
    final statusLabel = patch.status.toUpperCase() == 'HT'
        ? 'HT'
        : (patch.minute != null ? "${patch.minute}'" : patch.status);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.sports_soccer_rounded, size: 18, color: AppColors.danger),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          AdminStatusPill(statusLabel, color: AppColors.danger),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.backgroundInput,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '${patch.homeScore ?? 0} : ${patch.awayScore ?? 0}',
              style: const TextStyle(
                color: AppColors.gradientStart,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
