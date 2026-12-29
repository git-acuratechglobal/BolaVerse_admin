import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/dataconnect_generated/generated.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_common.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_stat_card.dart';
import 'package:bola_verse/live/live_assets.dart';
import 'package:bola_verse/live/live_data.dart';

/// Looks up the STREAK and PERFECT challenge leagues for a competition,
/// mirroring `challenge_competitions_provider.dart` in the BolaVerse mobile app.
final _competitionChallengesProvider = FutureProvider.family.autoDispose(
  (ref, String competitionId) async {
    final streakRes = await db
        .getChallengeLeagueForCompetition(competitionId: competitionId, type: 'STREAK')
        .execute();
    final perfectRes = await db
        .getChallengeLeagueForCompetition(competitionId: competitionId, type: 'PERFECT')
        .execute();
    return (
      streak: streakRes.data.leagues.firstOrNull,
      perfect: perfectRes.data.leagues.firstOrNull,
    );
  },
);

final _challengeLeaderboardProvider = FutureProvider.family.autoDispose(
  (ref, String leagueId) async {
    return (await db.getChallengeLeagueLeaderboard(leagueId: leagueId).execute())
        .data
        .leagueResults;
  },
);

class CompetitionsSection extends ConsumerStatefulWidget {
  const CompetitionsSection({super.key});

  @override
  ConsumerState<CompetitionsSection> createState() => _CompetitionsSectionState();
}

class _CompetitionsSectionState extends ConsumerState<CompetitionsSection> {
  ListAllCompetitionsCompetitions? _selectedComp;
  String _initialChallengeType = 'STREAK';

  @override
  Widget build(BuildContext context) {
    if (_selectedComp != null) {
      return _CompetitionChallengesScreen(
        competition: _selectedComp!,
        initialType: _initialChallengeType,
        onBack: () => setState(() => _selectedComp = null),
      );
    }

    final dateFmt = DateFormat('MMM d, yyyy');
    final compsAsync = ref.watch(competitionsProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Competitions & Challenges', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 4),
              const Text(
                'Live tournaments from Data Connect with Streak & Perfect Challenge leaderboards. Click any competition to inspect its challenges.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 20),
          compsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 64),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => AdminSectionCard(
              title: 'Could not load competitions',
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SelectableText('$e', style: const TextStyle(color: AppColors.danger, fontSize: 13)),
              ),
            ),
            data: (competitions) {
              final activeCount = competitions.where((c) => c.isActive).length;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth > 900 ? 3 : (c.maxWidth > 480 ? 2 : 1);
                      return GridView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          mainAxisExtent: 122,
                        ),
                        children: [
                          AdminStatCard(
                            label: 'Total competitions',
                            value: '${competitions.length}',
                            icon: Icons.public_rounded,
                          ),
                          AdminStatCard(
                            label: 'Active competitions',
                            value: '$activeCount',
                            icon: Icons.check_circle_outline_rounded,
                          ),
                          const AdminStatCard(
                            label: 'Challenge modes',
                            value: 'STREAK • PERFECT',
                            icon: Icons.local_fire_department_rounded,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  AdminSectionCard(
                    title: 'All competitions (${competitions.length})',
                    child: LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: box.maxWidth > 960 ? box.maxWidth : 960,
                          child: Column(
                            children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          child: Row(
                            children: [
                              AdminTableHeaderCell('Competition', flex: 3),
                              AdminTableHeaderCell('Country', flex: 2),
                              AdminTableHeaderCell('Season window', flex: 3),
                              AdminTableHeaderCell('Challenges', flex: 2),
                              AdminTableHeaderCell('Status', width: 110),
                              AdminTableHeaderCell('Details', width: 130),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.border, height: 1),
                        for (final c in competitions) ...[
                          InkWell(
                            hoverColor: AppColors.backgroundInput.withValues(alpha: 0.6),
                            onTap: () => setState(() {
                              _initialChallengeType = 'STREAK';
                              _selectedComp = c;
                            }),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Row(
                                      children: [
                                        CompetitionIconBadge(
                                          country: c.country,
                                          logoUrl: null,
                                          size: 26,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                c.name,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: AppColors.textPrimary,
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              if (c.format != null && c.format!.isNotEmpty)
                                                Text(
                                                  c.format!,
                                                  style: const TextStyle(
                                                    color: AppColors.textSecondary,
                                                    fontSize: 11.5,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      c.country,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${dateFmt.format(c.startDate)}  →  ${dateFmt.format(c.endDate)}',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: _ChallengeAvailabilityBadges(
                                      competitionId: c.id,
                                      onPick: (type) => setState(() {
                                        _initialChallengeType = type;
                                        _selectedComp = c;
                                      }),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 110,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: AdminStatusPill(
                                        c.isActive ? 'active' : 'inactive',
                                        color: c.isActive ? AppColors.accent : AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: TextButton.icon(
                                        onPressed: () => setState(() {
                                          _initialChallengeType = 'STREAK';
                                          _selectedComp = c;
                                        }),
                                        icon: const Icon(Icons.open_in_new_rounded, size: 15, color: AppColors.accent),
                                        label: const Text(
                                          'Challenges',
                                          style: TextStyle(color: AppColors.accent, fontSize: 12.5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Divider(color: AppColors.border, height: 1),
                        ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ChallengeAvailabilityBadges extends ConsumerWidget {
  const _ChallengeAvailabilityBadges({required this.competitionId, required this.onPick});
  final String competitionId;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(_competitionChallengesProvider(competitionId)).when(
          loading: () => const Text('…', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          error: (_, __) => const Text('-', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          data: (ch) {
            if (ch.streak == null && ch.perfect == null) {
              return const Text(
                'Not provisioned',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              );
            }
            return Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if (ch.streak != null)
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => onPick('STREAK'),
                    child: const AdminStatusPill('Streak', color: AppColors.warning),
                  ),
                if (ch.perfect != null)
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => onPick('PERFECT'),
                    child: const AdminStatusPill('Perfect', color: AppColors.gradientStart),
                  ),
              ],
            );
          },
        );
  }
}

class _CompetitionChallengesScreen extends ConsumerStatefulWidget {
  const _CompetitionChallengesScreen({
    required this.competition,
    required this.initialType,
    required this.onBack,
  });

  final ListAllCompetitionsCompetitions competition;
  final String initialType;
  final VoidCallback onBack;

  @override
  ConsumerState<_CompetitionChallengesScreen> createState() => _CompetitionChallengesScreenState();
}

class _CompetitionChallengesScreenState extends ConsumerState<_CompetitionChallengesScreen> {
  late String _type;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
  }

  @override
  Widget build(BuildContext context) {
    final comp = widget.competition;
    final challengesAsync = ref.watch(_competitionChallengesProvider(comp.id));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final left = Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton.icon(
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.arrow_back_rounded, size: 17),
                    label: const Text('Back to competitions'),
                  ),
                  const SizedBox(width: 14),
                  CompetitionIconBadge(country: comp.country, logoUrl: null, size: 28),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          comp.name,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          '${comp.country} • Challenges Leaderboard',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                ],
              );
              final buttons = Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _typeChip('STREAK', 'Streak Challenge'),
                  _typeChip('PERFECT', 'Perfect Challenge'),
                ],
              );

              if (constraints.maxWidth >= 680) {
                return Row(
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 16),
                    buttons,
                  ],
                );
              }
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [left, buttons],
              );
            },
          ),
          const SizedBox(height: 20),
          challengesAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 64),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => AdminSectionCard(
              title: 'Could not load challenges',
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SelectableText('$e', style: const TextStyle(color: AppColors.danger, fontSize: 13)),
              ),
            ),
            data: (ch) {
              final league = _type == 'STREAK' ? ch.streak : ch.perfect;
              if (league == null) {
                return AdminSectionCard(
                  title: '$_type Challenge',
                  child: const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'This challenge league has not been provisioned yet for this competition.',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                    ),
                  ),
                );
              }
              return _ChallengeLeaderboardCard(
                title: league.name,
                type: _type,
                leagueId: league.id,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _typeChip(String value, String label) {
    final selected = _type == value;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => setState(() => _type = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : AppColors.backgroundInput,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.accent : AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.backgroundDark : AppColors.textSecondary,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ChallengeLeaderboardCard extends ConsumerWidget {
  const _ChallengeLeaderboardCard({
    required this.title,
    required this.type,
    required this.leagueId,
  });

  final String title;
  final String type;
  final String leagueId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(_challengeLeaderboardProvider(leagueId)).when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => AdminSectionCard(
            title: title,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SelectableText('Could not load leaderboard: $e',
                  style: const TextStyle(color: AppColors.danger, fontSize: 13)),
            ),
          ),
          data: (rows) {
            final isPerfect = type == 'PERFECT';
            return AdminSectionCard(
              title: '$title (${rows.length} players)',
              subtitle: isPerfect ? 'Ranked by exact-score perfect streak' : 'Ranked by winning prediction streak',
              child: rows.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(
                        child: Text(
                          'No participants yet in this challenge.',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                        ),
                      ),
                    )
                  : LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: box.maxWidth > 860 ? box.maxWidth : 860,
                          child: Column(
                            children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          child: Row(
                            children: [
                              const AdminTableHeaderCell('Rank', width: 70),
                              const AdminTableHeaderCell('Player', flex: 3),
                              const AdminTableHeaderCell('Nationality', flex: 2),
                              AdminTableHeaderCell(isPerfect ? 'Current Perfect' : 'Current Streak', width: 140),
                              AdminTableHeaderCell(isPerfect ? 'Best Perfect' : 'Best Streak', width: 130),
                              const AdminTableHeaderCell('Points', width: 100),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.border, height: 1),
                        for (var i = 0; i < rows.length; i++) ...[
                          Builder(builder: (context) {
                            final r = rows[i];
                            final u = r.user;
                            final cur = isPerfect ? r.currentPerfectStreak : r.currentStreak;
                            final best = isPerfect ? r.bestPerfectStreak : r.bestStreak;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 70,
                                    child: Text(
                                      '#${r.rank ?? i + 1}',
                                      style: TextStyle(
                                        color: i < 3 ? AppColors.gradientStart : AppColors.textSecondary,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Row(
                                      children: [
                                        UserAvatarBadge(
                                          name: u.username,
                                          photoUrl: u.profilePictureUrl,
                                          radius: 16,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            u.displayName ?? u.username,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: AppColors.textPrimary,
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        if (r.isWinner == true) ...[
                                          const SizedBox(width: 8),
                                          const AdminStatusPill('Winner', color: AppColors.gradientStart),
                                        ],
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: u.nationality != null && u.nationality!.trim().isNotEmpty
                                        ? Row(
                                            children: [
                                              CountryFlagChip(country: u.nationality, width: 20, height: 14),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  u.nationality!,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    color: AppColors.textPrimary,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : const Text('-', style: TextStyle(color: AppColors.textSecondary)),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: Text(
                                      '$cur',
                                      style: const TextStyle(
                                        color: AppColors.warning,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: Text(
                                      '$best',
                                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 100,
                                    child: Text(
                                      '${r.points} pts',
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          const Divider(color: AppColors.border, height: 1),
                        ],
                            ],
                          ),
                        ),
                      ),
                    ),
            );
          },
        );
  }
}
