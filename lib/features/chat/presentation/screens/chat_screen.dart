import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:doctor_x/core/theme/app_colors.dart';
import 'package:doctor_x/core/theme/app_typography.dart';
import 'package:doctor_x/core/theme/app_tokens.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.doctorId});
  final String doctorId;
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  final List<_Msg> _messages = [
    _Msg('Hello, how are you feeling today?', false, '10:01 AM'),
    _Msg('I have been experiencing chest tightness after exercise', true, '10:03 AM'),
    _Msg('How long has this been happening? Any shortness of breath?', false, '10:04 AM'),
    _Msg('About 2 weeks. Yes, mild shortness of breath too.', true, '10:06 AM'),
    _Msg('I see. Let us schedule a checkup. I will check your available slots.', false, '10:07 AM'),
  ];

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Msg(text, true, '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')} ${DateTime.now().hour < 12 ? "AM" : "PM"}'));
      _msgCtrl.clear();
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
        title: Row(children: [
          CircleAvatar(radius: 18, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 18)),
          const Gap(10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Dr. Dana Ashraf', style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary)),
            Row(children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle)),
              const Gap(4),
              Text('Online', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w600)),
            ]),
          ]),
        ]),
        actions: [
          IconButton(icon: const Icon(Icons.videocam_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.phone_outlined), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: EdgeInsets.all(tokens.spacingMd),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) => _MessageBubble(msg: _messages[i], index: i),
            ),
          ),
          // Input area
          Container(
            padding: EdgeInsets.fromLTRB(tokens.spacingMd, tokens.spacingSm, tokens.spacingMd, MediaQuery.of(context).padding.bottom + tokens.spacingSm),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, -4))],
            ),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _msgCtrl,
                  style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface),
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLow,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: _sendMessage,
                child: Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.msg, required this.index});
  final _Msg msg;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isMe = msg.isFromMe;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isMe) ...[
            CircleAvatar(radius: 16, backgroundColor: AppColors.primaryContainer, child: const Icon(Icons.person_rounded, color: Colors.white, size: 16)),
            const Gap(8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: isMe ? const Radius.circular(18) : const Radius.circular(4),
                  bottomRight: isMe ? const Radius.circular(4) : const Radius.circular(18),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(msg.text, style: AppTypography.textTheme.bodyMedium?.copyWith(color: isMe ? Colors.white : AppColors.onSurface, height: 1.4)),
                  const Gap(4),
                  Text(msg.time, style: AppTypography.textTheme.labelSmall?.copyWith(color: isMe ? Colors.white54 : AppColors.outline, fontSize: 10)),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: (index * 30).ms).fadeIn(duration: 200.ms).slideY(begin: 0.05, duration: 200.ms);
  }
}

class _Msg {
  const _Msg(this.text, this.isFromMe, this.time);
  final String text, time;
  final bool isFromMe;
}
