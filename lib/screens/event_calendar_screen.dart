import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/schedule_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class EventCalendarScreen extends StatefulWidget {
  const EventCalendarScreen({super.key});

  @override
  State<EventCalendarScreen> createState() => _EventCalendarScreenState();
}

class _EventCalendarScreenState extends State<EventCalendarScreen> {
  DateTime _month = DateTime(2026, 11);
  int? _selectedDay;

  @override
  Widget build(BuildContext context) {
    final firstWeekday = DateTime(_month.year, _month.month).weekday % 7;
    final daysInMonth = DateUtils.getDaysInMonth(_month.year, _month.month);
    final count = ((firstWeekday + daysInMonth + 6) ~/ 7) * 7;
    final entries = ScheduleDemo.items.where((item) =>
      item.date.year == _month.year && item.date.month == _month.month &&
      (_selectedDay == null || item.date.day == _selectedDay)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    return SatuRuangShell(
      selectedTab: SatuTab.events,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 32),
        children: [
          Row(children: [
            const Expanded(child: PageHeading('Kalender Event', bold: true)),
            SizedBox(width: 122, height: 42, child: SatuButton(
              label: '＋  Tambah', height: 42, radius: 6,
              onPressed: () async {
                await Navigator.pushNamed(context, SatuRoutes.addSchedule);
                if (mounted) setState(() {});
              },
            )),
          ]),
          const SizedBox(height: 21),
          _calendar(firstWeekday, daysInMonth, count),
          const SizedBox(height: 24),
          const SectionHeading('Kegiatan bulan ini', color: SatuColors.navy),
          const SizedBox(height: 12),
          for (final item in entries) ...[
            _eventCard(item),
            const SizedBox(height: 12),
          ],
          if (entries.isEmpty)
            const SatuCard(child: Text('Belum ada kegiatan pada tanggal ini.', style: TextStyle(color: SatuColors.muted))),
        ],
      ),
    );
  }

  Widget _calendar(int firstWeekday, int daysInMonth, int count) => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    radius: 8,
    child: SizedBox(height: 328, child: Column(children: [
      SizedBox(height: 44, child: Row(children: [
        _monthButton('‹', () => _changeMonth(-1), 40),
        Expanded(child: Center(child: Text('${ScheduleDemo.monthName(_month.month)} ${_month.year}',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: SatuColors.navy)))),
        _monthButton('Next ›', () => _changeMonth(1), 76),
      ])),
      const SizedBox(height: 16),
      SizedBox(height: 268, child: Column(children: [
        Row(children: [
          for (final day in const ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'])
            Expanded(child: Center(child: Text(day, style: const TextStyle(fontSize: 12, color: SatuColors.muted, fontWeight: FontWeight.w600)))),
        ]),
        const SizedBox(height: 8),
        Expanded(child: GridView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: count,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1.08),
          itemBuilder: (context, index) {
            final day = index - firstWeekday + 1;
            final valid = day >= 1 && day <= daysInMonth;
            final selected = valid && day == _selectedDay;
            final hasItem = valid && ScheduleDemo.items.any((item) => item.date.year == _month.year && item.date.month == _month.month && item.date.day == day);
            return InkWell(
              onTap: valid ? () => setState(() => _selectedDay = _selectedDay == day ? null : day) : null,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: selected ? SatuColors.navy : SatuColors.white,
                    border: Border.all(color: SatuColors.line, width: .4)),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  if (valid) Text('$day', style: TextStyle(fontSize: 13, color: selected ? SatuColors.white : SatuColors.ink)),
                  if (hasItem) Container(width: 4, height: 4, decoration: BoxDecoration(color: selected ? SatuColors.white : SatuColors.coral, shape: BoxShape.circle)),
                ]),
              ),
            );
          },
        )),
      ])),
    ])),
  );

  Widget _monthButton(String label, VoidCallback onTap, double width) => SizedBox(
    height: 40,
    width: width,
    child: Material(
      color: SatuColors.cream,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(6),
          child: Center(child: Text(label, style: const TextStyle(fontSize: 13, color: SatuColors.ink)))),
    ),
  );

  Widget _eventCard(ScheduleItem item) => InkWell(
    onTap: () => Navigator.pushNamed(context, SatuRoutes.eventManagement),
    borderRadius: BorderRadius.circular(8),
    child: SatuCard(
      radius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SizedBox(height: 83, child: Row(children: [
        Container(width: 4, height: 66, decoration: BoxDecoration(color: SatuColors.teal, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('${item.date.day} ${ScheduleDemo.monthName(item.date.month)} ${item.date.year}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: SatuColors.navy)),
          const SizedBox(height: 4),
          Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          Text('${item.startTime} · ${item.location}', maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
        ])),
        const Icon(Icons.chevron_right, size: 20, color: SatuColors.muted),
      ])),
    ),
  );

  void _changeMonth(int offset) => setState(() {
    _month = DateTime(_month.year, _month.month + offset);
    _selectedDay = null;
  });
}
