import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/finflow_colors.dart';
import '../../../core/widgets/finflow_decorations.dart';

/// Curated home — mirrors `finflow_dashboard/code.html` composition.
class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.onAddIncome,
    required this.onAddExpense,
    required this.onStatistics,
    required this.onViewAllActivity,
  });

  final VoidCallback onAddIncome;
  final VoidCallback onAddExpense;
  final VoidCallback onStatistics;
  final VoidCallback onViewAllActivity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = MediaQuery.paddingOf(context);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _DashboardHeader(theme: theme)),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16 + pad.left, 8, 16 + pad.right, 120),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _HeroSection(theme: theme),
              const SizedBox(height: 32),
              _QuickActions(
                onAddIncome: onAddIncome,
                onAddExpense: onAddExpense,
                onStatistics: onStatistics,
              ),
              const SizedBox(height: 32),
              _BentoSection(theme: theme),
              const SizedBox(height: 32),
              _RecentActivity(
                theme: theme,
                onViewAll: onViewAllActivity,
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FinflowColors.surface,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: SizedBox(
            height: 72,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final showGreeting = constraints.maxWidth >= 520;
                final titleStyle = GoogleFonts.notoSerif(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: FinflowColors.onSurface,
                  letterSpacing: -0.4,
                );
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(child: Text('FinFlow', style: titleStyle)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: FinflowColors.surfaceContainerHighest,
                              child: Icon(
                                Icons.person_outline,
                                color: FinflowColors.onSurfaceVariant,
                              ),
                            ),
                            if (showGreeting) ...[
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Welcome back,',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  Text(
                                    'Alex',
                                    style: GoogleFonts.notoSerif(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: FinflowColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.notifications_outlined),
                          color: FinflowColors.primary,
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _BalanceCard(theme: theme)),
              const SizedBox(width: 24),
              Expanded(child: _SavingsGoalCard(theme: theme)),
            ],
          );
        }
        return Column(
          children: [
            _BalanceCard(theme: theme),
            const SizedBox(height: 24),
            _SavingsGoalCard(theme: theme),
          ],
        );
      },
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        boxShadow: FinflowDecorations.ambientCardShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -40,
            child: IgnorePointer(
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: FinflowColors.primaryContainer.withValues(alpha: 0.2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TOTAL BALANCE',
                  style: theme.textTheme.titleSmall?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '\$',
                      style: GoogleFonts.manrope(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: FinflowColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '12,450.00',
                          style: GoogleFonts.notoSerif(
                            fontSize: 52,
                            fontWeight: FontWeight.w600,
                            height: 1.05,
                            color: FinflowColors.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Divider(color: FinflowColors.outlineVariant.withValues(alpha: 0.2)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _StatBlock(
                        label: 'Income',
                        value: '\$4,200',
                        valueColor: FinflowColors.primary,
                      ),
                    ),
                    Expanded(
                      child: _StatBlock(
                        label: 'Expenses',
                        value: '\$2,850',
                        valueColor: FinflowColors.tertiary,
                      ),
                    ),
                    Expanded(
                      child: _StatBlock(
                        label: 'Savings',
                        value: '\$1,350',
                        valueColor: FinflowColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  const _StatBlock({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

class _SavingsGoalCard extends StatelessWidget {
  const _SavingsGoalCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        boxShadow: FinflowDecorations.ambientCardShadowSoft,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'New Home',
            style: theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(120, 120),
                  painter: _RingProgressPainter(progress: 0.75),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('75%', style: theme.textTheme.headlineSmall),
                    Text(
                      'FUNDED',
                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '\$45,000 / \$60,000',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: FinflowColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _RingProgressPainter extends CustomPainter {
  _RingProgressPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = 4.0;
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (size.shortestSide - stroke) / 2;

    final track = Paint()
      ..color = FinflowColors.surfaceContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    final arc = Paint()
      ..color = FinflowColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, track);

    final sweep = 2 * 3.141592653589793 * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.141592653589793 / 2,
      sweep,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _RingProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.onAddIncome,
    required this.onAddExpense,
    required this.onStatistics,
  });

  final VoidCallback onAddIncome;
  final VoidCallback onAddExpense;
  final VoidCallback onStatistics;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _GradientPillButton(
          icon: Icons.add,
          label: 'Add Income',
          onPressed: onAddIncome,
        ),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: FinflowColors.onSurface,
            backgroundColor: FinflowColors.surfaceContainerHighest,
            side: BorderSide.none,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            shape: const StadiumBorder(),
          ),
          onPressed: onAddExpense,
          icon: const Icon(Icons.remove, size: 18),
          label: Text(
            'ADD EXPENSE',
            style: theme.textTheme.labelLarge?.copyWith(
              color: FinflowColors.onSurface,
              letterSpacing: 1.4,
              fontSize: 12,
            ),
          ),
        ),
        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: FinflowColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          onPressed: onStatistics,
          icon: const Icon(Icons.bar_chart_outlined, size: 22),
          label: Text(
            'Statistics',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: FinflowColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _GradientPillButton extends StatelessWidget {
  const _GradientPillButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: FinflowDecorations.primaryCtaGradient,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
        boxShadow: FinflowDecorations.primaryButtonShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: FinflowColors.onPrimary),
                const SizedBox(width: 8),
                Text(
                  label.toUpperCase(),
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontSize: 12,
                    letterSpacing: 1.6,
                    color: FinflowColors.onPrimary,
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

class _BentoSection extends StatelessWidget {
  const _BentoSection({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;
        final overview = _OverviewCard(theme: theme);
        final cashFlow = _CashFlowCard(theme: theme);
        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: overview),
              const SizedBox(width: 24),
              Expanded(child: cashFlow),
            ],
          );
        }
        return Column(
          children: [
            overview,
            const SizedBox(height: 24),
            cashFlow,
          ],
        );
      },
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        boxShadow: FinflowDecorations.ambientCardShadowSoft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Overview', style: theme.textTheme.headlineMedium),
              Text(
                'This Month',
                style: theme.textTheme.bodySmall?.copyWith(fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const _CategoryBarRow(label: 'Food & Dining', percent: 0.35, fill: FinflowColors.tertiary),
          const SizedBox(height: 22),
          const _CategoryBarRow(label: 'Bills & Utilities', percent: 0.45, fill: FinflowColors.primary),
          const SizedBox(height: 22),
          const _CategoryBarRow(label: 'Shopping', percent: 0.20, fill: FinflowColors.secondary),
        ],
      ),
    );
  }
}

class _CategoryBarRow extends StatelessWidget {
  const _CategoryBarRow({
    required this.label,
    required this.percent,
    required this.fill,
  });

  final String label;
  final double percent;
  final Color fill;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pctLabel = '${(percent * 100).round()}%';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.bodyMedium),
            Text(
              pctLabel,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: fill,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 6,
            child: Stack(
              children: [
                Container(color: FinflowColors.surfaceContainerHigh),
                FractionallySizedBox(
                  widthFactor: percent,
                  child: Container(color: fill),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CashFlowCard extends StatelessWidget {
  const _CashFlowCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    const months = ['Oct', 'Nov', 'Dec', 'Jan', 'Feb', 'Mar'];
    final income = [0.45, 0.6, 0.38, 0.52, 0.68, 0.48];
    final expense = [0.32, 0.4, 0.48, 0.24, 0.28, 0.2];

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        boxShadow: FinflowDecorations.ambientCardShadowSoft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Cash Flow', style: theme.textTheme.headlineMedium),
              Text(
                '6 Months',
                style: theme.textTheme.bodySmall?.copyWith(fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 160,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (i) {
                final isLast = i == months.length - 1;
                return Expanded(
                  child: _MonthBars(
                    month: months[i],
                    income: income[i],
                    expense: expense[i],
                    emphasize: isLast,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthBars extends StatelessWidget {
  const _MonthBars({
    required this.month,
    required this.income,
    required this.expense,
    required this.emphasize,
  });

  final String month;
  final double income;
  final double expense;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const maxStack = 120.0;
    final incomeH = maxStack * income.clamp(0.12, 1.0);
    final expenseH = maxStack * expense.clamp(0.1, 1.0);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 28,
                height: incomeH,
                decoration: BoxDecoration(
                  color: emphasize
                      ? FinflowColors.primary
                      : FinflowColors.primary.withValues(alpha: 0.8),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                  boxShadow: emphasize
                      ? [
                          BoxShadow(
                            color: FinflowColors.primary.withValues(alpha: 0.28),
                            blurRadius: 12,
                          ),
                        ]
                      : null,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 28,
                height: expenseH,
                decoration: BoxDecoration(
                  color: emphasize
                      ? FinflowColors.tertiary
                      : FinflowColors.tertiary.withValues(alpha: 0.6),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(4)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          month,
          style: theme.textTheme.labelSmall?.copyWith(
            fontSize: 10,
            color: emphasize ? FinflowColors.onSurface : FinflowColors.secondary,
            fontWeight: emphasize ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity({required this.theme, required this.onViewAll});

  final ThemeData theme;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('Recent Activity', style: theme.textTheme.headlineMedium),
            TextButton(
              onPressed: onViewAll,
              child: Text(
                'View All',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: FinflowColors.primary,
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const _TransactionTile(
          icon: Icons.shopping_bag_outlined,
          title: 'Whole Foods',
          subtitle: 'Groceries • Mar 15',
          amount: '-\$120.00',
          amountColor: FinflowColors.onSurface,
          highlighted: false,
        ),
        const SizedBox(height: 20),
        const _TransactionTile(
          icon: Icons.payments_outlined,
          title: 'Freelance Design',
          subtitle: 'Income • Mar 14',
          amount: '+\$850.00',
          amountColor: FinflowColors.primary,
          highlighted: true,
        ),
        const SizedBox(height: 20),
        const _TransactionTile(
          icon: Icons.electric_bolt_outlined,
          title: 'PG&E Energy',
          subtitle: 'Utilities • Mar 12',
          amount: '-\$94.50',
          amountColor: FinflowColors.onSurface,
          highlighted: false,
        ),
      ],
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
    required this.highlighted,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconBg = highlighted
        ? FinflowColors.primary.withValues(alpha: 0.1)
        : FinflowColors.surfaceContainerHighest;
    final iconFg = highlighted ? FinflowColors.primary : FinflowColors.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            color: highlighted ? FinflowColors.surfaceContainerLowest : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: highlighted ? FinflowDecorations.ambientCardShadowSoft : null,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 22, color: iconFg),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 2),
                    Text(subtitle, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Text(
                amount,
                style: theme.textTheme.bodyLarge?.copyWith(color: amountColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
