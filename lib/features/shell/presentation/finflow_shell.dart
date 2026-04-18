import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/finflow_colors.dart';
import '../../analytics/presentation/analytics_page.dart';
import '../../home/presentation/dashboard_page.dart';
import '../../savings/presentation/savings_page.dart';
import '../../transaction/presentation/add_transaction_page.dart';

/// Root scaffold: glass bottom navigation (mobile) matching `finflow_dashboard/code.html`.
class FinflowShell extends StatefulWidget {
  const FinflowShell({super.key});

  @override
  State<FinflowShell> createState() => _FinflowShellState();
}

class _FinflowShellState extends State<FinflowShell> {
  int _index = 0;

  void _openRecord() => setState(() => _index = 2);

  void _closeRecord() => setState(() => _index = 0);

  void _openAnalytics() => setState(() => _index = 1);

  void _openSavings() => setState(() => _index = 3);

  @override
  Widget build(BuildContext context) {
    final showBottomNav = _index != 2;

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          DashboardPage(
            onAddIncome: _openRecord,
            onAddExpense: _openRecord,
            onStatistics: _openAnalytics,
            onViewAllActivity: _openSavings,
          ),
          const AnalyticsPage(),
          AddTransactionPage(onClose: _closeRecord),
          const SavingsPage(),
        ],
      ),
      bottomNavigationBar: showBottomNav
          ? _GlassBottomNav(
              currentIndex: _index < 2 ? _index : (_index == 3 ? 3 : 0),
              onTap: (i) => setState(() => _index = i),
            )
          : null,
    );
  }
}

class _GlassBottomNav extends StatelessWidget {
  const _GlassBottomNav({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = <_NavSpec>[
    _NavSpec(0, Icons.dashboard_outlined, 'Curated'),
    _NavSpec(1, Icons.insights_outlined, 'Analytics'),
    _NavSpec(2, Icons.add_circle_outline, 'Record'),
    _NavSpec(3, Icons.account_balance_wallet_outlined, 'Savings'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Material(
          color: FinflowColors.surfaceContainerLowest.withValues(alpha: 0.7),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: _items.map((spec) {
                  final selected = currentIndex == spec.index;
                  return _NavCell(
                    spec: spec,
                    selected: selected,
                    onTap: () => onTap(spec.index),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavSpec {
  const _NavSpec(this.index, this.icon, this.label);
  final int index;
  final IconData icon;
  final String label;
}

class _NavCell extends StatelessWidget {
  const _NavCell({
    required this.spec,
    required this.selected,
    required this.onTap,
  });

  final _NavSpec spec;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fg = selected ? FinflowColors.primary : FinflowColors.secondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? FinflowColors.surfaceContainerHighest : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(spec.icon, size: 22, color: fg),
            const SizedBox(height: 4),
            Text(
              spec.label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 10,
                letterSpacing: 1.8,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
