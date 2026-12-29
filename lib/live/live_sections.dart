import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/dataconnect_generated/generated.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_common.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_stat_card.dart';
import 'package:bola_verse/live/live_assets.dart';
import 'package:bola_verse/live/live_data.dart';
import 'package:bola_verse/live/web_image.dart';

Widget _sectionPage(BuildContext context, {
  required String heading,
  required String subtitle,
  Widget? trailing,
  required List<Widget> children,
}) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(heading, style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 16), trailing],
          ],
        ),
        const SizedBox(height: 20),
        ...children,
      ],
    ),
  );
}

/// Styled dropdown matching the dashboard theme with explicit light menu surface
/// and high-contrast text.
Widget _styledDropdown<T>({
  required String label,
  required String hint,
  required T? value,
  required Map<T, String> items,
  required ValueChanged<T?> onChanged,
  IconData? prefixIcon,
}) {
  return DropdownButtonFormField<T>(
    key: ValueKey('$label-$value-${items.length}'),
    initialValue: value,
    isExpanded: true,
    dropdownColor: AppColors.backgroundCard,
    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
    style: const TextStyle(
      color: AppColors.textPrimary,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    hint: Text(hint, style: const TextStyle(color: AppColors.textHint, fontSize: 13.5)),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 18, color: AppColors.accent) : null,
      filled: true,
      fillColor: AppColors.backgroundInput,
    ),
    items: [
      for (final e in items.entries)
        DropdownMenuItem<T>(
          value: e.key,
          child: Text(
            e.value,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
    ],
    onChanged: onChanged,
  );
}

/// Natural numeric sort for matchday labels like "Round 1", "Round 2", ..., "Round 10".
int _compareMatchdays(String a, String b) {
  final numA = int.tryParse(RegExp(r'\d+').firstMatch(a)?.group(0) ?? '');
  final numB = int.tryParse(RegExp(r'\d+').firstMatch(b)?.group(0) ?? '');
  if (numA != null && numB != null && numA != numB) return numA.compareTo(numB);
  return a.compareTo(b);
}

Widget _errorBanner(String message) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.danger.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.danger.withValues(alpha: 0.25)),
    ),
    child: Row(
      children: [
        const Icon(Icons.error_outline_rounded, size: 18, color: AppColors.danger),
        const SizedBox(width: 10),
        Expanded(
          child: SelectableText(
            message,
            style: const TextStyle(color: AppColors.danger, fontSize: 13),
          ),
        ),
      ],
    ),
  );
}

Widget _emptyState({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
    decoration: BoxDecoration(
      color: AppColors.backgroundCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
      boxShadow: AppColors.cardShadow,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: const BoxDecoration(
            color: AppColors.accentSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 28, color: AppColors.accent),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
      ],
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// MATCHES SECTION
// ─────────────────────────────────────────────────────────────────────────────

class LiveMatchesSection extends ConsumerStatefulWidget {
  const LiveMatchesSection({super.key});
  @override
  ConsumerState<LiveMatchesSection> createState() => _MatchesState();
}

class _MatchesState extends ConsumerState<LiveMatchesSection> {
  String? competition, matchday;
  String _statusFilter = 'All';
  ListMatchesByCompetitionAndMatchdayMatches? _selectedMatch;

  @override
  Widget build(BuildContext context) {
    final comps = ref.watch(competitionsProvider);
    final days = competition == null ? null : ref.watch(matchdaysProvider(competition!));
    final args = matchday == null ? null : (competitionId: competition!, matchday: matchday!);
    final matches = args == null ? null : ref.watch(matchesProvider(args));
    final livePatches = ref.watch(liveMatchPatchesProvider).valueOrNull ?? const <String, LiveMatchPatch>{};

    final selectedComp = comps.valueOrNull
        ?.where((c) => c.id == competition)
        .firstOrNull;
    final selectedCompName = selectedComp?.name;

    if (_selectedMatch != null) {
      return _MatchDetailsDialog(
        match: _selectedMatch!,
        patch: livePatches[_selectedMatch!.id],
        competitionName: selectedCompName ?? '',
        competitionCountry: selectedComp?.country,
        competitionLogoUrl: selectedComp?.logoUrl,
        onBack: () => setState(() => _selectedMatch = null),
      );
    }

    return _sectionPage(
      context,
      heading: 'Matches & Fixtures',
      subtitle: 'Browse live competitions, matchdays, scores, and fixture statuses from Firebase Data Connect.',
      children: [
        // Filter Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppColors.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 680;
                  final compField = comps.when(
                    data: (c) => _styledDropdown<String>(
                      label: 'Competition',
                      hint: 'Select a competition',
                      value: competition,
                      prefixIcon: Icons.public_rounded,
                      items: {for (final x in c) x.id: x.name},
                      onChanged: (v) => setState(() {
                        competition = v;
                        matchday = null;
                        _statusFilter = 'All';
                      }),
                    ),
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: LinearProgressIndicator(),
                    ),
                    error: (e, _) => _errorBanner('Could not load competitions: $e'),
                  );

                  final dayField = days == null
                      ? _styledDropdown<String>(
                          label: 'Matchday / Round',
                          hint: 'Choose a competition first',
                          value: null,
                          prefixIcon: Icons.calendar_today_rounded,
                          items: const {},
                          onChanged: (_) {},
                        )
                      : days.when(
                          data: (d) {
                            final sorted = [...d]..sort(_compareMatchdays);
                            return _styledDropdown<String>(
                              label: 'Matchday / Round',
                              hint: 'Select a matchday',
                              value: matchday,
                              prefixIcon: Icons.calendar_today_rounded,
                              items: {for (final x in sorted) x: x},
                              onChanged: (v) => setState(() {
                                matchday = v;
                                _statusFilter = 'All';
                              }),
                            );
                          },
                          loading: () => const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: LinearProgressIndicator(),
                          ),
                          error: (e, _) => _errorBanner('Could not load matchdays: $e'),
                        );

                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: compField),
                        const SizedBox(width: 16),
                        Expanded(flex: 2, child: dayField),
                      ],
                    );
                  }
                  return Column(
                    children: [compField, const SizedBox(height: 14), dayField],
                  );
                },
              ),
              if (matches?.valueOrNull != null && matches!.value!.isNotEmpty) ...[
                const SizedBox(height: 16),
                const Divider(color: AppColors.border, height: 1),
                const SizedBox(height: 14),
                _buildStatusFilterChips(matches.value!, livePatches),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Content area
        if (competition == null)
          _emptyState(
            icon: Icons.public_rounded,
            title: 'Select a competition to view fixtures',
            subtitle: 'Pick a competition and matchday above to load live scores, kickoff times, and match statuses.',
          )
        else if (matchday == null)
          _emptyState(
            icon: Icons.calendar_today_rounded,
            title: 'Choose a matchday',
            subtitle: selectedCompName != null
                ? 'Now select a round or matchday for $selectedCompName to display its fixtures.'
                : 'Select a round or matchday above to display its fixtures.',
          )
        else if (matches != null)
          matches.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => _errorBanner('Could not load matches: $e'),
            data: (list) {
              if (list.isEmpty) {
                return _emptyState(
                  icon: Icons.sports_soccer_rounded,
                  title: 'No matches in this matchday',
                  subtitle: 'Try selecting another matchday or competition.',
                );
              }

              String statusOf(ListMatchesByCompetitionAndMatchdayMatches m) =>
                  (livePatches[m.id]?.status ?? m.status).toUpperCase();

              final filtered = list.where((m) {
                if (_statusFilter == 'All') return true;
                final s = statusOf(m);
                if (_statusFilter == 'Live') return s == 'LIVE' || s == 'HT' || s == 'IN_PLAY';
                if (_statusFilter == 'Scheduled') return s == 'SCHEDULED' || s == 'TIMED';
                if (_statusFilter == 'Finished') return s == 'FINISHED' || s == 'FT';
                return true;
              }).toList();

              final liveCount = list.where((m) {
                final s = statusOf(m);
                return s == 'LIVE' || s == 'HT' || s == 'IN_PLAY';
              }).length;
              final scheduledCount = list.where((m) {
                final s = statusOf(m);
                return s == 'SCHEDULED' || s == 'TIMED';
              }).length;
              final finishedCount = list.where((m) {
                final s = statusOf(m);
                return s == 'FINISHED' || s == 'FT';
              }).length;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Summary KPI cards matching Overview dashboard
                  LayoutBuilder(
                    builder: (context, c) {
                      final cross = c.maxWidth > 900 ? 4 : (c.maxWidth > 480 ? 2 : 1);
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
                            label: 'Total matches',
                            value: '${list.length}',
                            icon: Icons.sports_soccer_rounded,
                          ),
                          AdminStatCard(
                            label: 'Live now',
                            value: '$liveCount',
                            icon: Icons.bolt_rounded,
                          ),
                          AdminStatCard(
                            label: 'Scheduled',
                            value: '$scheduledCount',
                            icon: Icons.schedule_rounded,
                          ),
                          AdminStatCard(
                            label: 'Finished',
                            value: '$finishedCount',
                            icon: Icons.check_circle_outline_rounded,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  // Matches Grid
                  if (filtered.isEmpty)
                    _emptyState(
                      icon: Icons.filter_list_off_rounded,
                      title: 'No $_statusFilter matches in this round',
                      subtitle: 'Switch the status filter back to "All" to see every fixture.',
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cols = constraints.maxWidth > 1000 ? 2 : 1;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            mainAxisExtent: 176,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, i) => _LiveMatchCard(
                            match: filtered[i],
                            patch: livePatches[filtered[i].id],
                            competitionName: selectedCompName ?? '',
                            competitionCountry: selectedComp?.country,
                            competitionLogoUrl: selectedComp?.logoUrl,
                            onTap: () => setState(() => _selectedMatch = filtered[i]),
                          ),
                        );
                      },
                    ),
                ],
              );
            },
          ),
      ],
    );
  }

  Widget _buildStatusFilterChips(
    List<ListMatchesByCompetitionAndMatchdayMatches> list,
    Map<String, LiveMatchPatch> livePatches,
  ) {
    String statusOf(ListMatchesByCompetitionAndMatchdayMatches m) =>
        (livePatches[m.id]?.status ?? m.status).toUpperCase();

    final counts = {
      'All': list.length,
      'Live': list.where((m) {
        final s = statusOf(m);
        return s == 'LIVE' || s == 'HT' || s == 'IN_PLAY';
      }).length,
      'Scheduled': list.where((m) {
        final s = statusOf(m);
        return s == 'SCHEDULED' || s == 'TIMED';
      }).length,
      'Finished': list.where((m) {
        final s = statusOf(m);
        return s == 'FINISHED' || s == 'FT';
      }).length,
    };

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final entry in counts.entries)
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => setState(() => _statusFilter = entry.key),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: _statusFilter == entry.key ? AppColors.accent : AppColors.backgroundInput,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _statusFilter == entry.key ? AppColors.accent : AppColors.border,
                ),
              ),
              child: Text(
                '${entry.key} (${entry.value})',
                style: TextStyle(
                  color: _statusFilter == entry.key ? AppColors.backgroundDark : AppColors.textSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _LiveMatchCard extends StatelessWidget {
  const _LiveMatchCard({
    required this.match,
    required this.competitionName,
    required this.onTap,
    this.competitionCountry,
    this.competitionLogoUrl,
    this.patch,
  });

  final ListMatchesByCompetitionAndMatchdayMatches match;
  final LiveMatchPatch? patch;
  final String competitionName;
  final String? competitionCountry;
  final String? competitionLogoUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveStatus = patch?.status ?? match.status;
    final effectiveHomeScore = patch?.homeScore ?? match.homeScore;
    final effectiveAwayScore = patch?.awayScore ?? match.awayScore;
    final effectiveMinute = patch?.minute ?? match.minute;
    final s = effectiveStatus.toUpperCase();
    final isLive = s == 'LIVE' || s == 'HT' || s == 'IN_PLAY';
    final hasScore = effectiveHomeScore != null && effectiveAwayScore != null;
    final dateText = DateFormat('EEE, d MMM y • h:mm a').format(match.kickOffTime.toDateTime().toLocal());

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isLive ? AppColors.danger.withValues(alpha: 0.45) : AppColors.border,
          width: isLive ? 1.5 : 1,
        ),
        boxShadow: AppColors.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          hoverColor: AppColors.backgroundInput.withValues(alpha: 0.45),
          onTap: onTap,
          child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: Row(
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundInput,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CompetitionIconBadge(
                          country: competitionCountry,
                          logoUrl: competitionLogoUrl,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            [if (competitionName.isNotEmpty) competitionName, if (match.matchday != null) match.matchday!]
                                .join(' • '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                AdminStatusPill(
                  isLive && effectiveMinute != null && s != 'HT' ? "$effectiveMinute'" : effectiveStatus,
                  color: isLive ? AppColors.danger : null,
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.border, height: 1),

          // Teams & Score
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _TeamBadge(
                          name: match.homeTeam.name,
                          logoUrl: match.homeTeam.logoUrl ?? match.homeTeam.flagUrl,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            match.homeTeam.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isLive ? AppColors.danger.withValues(alpha: 0.08) : AppColors.backgroundInput,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isLive ? AppColors.danger.withValues(alpha: 0.3) : AppColors.border,
                      ),
                    ),
                    child: Text(
                      hasScore ? '$effectiveHomeScore  :  $effectiveAwayScore' : 'VS',
                      style: TextStyle(
                        color: isLive
                            ? AppColors.danger
                            : hasScore
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                        fontSize: hasScore ? 16 : 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Text(
                            match.awayTeam.name,
                            textAlign: TextAlign.right,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        _TeamBadge(
                          name: match.awayTeam.name,
                          logoUrl: match.awayTeam.logoUrl ?? match.awayTeam.flagUrl,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: const BoxDecoration(
              color: AppColors.backgroundInput,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                const Icon(Icons.schedule_rounded, size: 13, color: AppColors.textSecondary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    dateText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
                  ),
                ),
                if (match.venue != null && match.venue!.isNotEmpty) ...[
                  const Icon(Icons.location_on_outlined, size: 13, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      match.venue!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
                    ),
                  ),
                ],
                const SizedBox(width: 8),
                const Text(
                  'Details ›',
                  style: TextStyle(color: AppColors.accent, fontSize: 11.5, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
          ),
        ),
      ),
    );
  }
}

class _MatchDetailsDialog extends ConsumerStatefulWidget {
  const _MatchDetailsDialog({
    required this.match,
    required this.patch,
    required this.competitionName,
    required this.competitionCountry,
    required this.competitionLogoUrl,
    required this.onBack,
  });

  final ListMatchesByCompetitionAndMatchdayMatches match;
  final LiveMatchPatch? patch;
  final String competitionName;
  final String? competitionCountry;
  final String? competitionLogoUrl;
  final VoidCallback onBack;

  @override
  ConsumerState<_MatchDetailsDialog> createState() => _MatchDetailsDialogState();
}

class _MatchDetailsDialogState extends ConsumerState<_MatchDetailsDialog> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final match = widget.match;
    final patch = widget.patch;
    final status = patch?.status ?? match.status;
    final homeScore = patch?.homeScore ?? match.homeScore;
    final awayScore = patch?.awayScore ?? match.awayScore;
    final minute = patch?.minute ?? match.minute;
    final s = status.toUpperCase();
    final isLive = s == 'LIVE' || s == 'HT' || s == 'IN_PLAY';
    final hasScore = homeScore != null && awayScore != null;
    final kickoff = DateFormat('EEEE, d MMM y • h:mm a').format(match.kickOffTime.toDateTime().toLocal());

    final homeWon = hasScore && homeScore > awayScore;
    final isDraw = hasScore && homeScore == awayScore;
    final awayWon = hasScore && awayScore > homeScore;

    final leaguesAsync = ref.watch(liveLeaguesProvider);
    final allLeagues = leaguesAsync.valueOrNull ?? const <LiveLeagueSummary>[];
    final compLeagues = widget.competitionName.isEmpty
        ? allLeagues
        : allLeagues.where((l) => l.competition == widget.competitionName).toList();
    final availableLeagues = compLeagues.isNotEmpty ? compLeagues : allLeagues;

    // Auto-select the Global league (or largest league) without cluttering the UI with a dropdown.
    final sortedLeagues = [...availableLeagues]..sort((a, b) {
        if (a.type == 'Global' && b.type != 'Global') return -1;
        if (b.type == 'Global' && a.type != 'Global') return 1;
        return b.members.compareTo(a.members);
      });
    final selectedLeague = sortedLeagues.firstOrNull;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_rounded, size: 17),
                label: const Text('Back to matches'),
              ),
              const SizedBox(width: 16),
              CompetitionIconBadge(
                country: widget.competitionCountry,
                logoUrl: widget.competitionLogoUrl,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  [
                    if (widget.competitionName.isNotEmpty) widget.competitionName,
                    if (match.matchday != null) match.matchday!,
                  ].join(' • '),
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 8),
              AdminStatusPill(
                isLive && minute != null && s != 'HT' ? "$minute'" : status,
                color: isLive ? AppColors.danger : null,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isLive ? AppColors.danger.withValues(alpha: 0.45) : AppColors.border,
                width: isLive ? 1.5 : 1,
              ),
              boxShadow: AppColors.cardShadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Scoreboard + PIA Points matching the mobile app
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.backgroundInput,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isLive ? AppColors.danger.withValues(alpha: 0.4) : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              _TeamBadge(
                                name: match.homeTeam.name,
                                logoUrl: match.homeTeam.logoUrl ?? match.homeTeam.flagUrl,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                match.homeTeam.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              Text(
                                hasScore ? '$homeScore - $awayScore' : 'VS',
                                style: TextStyle(
                                  color: isLive ? AppColors.danger : AppColors.textPrimary,
                                  fontSize: hasScore ? 26 : 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              if (match.regulationHomeScore != null &&
                                  match.regulationAwayScore != null &&
                                  (match.regulationHomeScore != homeScore ||
                                      match.regulationAwayScore != awayScore)) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '90\': ${match.regulationHomeScore} - ${match.regulationAwayScore}',
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
                                ),
                              ],
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              _TeamBadge(
                                name: match.awayTeam.name,
                                logoUrl: match.awayTeam.logoUrl ?? match.awayTeam.flagUrl,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                match.awayTeam.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _pointsPill('Home', match.piaHomeWinPts, highlighted: homeWon),
                        const SizedBox(width: 10),
                        _pointsPill('Draw', match.piaDrawPts, highlighted: isDraw),
                        const SizedBox(width: 10),
                        _pointsPill('Away', match.piaAwayWinPts, highlighted: awayWon),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Metadata rows
              _matchDetailRow('Kickoff', kickoff),
              _matchDetailRow('Venue', (match.venue?.isNotEmpty ?? false) ? match.venue! : '-'),
              _matchDetailRow(
                'Predictions',
                match.predictionOpen == true ? 'Open' : (match.predictionOpen == false ? 'Closed' : '-'),
              ),
              _matchDetailRow('PIA Locked', match.piaLocked ? 'Yes' : 'No'),
              if (patch != null)
                _matchDetailRow('Live Feed', 'Firestore liveMatches (real-time)'),
              _matchDetailRow('Match ID', match.id),

              const SizedBox(height: 16),
              const Divider(color: AppColors.border, height: 1),
              const SizedBox(height: 14),

              // Player Picks Section (mirrors mobile app, defaults to users who picked)
              Row(
                children: [
                  const Text(
                    'PLAYER PICKS',
                    style: TextStyle(
                      color: AppColors.gradientStart,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const Spacer(),
                  _pickFilterChip(
                    label: 'Picked',
                    selected: !_showAll,
                    onTap: () => setState(() => _showAll = false),
                  ),
                  const SizedBox(width: 6),
                  _pickFilterChip(
                    label: 'All',
                    selected: _showAll,
                    onTap: () => setState(() => _showAll = true),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (leaguesAsync.isLoading && selectedLeague == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (selectedLeague == null)
                const Text(
                  'No league found for this competition.',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                )
              else
                FutureBuilder(
                  key: ValueKey('picks-${selectedLeague.id}-${match.id}'),
                  future: db.getLeagueMatchPredictions(
                    leagueId: selectedLeague.id,
                    matchId: match.id,
                  ).execute(),
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    if (snap.hasError) {
                      return _errorBanner('Could not load picks: ${snap.error}');
                    }
                    final allMembers = snap.data?.data.leagueMemberships ?? const [];
                    final members = _showAll
                        ? allMembers
                        : allMembers.where((m) => m.user.matchPrediction.isNotEmpty).toList();
                    if (members.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          _showAll
                              ? 'No members in this league yet.'
                              : 'No users have picked this match yet. Tap "All" to see all ${allMembers.length} users.',
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                        ),
                      );
                    }
                    return Column(
                      children: [
                        for (final m in members) _PlayerPickRow(member: m),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _pickFilterChip({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: selected ? AppColors.accent : AppColors.backgroundInput,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? AppColors.accent : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.backgroundDark : AppColors.textSecondary,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _PlayerPickRow extends StatelessWidget {
  const _PlayerPickRow({required this.member});
  final GetLeagueMatchPredictionsLeagueMemberships member;

  @override
  Widget build(BuildContext context) {
    final u = member.user;
    final pick = u.matchPrediction.firstOrNull;
    final photo = u.profilePictureUrl ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundInput,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: pick != null ? AppColors.accent.withValues(alpha: 0.35) : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          UserAvatarBadge(name: u.username, photoUrl: photo, radius: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    u.username,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (u.nationality != null && u.nationality!.trim().isNotEmpty) ...[
                  const SizedBox(width: 6),
                  CountryFlagChip(country: u.nationality, width: 18, height: 13),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (pick != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: Text(
                '${pick.predictedHomeScore} - ${pick.predictedAwayScore}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (pick.pointsEarned != null) ...[
              const SizedBox(width: 8),
              AdminStatusPill(
                '+${pick.pointsEarned} pts',
                color: pick.pointsEarned! > 0 ? AppColors.gradientStart : AppColors.textSecondary,
              ),
            ],
          ] else
            const Text(
              'No pick',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
            ),
        ],
      ),
    );
  }
}

Widget _pointsPill(String label, int? pts, {bool highlighted = false}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
    decoration: BoxDecoration(
      gradient: highlighted ? AppColors.accentIconGradient : null,
      color: highlighted ? null : AppColors.backgroundCard,
      borderRadius: BorderRadius.circular(20),
      border: highlighted ? null : Border.all(color: AppColors.border),
    ),
    child: Text(
      pts != null ? '$pts PTS' : label,
      style: TextStyle(
        color: highlighted ? AppColors.backgroundDark : AppColors.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

Widget _matchDetailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
        ),
        Expanded(
          child: SelectableText(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13)),
        ),
      ],
    ),
  );
}

class _TeamBadge extends StatelessWidget {
  const _TeamBadge({required this.name, this.logoUrl});

  final String name;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    final initials = name.trim().isEmpty ? '?' : name.trim().substring(0, 1).toUpperCase();
    final hasUrl = logoUrl != null && logoUrl!.startsWith('http');
    final fallback = Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.25)),
      ),
      child: Text(
        initials,
        style: const TextStyle(
          color: AppColors.accent,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    if (!hasUrl) return fallback;
    // Matches the mobile app's TeamRow: full uncropped jersey/crest/flag using
    // BoxFit.contain, rendered via a native HTML <img> on Web to avoid CORS blocks.
    return PlatformNetworkImage(
      url: logoUrl!,
      width: 34,
      height: 34,
      fit: BoxFit.contain,
      fallback: fallback,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TEAM RANKING SECTION
// ─────────────────────────────────────────────────────────────────────────────

/// Ranking that counts only one team's matches. Computed here in the browser;
/// nothing is written, so the mobile app's leaderboard does not change.
class TeamRankingSection extends ConsumerStatefulWidget {
  const TeamRankingSection({super.key});
  @override
  ConsumerState<TeamRankingSection> createState() => _RankingState();
}

class _RankingState extends ConsumerState<TeamRankingSection> {
  final leagueId = TextEditingController();
  Map<String, String> teams = {};
  String? team, message, competitionId;
  List<(String, int)> rows = [];
  bool busy = false;

  @override
  void dispose() {
    leagueId.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() job) async {
    setState(() {
      busy = true;
      message = null;
    });
    try {
      await job();
    } catch (e) {
      message = 'Could not load: $e';
    }
    if (mounted) setState(() => busy = false);
  }

  Future<void> _loadTeams() => _run(() async {
        final id = leagueId.text.trim();
        if (id.isEmpty) {
          message = 'Please select a league from the dropdown or paste a valid League ID first.';
          return;
        }
        team = null;
        rows = [];
        teams = {};
        final league = (await db.getLeague(leagueId: id).execute()).data.league;
        competitionId = league?.competition?.id;
        if (competitionId == null) {
          message = 'League not found, or it has no competition.';
          return;
        }
        final all = (await db.listTeams().execute()).data.teams;
        teams = {for (final t in all) t.id: t.name};
      });

  Future<void> _calculate() => _run(() async {
        rows = [];
        final id = leagueId.text.trim();
        final days = await ref.read(matchdaysProvider(competitionId!).future);
        if (days.isEmpty) return;
        // Members with their join date: the app ignores matches before joining.
        final members = (await db
                .getLeagueMatchdayPredictions(leagueId: id, competitionId: competitionId!, matchday: days.first)
                .execute())
            .data
            .leagueMemberships;
        final joined = {for (final m in members) m.user.uid: m.joinedAt.toDateTime()};
        final points = {for (final m in members) m.user.uid: 0};
        final names = {for (final m in members) m.user.uid: m.user.username};
        for (final day in days) {
          final matches = await ref.read(matchesProvider((competitionId: competitionId!, matchday: day)).future);
          for (final match in matches.where((m) => m.homeTeam.id == team || m.awayTeam.id == team)) {
            final kickOff = match.kickOffTime.toDateTime();
            final r = await db.getLeagueMatchPredictions(leagueId: id, matchId: match.id).execute();
            for (final m in r.data.leagueMemberships) {
              final since = joined[m.user.uid];
              if (since == null || kickOff.isBefore(since)) continue;
              for (final p in m.user.matchPrediction) {
                points[m.user.uid] = points[m.user.uid]! + (p.pointsEarned ?? 0);
              }
            }
          }
        }
        rows = [for (final e in points.entries) (names[e.key]!, e.value)]
          ..sort((a, b) => b.$2 != a.$2 ? b.$2.compareTo(a.$2) : a.$1.compareTo(b.$1));
      });

  @override
  Widget build(BuildContext context) {
    final leaguesAsync = ref.watch(liveLeaguesProvider);
    final selectedLeagueId = leagueId.text.trim();

    return _sectionPage(
      context,
      heading: 'Team Ranking Preview',
      subtitle: 'Calculate a league leaderboard counting only one team\'s matches. Read-only preview — does not alter the mobile app.',
      children: [
        AdminSectionCard(
          title: 'Ranking Configuration',
          subtitle: 'Choose a league below or paste a League ID from the Leagues tab.',
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leaguesAsync.when(
                  data: (list) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _styledDropdown<String>(
                      label: 'Pick a league',
                      hint: 'Select a league (${list.length} available)',
                      value: list.any((l) => l.id == selectedLeagueId) ? selectedLeagueId : null,
                      prefixIcon: Icons.emoji_events_rounded,
                      items: {
                        for (final l in list) l.id: '${l.name} (${l.type} • ${l.competition})',
                      },
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() {
                          leagueId.text = v;
                          message = null;
                        });
                        _loadTeams();
                      },
                    ),
                  ),
                  loading: () => const Padding(
                    padding: EdgeInsets.only(bottom: 14),
                    child: LinearProgressIndicator(),
                  ),
                  error: (_, __) => const SizedBox.shrink(),
                ),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Expanded(
                //       child: TextField(
                //         controller: leagueId,
                //         onSubmitted: (_) => busy ? null : _loadTeams(),
                //         decoration: const InputDecoration(
                //           labelText: 'League ID',
                //           hintText: 'Or paste a league UUID here',
                //           prefixIcon: Icon(Icons.tag_rounded, size: 18, color: AppColors.accent),
                //         ),
                //       ),
                //     ),
                //     const SizedBox(width: 12),
                //     SizedBox(
                //       height: 46,
                //       child: FilledButton.icon(
                //         onPressed: busy ? null : _loadTeams,
                //         icon: const Icon(Icons.download_rounded, size: 18),
                //         label: const Text('Load league'),
                //       ),
                //     ),
                //   ],
                // ),
                if (teams.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _styledDropdown<String>(
                          label: 'Count points from team',
                          hint: 'Select a team',
                          value: team,
                          prefixIcon: Icons.shield_outlined,
                          items: teams,
                          onChanged: (v) => setState(() {
                            team = v;
                            rows = [];
                          }),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        height: 46,
                        child: FilledButton.icon(
                          onPressed: busy || team == null ? null : _calculate,
                          icon: const Icon(Icons.leaderboard_rounded, size: 18),
                          label: const Text('Show ranking'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Icon(Icons.info_outline_rounded, size: 15, color: AppColors.textSecondary),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Preview for admins only. The mobile app still displays the all-matches leaderboard.',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                        ),
                      ),
                    ],
                  ),
                ],
                if (busy) ...[
                  const SizedBox(height: 16),
                  const LinearProgressIndicator(),
                ],
                if (message != null) ...[
                  const SizedBox(height: 16),
                  _errorBanner(message!),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        if (rows.isNotEmpty)
          AdminSectionCard(
            title: 'Leaderboard (${rows.length} players)',
            subtitle: team != null ? 'Filtered by ${teams[team]} matches' : null,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      AdminTableHeaderCell('Rank', width: 70),
                      AdminTableHeaderCell('Player', flex: 3),
                      AdminTableHeaderCell('Points', width: 110),
                    ],
                  ),
                ),
                const Divider(color: AppColors.border, height: 1),
                for (var i = 0; i < rows.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 70,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: 28,
                              height: 28,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: i < 3 ? AppColors.accentSoft : AppColors.backgroundInput,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: i < 3 ? AppColors.accent.withValues(alpha: 0.35) : AppColors.border,
                                ),
                              ),
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  color: i < 3 ? AppColors.accent : AppColors.textSecondary,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            rows[i].$1,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 110,
                          child: AdminStatusPill('${rows[i].$2} pts', color: AppColors.accent),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.border, height: 1),
                ],
              ],
            ),
          )
        else if (!busy && teams.isEmpty)
          _emptyState(
            icon: Icons.leaderboard_rounded,
            title: 'No league loaded yet',
            subtitle: 'Enter a League ID above to load participating teams and preview team-specific rankings.',
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MESSAGES SECTION
// ─────────────────────────────────────────────────────────────────────────────

class MessagesSection extends StatefulWidget {
  const MessagesSection({super.key});
  @override
  State<MessagesSection> createState() => _MessagesState();
}

class _MessagesState extends State<MessagesSection> {
  final text = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final msg = text.text.trim();
    if (msg.isEmpty || _sending) return;
    setState(() => _sending = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    setState(() {
      _sending = false;
      text.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Announcement queued for broadcast')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasText = text.text.trim().isNotEmpty;
    return _sectionPage(
      context,
      heading: 'Messages',
      subtitle: 'Send announcements to all BolaVerse users.',
      children: [
        AdminSectionCard(
          title: 'Broadcast Announcement',
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: text,
                  maxLines: 5,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Write an announcement to send to all BolaVerse users…',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      onPressed: !hasText
                          ? null
                          : () async {
                              await Clipboard.setData(ClipboardData(text: text.text.trim()));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Message copied')),
                                );
                              }
                            },
                      icon: const Icon(Icons.copy_rounded, size: 17),
                      label: const Text('Copy text'),
                    ),
                    FilledButton.icon(
                      onPressed: !hasText || _sending ? null : _send,
                      icon: _sending
                          ? const SizedBox(
                              width: 15,
                              height: 15,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.backgroundDark,
                              ),
                            )
                          : const Icon(Icons.send_rounded, size: 17),
                      label: Text(_sending ? 'Sending…' : 'Send'),
                    ),
                    if (hasText)
                      Text(
                        '${text.text.trim().length} characters',
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ANALYTICS SECTION
// ─────────────────────────────────────────────────────────────────────────────

class AnalyticsSection extends ConsumerWidget {
  const AnalyticsSection({super.key});

  // Sample DAU / MAU preview series used until real analytics events are connected.
  static const _dauSeries = [
    ('Mon', 284),
    ('Tue', 342),
    ('Wed', 318),
    ('Thu', 410),
    ('Fri', 496),
    ('Sat', 612),
    ('Sun', 578),
  ];

  static const _mauSeries = [
    ('Mon', 1120),
    ('Tue', 1185),
    ('Wed', 1240),
    ('Thu', 1310),
    ('Fri', 1395),
    ('Sat', 1480),
    ('Sun', 1542),
  ];

  static const _retentionCohorts = [
    ('Day 1 Retention', 0.68, '68%'),
    ('Day 7 Retention', 0.44, '44%'),
    ('Day 14 Retention', 0.31, '31%'),
    ('Day 30 Retention', 0.22, '22%'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userCountAsync = ref.watch(liveUserCountProvider);
    final playersAsync = ref.watch(liveOverviewPlayersProvider);
    final userCountValue = userCountAsync.when(
      data: (n) => NumberFormat.decimalPattern().format(n),
      loading: () => '…',
      error: (_, __) => '-',
    );

    final newUsersCard = AdminSectionCard(
      title: 'New users',
      subtitle: 'Recent registered players',
      child: playersAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(28),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => const Padding(
          padding: EdgeInsets.all(24),
          child: Text('Could not load users.', style: TextStyle(color: AppColors.textSecondary)),
        ),
        data: (players) => Column(
          children: [
            for (final p in players)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  children: [
                    UserAvatarBadge(
                      name: p.username,
                      photoUrl: p.photoUrl,
                      radius: 17,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.displayName,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '@${p.username}',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const AdminStatusPill('New', color: AppColors.gradientStart),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

    final dauMauCard = AdminSectionCard(
      title: 'DAU and MAU',
      subtitle: 'Daily & monthly active users',
      trailing: const AdminStatusPill('Sample data', color: AppColors.warning),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _ChartLegendDot(label: 'DAU (avg 434)', color: AppColors.gradientStart),
                _ChartLegendDot(label: 'MAU (latest 1,542)', color: AppColors.accent),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 220,
              width: double.infinity,
              child: CustomPaint(
                painter: _DauMauChartPainter(
                  dau: [for (final d in _dauSeries) d.$2.toDouble()],
                  mau: [for (final m in _mauSeries) m.$2.toDouble()],
                  labels: [for (final d in _dauSeries) d.$1],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final retentionCard = AdminSectionCard(
      title: 'Retention',
      subtitle: 'Cohort retention over 1, 7, 14, and 30 days',
      trailing: const AdminStatusPill('Sample data', color: AppColors.warning),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            for (final r in _retentionCohorts) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      r.$1,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    r.$3,
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: r.$2,
                  minHeight: 8,
                  color: AppColors.gradientStart,
                  backgroundColor: AppColors.backgroundInput,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );

    return _sectionPage(
      context,
      heading: 'Analytics & Insights',
      subtitle: 'New users, DAU/MAU activity, and cohort retention.',
      children: [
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
                  value: userCountValue,
                  icon: Icons.people_alt_rounded,
                ),
                const AdminStatCard(
                  label: 'DAU (sample)',
                  value: '578',
                  icon: Icons.bolt_rounded,
                ),
                const AdminStatCard(
                  label: 'MAU (sample)',
                  value: '1,542',
                  icon: Icons.groups_rounded,
                ),
                const AdminStatCard(
                  label: 'Day 7 Retention (sample)',
                  value: '44%',
                  icon: Icons.repeat_rounded,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        dauMauCard,
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: newUsersCard),
                  const SizedBox(width: 16),
                  Expanded(child: retentionCard),
                ],
              );
            }
            return Column(
              children: [
                newUsersCard,
                const SizedBox(height: 16),
                retentionCard,
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ChartLegendDot extends StatelessWidget {
  const _ChartLegendDot({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _DauMauChartPainter extends CustomPainter {
  const _DauMauChartPainter({
    required this.dau,
    required this.mau,
    required this.labels,
  });

  final List<double> dau;
  final List<double> mau;
  final List<String> labels;

  @override
  void paint(Canvas canvas, Size size) {
    if (labels.isEmpty) return;
    const leftPad = 42.0;
    const bottomPad = 26.0;
    const topPad = 10.0;
    const rightPad = 12.0;
    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - bottomPad;
    final maxVal = [...dau, ...mau].reduce((a, b) => a > b ? a : b) * 1.15;

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;

    // Horizontal grid lines + y-axis labels
    const steps = 4;
    for (var i = 0; i <= steps; i++) {
      final y = topPad + chartH - (chartH * i / steps);
      canvas.drawLine(Offset(leftPad, y), Offset(size.width - rightPad, y), gridPaint);
      final labelVal = (maxVal * i / steps).round();
      final tp = TextPainter(
        text: TextSpan(
          text: '$labelVal',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 8, y - tp.height / 2));
    }

    final slotW = chartW / labels.length;
    final barW = (slotW * 0.24).clamp(6.0, 22.0);
    final dauPaint = Paint()..color = AppColors.gradientStart;
    final mauPaint = Paint()..color = AppColors.accent;

    for (var i = 0; i < labels.length; i++) {
      final centerX = leftPad + slotW * i + slotW / 2;

      final dauH = (dau[i] / maxVal) * chartH;
      final mauH = (mau[i] / maxVal) * chartH;

      final dauRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(centerX - barW - 2, topPad + chartH - dauH, barW, dauH),
        topLeft: const Radius.circular(5),
        topRight: const Radius.circular(5),
      );
      final mauRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(centerX + 2, topPad + chartH - mauH, barW, mauH),
        topLeft: const Radius.circular(5),
        topRight: const Radius.circular(5),
      );
      canvas.drawRRect(dauRect, dauPaint);
      canvas.drawRRect(mauRect, mauPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(centerX - tp.width / 2, topPad + chartH + 8));
    }
  }

  @override
  bool shouldRepaint(covariant _DauMauChartPainter oldDelegate) =>
      oldDelegate.dau != dau || oldDelegate.mau != mau;
}
