import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/utils/photo_picker.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/profile_header.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final u = ref.read(authProvider).valueOrNull;
    _name = TextEditingController(text: u?.name ?? '');
    _email = TextEditingController(text: u?.email ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _avatar() async {
    final path = await pickPhoto();
    if (path == null) return;
    setState(() => _busy = true);
    try {
      await ref.read(authProvider.notifier).changeAvatar(path);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(authProvider.notifier)
          .updateProfile(name: _name.text.trim(), email: _email.text.trim());
      if (!mounted) return;
      showSnack(context, 'Profile updated');
      context.pop();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: user == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(child: ProfileHeader(user: user, onEdit: _avatar)),
                const SizedBox(height: 24),
                AppTextField(
                    controller: _name,
                    label: 'Full name',
                    prefixIcon: Icons.person_outline_rounded),
                const SizedBox(height: 14),
                AppTextField(
                    controller: _email,
                    label: 'Email (optional)',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.mail_outline_rounded),
                const SizedBox(height: 14),
                AppTextField(
                    initialValue: user.phone,
                    label: 'Mobile',
                    enabled: false,
                    prefixIcon: Icons.smartphone_rounded),
                const SizedBox(height: 24),
                AppButton(label: 'Save', onPressed: _save, loading: _busy),
              ],
            ),
    );
  }
}
