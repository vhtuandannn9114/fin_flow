import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/finflow_colors.dart';
import '../../../core/widgets/finflow_decorations.dart';

/// Analytics — distilled from `statistics/code.html` (bento + trend band).
class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  int _range = 2; // 0 day .. 3 year; default Month

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = MediaQuery.paddingOf(context);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: FinflowColors.surface,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Text(
            'Analytics',
            style: GoogleFonts.notoSerif(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: FinflowColors.onSurface,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
              color: FinflowColors.primary,
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(20 + pad.left, 8, 20 + pad.right, 120),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _TimeFilters(
                selected: _range,
                onChanged: (v) => setState(() => _range = v),
              ),
              const SizedBox(height: 28),
              _SummaryBento(theme: theme),
              const SizedBox(height: 28),
              _TrendCard(theme: theme),
              const SizedBox(height: 28),
              _CategoryCard(theme: theme),
            ]),
          ),
        ),
      ],
    );
  }
}

class _TimeFilters extends StatelessWidget {
  const _TimeFilters({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  static const _labels = ['Day', 'Week', 'Month', 'Year'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_labels.length, (i) {
          final on = i == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 24),
            child: InkWell(
              onTap: () => onChanged(i),
              borderRadius: BorderRadius.circular(4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _labels[i],
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: on ? FinflowColors.primary : FinflowColors.secondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 2,
                    width: on ? 32 : 0,
                    decoration: BoxDecoration(
                      color: FinflowColors.primary,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SummaryBento extends StatelessWidget {
  const _SummaryBento({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 720;
        final net = Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: FinflowColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NET BALANCE',
                style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
              ),
              const SizedBox(height: 12),
              Text(
                '\$1,350',
                style: GoogleFonts.notoSerif(
                  fontSize: 44,
                  fontWeight: FontWeight.w600,
                  color: FinflowColors.primary,
                ),
              ),
            ],
          ),
        );

        final income = _SmallSummary(
          title: 'TOTAL INCOME',
          value: '\$4,200',
          valueColor: FinflowColors.onSurface,
          icon: Icons.arrow_upward,
          iconColor: FinflowColors.primary,
        );
        final expense = _SmallSummary(
          title: 'TOTAL EXPENSES',
          value: '\$2,850',
          valueColor: FinflowColors.tertiary,
          icon: Icons.arrow_downward,
          iconColor: FinflowColors.tertiary,
        );

        if (!wide) {
          return Column(
            children: [
              net,
              const SizedBox(height: 16),
              income,
              const SizedBox(height: 16),
              expense,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: net),
            const SizedBox(width: 20),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(child: income),
                  const SizedBox(width: 16),
                  Expanded(child: expense),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SmallSummary extends StatelessWidget {
  const _SmallSummary({
    required this.title,
    required this.value,
    required this.valueColor,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String value;
  final Color valueColor;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        border: Border.all(color: FinflowColors.outlineVariant.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: FinflowColors.ambientShadow,
            blurRadius: 32,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: GoogleFonts.notoSerif(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: valueColor,
                  ),
                ),
              ),
              Icon(icon, color: iconColor),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendCard extends StatelessWidget {
  const _TrendCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Spending Trend', style: theme.textTheme.headlineMedium),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: FinflowColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '+12% vs last month',
                  style: theme.textTheme.labelSmall?.copyWith(fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 160,
            child: LayoutBuilder(
              builder: (context, c) {
                return CustomPaint(
                  size: Size(c.maxWidth, 160),
                  painter: _TrendPainter(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fillPath = Path()
      ..moveTo(0, size.height * 0.82)
      ..quadraticBezierTo(size.width * 0.2, size.height * 0.62, size.width * 0.4, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.65, size.height * 0.88, size.width * 0.8, size.height * 0.42)
      ..quadraticBezierTo(size.width * 0.92, size.height * 0.35, size.width, size.height * 0.52)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          FinflowColors.primary.withValues(alpha: 0.28),
          FinflowColors.primary.withValues(alpha: 0.02),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePath = Path()
      ..moveTo(0, size.height * 0.82)
      ..quadraticBezierTo(size.width * 0.2, size.height * 0.62, size.width * 0.4, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.65, size.height * 0.88, size.width * 0.8, size.height * 0.42)
      ..quadraticBezierTo(size.width * 0.92, size.height * 0.35, size.width, size.height * 0.52);

    canvas.drawPath(
      linePath,
      Paint()
        ..color = FinflowColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusCard),
        border: Border.all(color: FinflowColors.outlineVariant.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: FinflowColors.ambientShadow,
            blurRadius: 32,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('By Category', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 24),
          const _CategoryBarRow(label: 'Housing', percent: 0.45, fill: FinflowColors.primary),
          const SizedBox(height: 20),
          const _CategoryBarRow(
            label: 'Food & Dining',
            percent: 0.25,
            fill: FinflowColors.primaryContainer,
          ),
          const SizedBox(height: 20),
          const _CategoryBarRow(label: 'Transportation', percent: 0.15, fill: FinflowColors.tertiary),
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
    final pct = '${(percent * 100).round()}%';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.bodyMedium),
            Text(
              pct,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: FinflowColors.secondary,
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
                Container(color: FinflowColors.surfaceContainerHighest),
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
