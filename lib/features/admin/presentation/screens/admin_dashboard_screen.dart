import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:bola_verse/core/router/app_router.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/features/admin/providers/admin_auth_provider.dart';
import 'package:bola_verse/features/admin/providers/session_storage.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_sidebar.dart';
import 'package:bola_verse/features/admin/presentation/widgets/sections/overview_section.dart';
import 'package:bola_verse/features/admin/presentation/widgets/sections/competitions_section.dart';
import 'package:bola_verse/live/live_lists.dart';
import 'package:bola_verse/live/live_sections.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  final AdminSessionStorage _storage = AdminSessionStorage();
  late AdminSection _section;

  @override
  void initState() {
    super.initState();
    final saved = _storage.readActiveTab();
    _section = AdminSection.values.firstWhere(
      (s) => s.name == saved,
      orElse: () => AdminSection.overview,
    );
  }

  void _selectSection(AdminSection s) {
    _storage.writeActiveTab(s.name);
    setState(() => _section = s);
  }

  static const _titles = {
    AdminSection.overview: 'Dashboard',
    AdminSection.users: 'Users',
    AdminSection.leagues: 'Leagues',
    AdminSection.competitions: 'Competitions',
    AdminSection.matches: 'Matches',
    AdminSection.ranking: 'Team ranking',
    AdminSection.messages: 'Messages',
    AdminSection.analytics: 'Analytics',
  };

  Widget _buildSection() {
    switch (_section) {
      case AdminSection.overview:
        return OverviewSection(onNavigate: _selectSection);
      case AdminSection.users:
        return const LiveUsersSection();
      case AdminSection.leagues:
        return const LiveLeaguesSection();
      case AdminSection.competitions:
        return const CompetitionsSection();
      case AdminSection.matches:
        return const LiveMatchesSection();
      case AdminSection.ranking:
        return const TeamRankingSection();
      case AdminSection.messages:
        return const MessagesSection();
      case AdminSection.analytics:
        return const AnalyticsSection();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(adminAuthProvider);

    if (authState.isRestoring) {
      return const Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: Center(child: CircularProgressIndicator(color: AppColors.accent)),
      );
    }

    // Static-preview guard: if someone lands here without logging in through
    // the admin login screen, bounce them back.
    if (!authState.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go(AppRoutes.adminLogin);
      });
      return const Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: Center(child: CircularProgressIndicator(color: AppColors.accent)),
      );
    }

    final isCompact = MediaQuery.sizeOf(context).width < 860;
    final sidebar = AdminSidebar(
      selected: _section,
      onSelect: (s) {
        _selectSection(s);
        if (isCompact) Navigator.of(context).maybePop();
      },
      adminEmail: authState.adminEmail ?? 'admin',
      onLogout: () {
        ref.read(adminAuthProvider.notifier).logout();
        context.go(AppRoutes.adminLogin);
      },
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      drawer: isCompact ? Drawer(backgroundColor: AppColors.navBg, child: sidebar) : null,
      body: Row(
        children: [
          if (!isCompact) sidebar,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 64,
                  padding: EdgeInsets.symmetric(horizontal: isCompact ? 12 : 24),
                  decoration: const BoxDecoration(
                    color: AppColors.backgroundCard,
                    border: Border(bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(
                    children: [
                      if (isCompact)
                        Builder(
                          builder: (ctx) => IconButton(
                            tooltip: 'Open menu',
                            icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
                            onPressed: () => Scaffold.of(ctx).openDrawer(),
                          ),
                        ),
                      Expanded(
                        child: Text(
                          _titles[_section]!,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: isCompact ? 8 : 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.accentSoft,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.accent.withValues(alpha: 0.25)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.circle, size: 8, color: AppColors.accentGlow),
                            if (!isCompact) ...[
                              const SizedBox(width: 6),
                              const Text(
                                'Live data connected',
                                style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                            ] else ...[
                              const SizedBox(width: 5),
                              const Text(
                                'Live',
                                style: TextStyle(color: AppColors.accent, fontSize: 11.5, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: _buildSection()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
