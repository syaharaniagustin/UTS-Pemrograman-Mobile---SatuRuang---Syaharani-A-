import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class EventManagementScreen extends StatefulWidget {
  const EventManagementScreen({super.key});

  @override
  State<EventManagementScreen> createState() => _EventManagementScreenState();
}

class _EventManagementScreenState extends State<EventManagementScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _location = TextEditingController();
  final _committee = TextEditingController();
  DateTime? _date;
  final List<_ManagedEvent> _events = [
    _ManagedEvent(
      title: 'Festival Kampus 2026',
      description: 'Perayaan karya, komunitas, dan kreativitas mahasiswa.',
      date: DateTime(2026, 11, 21),
      location: 'Aula Utama',
      committee: '24 panitia · 4 divisi',
    ),
  ];
  int? _editingIndex;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _location.dispose();
    _committee.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime(2026, 11, 12),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (date != null) setState(() => _date = date);
  }

  void _createEvent() {
    if (_title.text.trim().isEmpty) {
      showSatuMessage(context, 'Isi judul event terlebih dahulu.');
      return;
    }
    final event = _ManagedEvent(
      title: _title.text.trim(),
      description: _description.text.trim(),
      date: _date,
      location: _location.text.trim(),
      committee: _committee.text.trim(),
    );
    final wasEditing = _editingIndex != null;
    setState(() {
      if (_editingIndex == null) {
        _events.add(event);
      } else {
        _events[_editingIndex!] = event;
      }
      _editingIndex = null;
      _date = null;
      _title.clear();
      _description.clear();
      _location.clear();
      _committee.clear();
    });
    showSatuMessage(context, wasEditing ? 'Perubahan event disimpan.' : 'Event baru ditambahkan.');
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showBack: true,
    showMenu: false,
    showNotifications: true,
    selectedTab: SatuTab.events,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
      const PageHeading('Manajemen Event', bold: true),
      const SizedBox(height: 24),
      SatuCard(
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: 650,
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SectionHeading('Buat Event Baru'),
              const SizedBox(height: 20),
              _field(label: 'Judul Event', hint: 'Contoh: Festival Kampus 2026', controller: _title),
              const SizedBox(height: 20),
              _descriptionField(),
              const SizedBox(height: 20),
              const FormLabel('Tanggal Event'),
              SizedBox(height: 44, child: OutlinedButton(
                onPressed: _pickDate,
                style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft, foregroundColor: SatuColors.muted,
                  backgroundColor: SatuColors.white, padding: const EdgeInsets.symmetric(horizontal: 16),
                  side: const BorderSide(color: SatuColors.line), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                child: Row(children: [
                  Expanded(child: Text(_date == null ? 'Pilih tanggal pelaksanaan' : MaterialLocalizations.of(context).formatMediumDate(_date!))),
                  const Icon(Icons.calendar_today_outlined, size: 18),
                ]),
              )),
              const SizedBox(height: 20),
              _field(label: 'Lokasi Event', hint: 'Contoh: Gedung Student Center', controller: _location),
              const SizedBox(height: 20),
              _field(label: 'Panitia Terkait', hint: 'Pilih tim panitia terkait', controller: _committee, readOnly: true,
                onTap: () => Navigator.pushNamed(context, SatuRoutes.memberManagement), suffix: const Icon(Icons.keyboard_arrow_down)),
              const SizedBox(height: 20),
              SatuButton(label: _editingIndex == null ? 'Buat Event' : 'Simpan Perubahan', onPressed: _createEvent),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 24),
      const SectionHeading('Daftar Event'),
      const SizedBox(height: 12),
      ..._events.asMap().entries.map((entry) {
        final index = entry.key;
        final event = entry.value;
        final date = event.date == null
            ? '-'
            : '${event.date!.day} ${_months[event.date!.month - 1]} ${event.date!.year}';
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: SatuCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeading(event.title),
                const SizedBox(height: 8),
                Text(
                  '${event.description.isEmpty ? '-' : event.description}\n'
                  '$date · ${event.location.isEmpty ? '-' : event.location}\n'
                  '${event.committee.isEmpty ? '-' : event.committee}',
                  style: const TextStyle(color: SatuColors.muted, height: 1.5),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SatuButton(
                        label: 'Edit',
                        color: SatuColors.teal,
                        textColor: SatuColors.ink,
                        onPressed: () => setState(() {
                          _editingIndex = index;
                          _title.text = event.title;
                          _description.text = event.description;
                          _date = event.date;
                          _location.text = event.location;
                          _committee.text = event.committee;
                        }),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SatuButton(
                        label: 'Hapus',
                        color: SatuColors.cream,
                        textColor: SatuColors.ink,
                        onPressed: () => setState(() {
                          _events.removeAt(index);
                          if (_editingIndex == index) _editingIndex = null;
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    ]),
  );

  Widget _field({required String label, required String hint,
    required TextEditingController controller, bool readOnly = false, VoidCallback? onTap, Widget? suffix}) => SizedBox(
    height: 70,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(height: 24, child: Text(label, style: const TextStyle(fontSize: 14, color: SatuColors.ink))),
      const SizedBox(height: 6),
      SizedBox(height: 40, child: TextField(controller: controller, readOnly: readOnly, onTap: onTap,
        decoration: InputDecoration(isDense: true, hintText: hint, suffixIcon: suffix,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)))),
    ]),
  );

  Widget _descriptionField() => SizedBox(
    height: 184,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const FormLabel('Deskripsi Event'),
      Expanded(child: TextField(controller: _description, expands: true, minLines: null, maxLines: null,
        textAlignVertical: TextAlignVertical.top,
        decoration: const InputDecoration(isDense: true, hintText: 'Ceritakan tujuan acara, rangkaian kegiatan, dan info untuk panitia.',
          contentPadding: EdgeInsets.all(16)))),
    ]),
  );
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

class _ManagedEvent {
  const _ManagedEvent({
    required this.title,
    this.description = '',
    this.date,
    this.location = '',
    this.committee = '',
  });

  final String title;
  final String description;
  final DateTime? date;
  final String location;
  final String committee;
}
