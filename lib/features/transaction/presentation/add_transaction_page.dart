import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/finflow_colors.dart';
import '../../../core/widgets/finflow_decorations.dart';

/// Add transaction — mirrors `add_transaction/code.html`.
class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _amountController = TextEditingController(text: '0.00');
  final _noteController = TextEditingController();
  bool _expense = true;
  int _categoryIndex = 0;

  static const _categories = <({IconData icon, String label})>[
    (icon: Icons.restaurant_outlined, label: 'Food'),
    (icon: Icons.directions_car_outlined, label: 'Transport'),
    (icon: Icons.shopping_bag_outlined, label: 'Shopping'),
    (icon: Icons.receipt_long_outlined, label: 'Bills'),
    (icon: Icons.payments_outlined, label: 'Salary'),
    (icon: Icons.movie_outlined, label: 'Ent.'),
    (icon: Icons.more_horiz, label: 'Others'),
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = MediaQuery.paddingOf(context);

    return Scaffold(
      backgroundColor: FinflowColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(Icons.arrow_back),
                    color: FinflowColors.onSurface,
                  ),
                  Expanded(
                    child: Text(
                      'Add Transaction',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.notoSerif(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: FinflowColors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(22 + pad.left, 16, 22 + pad.right, 32),
                children: [
                  _SegmentedToggle(
                    expenseSelected: _expense,
                    onExpense: () => setState(() => _expense = true),
                    onIncome: () => setState(() => _expense = false),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'AMOUNT',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '\$',
                        style: GoogleFonts.notoSerif(
                          fontSize: 28,
                          color: FinflowColors.secondary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.notoSerif(
                            fontSize: 52,
                            height: 1.05,
                            color: FinflowColors.onSurface,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  Container(
                    padding: const EdgeInsets.all(26),
                    decoration: BoxDecoration(
                      color: FinflowColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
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
                          'CATEGORY',
                          style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
                        ),
                        const SizedBox(height: 20),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _categories.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.82,
                          ),
                          itemBuilder: (context, i) {
                            final c = _categories[i];
                            final selected = _categoryIndex == i;
                            return InkWell(
                              onTap: () => setState(() => _categoryIndex = i),
                              borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? FinflowColors.surfaceContainerHighest
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      c.icon,
                                      size: 26,
                                      color: selected ? FinflowColors.primary : FinflowColors.secondary,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      c.label,
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        fontSize: 11,
                                        color: selected ? FinflowColors.primary : FinflowColors.secondary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 28),
                        Text(
                          'DATE',
                          style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
                        ),
                        const SizedBox(height: 10),
                        _SoftField(
                          icon: Icons.calendar_today_outlined,
                          child: Text(
                            'Today, Oct 26',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'NOTE',
                          style: theme.textTheme.titleSmall?.copyWith(fontSize: 11),
                        ),
                        const SizedBox(height: 10),
                        _SoftField(
                          icon: Icons.edit_note_outlined,
                          child: TextField(
                            controller: _noteController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              hintText: 'Add a description',
                              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                                color: FinflowColors.outlineVariant,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: FinflowDecorations.primaryCtaGradient,
                      borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
                      boxShadow: [
                        BoxShadow(
                          color: FinflowColors.ambientShadow,
                          blurRadius: 32,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        onTap: widget.onClose,
                        borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Text(
                              'SAVE TRANSACTION',
                              style: theme.textTheme.labelLarge?.copyWith(
                                letterSpacing: 2,
                                fontSize: 12,
                                color: FinflowColors.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentedToggle extends StatelessWidget {
  const _SegmentedToggle({
    required this.expenseSelected,
    required this.onExpense,
    required this.onIncome,
  });

  final bool expenseSelected;
  final VoidCallback onExpense;
  final VoidCallback onIncome;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
        boxShadow: [
          BoxShadow(
            color: FinflowColors.ambientShadow,
            blurRadius: 32,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegButton(
              label: 'Expense',
              selected: expenseSelected,
              onTap: onExpense,
            ),
          ),
          Expanded(
            child: _SegButton(
              label: 'Income',
              selected: !expenseSelected,
              onTap: onIncome,
            ),
          ),
        ],
      ),
    );
  }
}

class _SegButton extends StatelessWidget {
  const _SegButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: selected ? FinflowColors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                fontSize: 13,
                color: selected ? FinflowColors.onPrimary : FinflowColors.secondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SoftField extends StatelessWidget {
  const _SoftField({required this.icon, required this.child});

  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Focus(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: FinflowColors.surfaceVariant,
          borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
        ),
        child: Row(
          children: [
            Icon(icon, color: FinflowColors.secondary, size: 22),
            const SizedBox(width: 10),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
