import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _month = DateTime(2026, 11);
  int? _selectedDay;

  void _moveMonth(int offset) {
    setState(() {
      _month = DateTime(_month.year, _month.month + offset);
      _selectedDay = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstWeekday = DateTime(_month.year, _month.month).weekday % 7;
    final daysInMonth = DateUtils.getDaysInMonth(_month.year, _month.month);
    final cells = ((firstWeekday + daysInMonth + 6) ~/ 7) * 7;
    final monthName = MaterialLocalizations.of(context).formatMonthYear(_month);

    return SatuRuangShell(
      selectedTab: SatuTab.events,
      body: standardPage(
        'Kalender Event',
        [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 36,
                height: 44,
                child: Material(
                  color: SatuColors.cream,
                  borderRadius: BorderRadius.circular(8),
                  child: InkWell(
                    onTap: () => _moveMonth(-1),
                    borderRadius: BorderRadius.circular(8),
                    child: const Icon(Icons.chevron_left, color: SatuColors.ink),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    monthName,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              SizedBox(
                width: 88,
                height: 44,
                child: Material(
                  color: SatuColors.cream,
                  borderRadius: BorderRadius.circular(8),
                  child: InkWell(
                    onTap: () => _moveMonth(1),
                    borderRadius: BorderRadius.circular(8),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Next', style: TextStyle(color: SatuColors.ink, fontSize: 14)),
                        Icon(Icons.chevron_right, size: 16, color: SatuColors.ink),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              for (final day in ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'])
                Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: const TextStyle(
                        color: SatuColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cells,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final day = index - firstWeekday + 1;
              final valid = day >= 1 && day <= daysInMonth;
              final selected = valid && day == _selectedDay;
              return InkWell(
                onTap: valid ? () => setState(() => _selectedDay = day) : null,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: !valid
                        ? SatuColors.mint
                        : selected
                            ? SatuColors.teal
                            : index < 7 && day % 2 == 1
                                ? const Color(0xFFEAEAEA)
                                : SatuColors.white,
                    border: Border.all(color: SatuColors.line, width: 0.4),
                  ),
                  child: valid
                      ? Text(
                          '$day',
                          style: TextStyle(
                            color: selected ? SatuColors.white : SatuColors.ink,
                            fontSize: 14,
                          ),
                        )
                      : null,
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const SectionHeading('Event bulan ini'),
          const SizedBox(height: 12),
          for (final day in [1, 3]) ...[
            SatuCard(
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, SatuRoutes.eventManagement),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$day ${monthName.split(' ').first} ${_month.year}'),
                    const SizedBox(height: 8),
                    const Text('-\n-', style: TextStyle(color: SatuColors.muted)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
        boldTitle: false,
      ),
    );
  }
}
