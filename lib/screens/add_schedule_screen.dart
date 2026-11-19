import 'package:flutter/material.dart';

import 'package:flutterfun/screens/schedule_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class AddScheduleScreen extends StatefulWidget {
  const AddScheduleScreen({super.key});

  @override
  State<AddScheduleScreen> createState() => _AddScheduleScreenState();
}

class _AddScheduleScreenState extends State<AddScheduleScreen> {
  final _title = TextEditingController();
  final _location = TextEditingController();
  final _note = TextEditingController();
  String _kind = 'Kegiatan Divisi';
  String _scope = 'Divisi Publikasi';
  DateTime _date = DateTime(2026, 11, 18);
  TimeOfDay _start = const TimeOfDay(hour: 13, minute: 0);
  TimeOfDay _end = const TimeOfDay(hour: 14, minute: 30);
  bool _remindMembers = true;

  @override
  void dispose() {
    _title.dispose();
    _location.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.events,
    showBack: true,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      children: [
        const SizedBox(height: 36, child: PageHeading('Tambah Jadwal', bold: true)),
        const SizedBox(height: 2),
        const SizedBox(height: 36, child: Text('Ketua: agenda acara  ·  Koordinator: kegiatan divisi',
            style: TextStyle(fontSize: 12, color: SatuColors.muted))),
        const SizedBox(height: 10),
        const _ScheduleLabel('Jenis jadwal'),
        const SizedBox(height: 4),
        Row(children: [
          Expanded(child: _kindOption('Kegiatan Divisi')),
          const SizedBox(width: 8),
          Expanded(child: _kindOption('Acara event')),
        ]),
        const SizedBox(height: 14),
        const _ScheduleLabel('Nama kegiatan'),
        const SizedBox(height: 4),
        SizedBox(height: 46, child: TextField(controller: _title,
            decoration: const InputDecoration(isDense: true, hintText: 'Contoh: Rapat persiapan publikasi'))),
        const SizedBox(height: 14),
        Row(children: const [
          Expanded(child: _ScheduleLabel('Tanggal')),
          SizedBox(width: 16),
          Expanded(child: _ScheduleLabel('Waktu')),
        ]),
        const SizedBox(height: 4),
        Row(children: [
          Expanded(child: _choiceField(
            label: '${_date.day} ${ScheduleDemo.monthName(_date.month)} ${_date.year}',
            icon: Icons.calendar_month_outlined,
            onTap: _pickDate,
          )),
          const SizedBox(width: 16),
          Expanded(child: _choiceField(label: '${_timeLabel(_start)} – ${_timeLabel(_end)}', onTap: _pickTime)),
        ]),
        const SizedBox(height: 14),
        const _ScheduleLabel('Lokasi / tautan'),
        const SizedBox(height: 4),
        SizedBox(height: 46, child: TextField(controller: _location,
            decoration: const InputDecoration(isDense: true, hintText: 'Ruang rapat / Google Meet')),
        ),
        const SizedBox(height: 14),
        const _ScheduleLabel('Cakupan jadwal'),
        const SizedBox(height: 4),
        SizedBox(height: 46, child: DropdownButtonFormField<String>(
          initialValue: _scope,
          isDense: true,
          decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
          items: const ['Divisi Publikasi', 'Divisi Acara', 'Divisi Perlengkapan', 'Divisi Dokumentasi', 'Semua panitia']
              .map((value) => DropdownMenuItem(value: value, child: Text(value, style: const TextStyle(fontSize: 13))))
              .toList(),
          onChanged: (value) { if (value != null) setState(() => _scope = value); },
        )),
        const SizedBox(height: 6),
        const SizedBox(height: 32, child: Text('Ketua dapat memilih semua panitia atau satu divisi.',
            style: TextStyle(fontSize: 11, color: SatuColors.muted))),
        const SizedBox(height: 5),
        const _ScheduleLabel('Catatan kegiatan (opsional)'),
        const SizedBox(height: 4),
        SizedBox(height: 66, child: TextField(
          controller: _note,
          minLines: null,
          maxLines: null,
          expands: true,
          textAlignVertical: TextAlignVertical.top,
          decoration: const InputDecoration(isDense: true,
            hintText: 'Tambahkan agenda atau hal yang perlu disiapkan…', contentPadding: EdgeInsets.all(14)),
        )),
        const SizedBox(height: 14),
        InkWell(
          onTap: () => setState(() => _remindMembers = !_remindMembers),
          child: Row(children: [
            Container(width: 18, height: 18, alignment: Alignment.center,
              decoration: BoxDecoration(color: _remindMembers ? SatuColors.teal : SatuColors.white,
                borderRadius: BorderRadius.circular(4), border: Border.all(color: _remindMembers ? SatuColors.teal : SatuColors.muted)),
              child: _remindMembers ? const Icon(Icons.check, size: 13, color: SatuColors.white) : null),
            const SizedBox(width: 4),
            const Expanded(child: Text('Ingatkan anggota 1 hari sebelumnya',
                style: TextStyle(fontSize: 13, color: SatuColors.ink))),
          ]),
        ),
        const SizedBox(height: 17),
        SatuButton(label: 'Simpan Jadwal', height: 46, onPressed: _saveSchedule),
      ],
    ),
  );

  Widget _kindOption(String value) {
    final selected = _kind == value;
    return InkWell(
      onTap: () => setState(() {
        _kind = value;
        if (_kind == 'Acara event') _scope = 'Semua panitia';
        if (_kind == 'Kegiatan Divisi' && _scope == 'Semua panitia') _scope = 'Divisi Publikasi';
      }),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: selected ? const Color(0xFFEAF5F2) : SatuColors.white,
          borderRadius: BorderRadius.circular(8), border: Border.all(color: selected ? SatuColors.teal : SatuColors.line)),
        child: Row(children: [
          Expanded(child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: SatuColors.ink, fontWeight: selected ? FontWeight.w600 : FontWeight.w400))),
          if (value == 'Acara event') const Icon(Icons.chevron_right, size: 18, color: SatuColors.muted),
        ]),
      ),
    );
  }

  Widget _choiceField({required String label, required VoidCallback onTap, IconData? icon}) =>
      SizedBox(height: 46, child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft, foregroundColor: SatuColors.ink,
            padding: const EdgeInsets.symmetric(horizontal: 12), side: const BorderSide(color: SatuColors.line),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        child: Row(children: [
          Expanded(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12))),
          if (icon != null) Icon(icon, size: 17, color: SatuColors.muted),
        ]),
      ));

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (selected != null) setState(() => _date = selected);
  }

  Future<void> _pickTime() async {
    final selected = await showTimePicker(context: context, initialTime: _start);
    if (selected != null) {
      setState(() {
        _start = selected;
        final startMinutes = selected.hour * 60 + selected.minute;
        final endMinutes = (startMinutes + 90) % (24 * 60);
        _end = TimeOfDay(hour: endMinutes ~/ 60, minute: endMinutes % 60);
      });
    }
  }

  String _timeLabel(TimeOfDay time) => '${time.hour.toString().padLeft(2, '0')}.${time.minute.toString().padLeft(2, '0')}';

  void _saveSchedule() {
    if (_title.text.trim().isEmpty || _location.text.trim().isEmpty) {
      showSatuMessage(context, 'Isi nama kegiatan dan lokasi atau tautan.');
      return;
    }
    ScheduleDemo.items.add(ScheduleItem(
      title: _title.text.trim(), date: _date, startTime: _timeLabel(_start), endTime: _timeLabel(_end),
      location: _location.text.trim(), kind: _kind, scope: _scope, note: _note.text.trim(), remindMembers: _remindMembers,
    ));
    Navigator.pop(context, true);
  }
}

class _ScheduleLabel extends StatelessWidget {
  const _ScheduleLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Text(label, style: const TextStyle(fontSize: 14, color: SatuColors.ink));
}
