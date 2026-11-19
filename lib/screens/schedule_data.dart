class ScheduleItem {
  const ScheduleItem({
    required this.title,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.location,
    this.kind = 'Kegiatan Divisi',
    this.scope = 'Divisi Publikasi',
    this.note = '',
    this.remindMembers = true,
  });

  final String title;
  final DateTime date;
  final String startTime;
  final String endTime;
  final String location;
  final String kind;
  final String scope;
  final String note;
  final bool remindMembers;
}

abstract final class ScheduleDemo {
  static final List<ScheduleItem> items = [
    ScheduleItem(
      title: 'Briefing panitia',
      date: DateTime(2026, 11, 18),
      startTime: '19.00',
      endTime: '20.00',
      location: 'Ruang Rapat B',
      kind: 'Acara event',
      scope: 'Semua panitia',
    ),
    ScheduleItem(
      title: 'Festival Kampus 2026',
      date: DateTime(2026, 11, 21),
      startTime: '09.00',
      endTime: '17.00',
      location: 'Aula Utama',
      kind: 'Acara event',
      scope: 'Semua panitia',
    ),
  ];

  static String monthName(int month) => const [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
  ][month - 1];
}
