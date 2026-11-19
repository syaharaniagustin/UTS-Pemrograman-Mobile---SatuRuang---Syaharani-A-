import 'package:flutter/material.dart';

import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class RoomChatScreen extends StatefulWidget {
  const RoomChatScreen({super.key});

  @override
  State<RoomChatScreen> createState() => _RoomChatScreenState();
}

class _RoomChatScreenState extends State<RoomChatScreen> {
  final _message = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage('Anda', 'Poster revisi sudah kuunggah ya.', '09.32', true),
    _ChatMessage('Jeno · Perlengkapan', 'Siap, aku cek sebelum rapat sore.', '09.35', false),
  ];

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _send() {
    final value = _message.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage('Anda', value, 'Sekarang', true));
      _message.clear();
    });
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.chat,
    body: Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
            children: [
              const PageHeading('Room Chat', bold: true),
              const SizedBox(height: 20),
              SatuCard(
                radius: 10,
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: SatuColors.teal,
                      child: Icon(Icons.groups_outlined, color: SatuColors.navy, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Panitia Event A',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '8 anggota · Grup koordinasi',
                            style: TextStyle(fontSize: 14, color: SatuColors.muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text('Hari ini', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
              ),
              const SizedBox(height: 12),
              for (final message in _messages) ...[
                Align(
                  alignment: message.mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 290),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: message.mine ? SatuColors.teal : SatuColors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            message.sender,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(message.text, style: const TextStyle(fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(
                            message.time,
                            style: const TextStyle(fontSize: 11, color: SatuColors.muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _message,
                  onSubmitted: (_) => _send(),
                  decoration: const InputDecoration(
                    isDense: true,
                    hintText: 'Tulis pesan...',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 80,
                child: SatuButton(label: 'Kirim', onPressed: _send),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _ChatMessage {
  const _ChatMessage(this.sender, this.text, this.time, this.mine);
  final String sender;
  final String text;
  final String time;
  final bool mine;
}
