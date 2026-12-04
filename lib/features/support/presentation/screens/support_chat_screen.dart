import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/photo_picker.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/login_prompt.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/support/domain/entities/support_msg.dart';
import 'package:akhi_lifestyle/features/support/presentation/providers/support_provider.dart';
import 'package:akhi_lifestyle/features/support/presentation/widgets/chat_bubble.dart';
import 'package:akhi_lifestyle/features/support/presentation/widgets/chat_composer.dart';

const _greeting = 'Assalamu alaikum! 🛍️ Welcome to Akhi Lifestyle.\n'
    'Ask us anything about products, prices, orders or delivery. You can send photos too.\n'
    'Our team will reply very soon 💖';

class SupportChatScreen extends ConsumerStatefulWidget {
  const SupportChatScreen({super.key});

  @override
  ConsumerState<SupportChatScreen> createState() => _ChatState();
}

class _ChatState extends ConsumerState<SupportChatScreen> {
  final _text = TextEditingController();
  final _scroll = ScrollController();
  final _msgs = <SupportMsg>[];
  final _photos = <String>[];
  Timer? _timer;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _poll();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) => _poll());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _poll() async {
    if (!ref.read(isLoggedInProvider)) return;
    try {
      final after = _msgs.isEmpty ? 0 : _msgs.last.id;
      final fresh = await ref.read(supportRepositoryProvider).list(after: after);
      if (fresh.isEmpty || !mounted) return;
      final known = _msgs.map((m) => m.id).toSet();
      setState(() => _msgs.addAll(fresh.where((m) => !known.contains(m.id))));
      _toBottom();
    } catch (_) {}
  }

  void _toBottom() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
      });

  Future<void> _attach() async {
    final path = await pickPhoto();
    if (path == null) return;
    setState(() => _busy = true);
    try {
      final url = await ref.read(supportRepositoryProvider).uploadPhoto(path);
      if (mounted) setState(() => _photos.add(url));
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _send() async {
    final t = _text.text.trim();
    if (t.isEmpty && _photos.isEmpty) return;
    setState(() => _busy = true);
    try {
      final m = await ref.read(supportRepositoryProvider).send(t, List.of(_photos));
      if (!mounted) return;
      setState(() {
        _msgs.add(m);
        _photos.clear();
        _text.clear();
      });
      _toBottom();
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(isLoggedInProvider)) {
      return Scaffold(
        appBar: AppBar(title: const Text('Live Chat')),
        body: const LoginPrompt(from: Routes.supportChat, message: 'Login to chat with us'),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Live Chat')),
      body: Column(children: [
        Expanded(
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.all(12),
            children: [
              const ChatBubble(greeting: _greeting),
              for (final m in _msgs) ChatBubble(msg: m),
            ],
          ),
        ),
        ChatComposer(
          controller: _text,
          photos: _photos,
          busy: _busy,
          onAttach: _attach,
          onRemovePhoto: (u) => setState(() => _photos.remove(u)),
          onSend: _send,
        ),
      ]),
    );
  }
}
