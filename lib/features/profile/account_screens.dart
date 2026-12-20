import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api_client.dart';
import '../../core/providers.dart';
import '../../l10n/app_localizations.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../widgets/common.dart';
import '../../widgets/form_rows.dart';

/// Prénom, nom, email.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _first = TextEditingController(
    text: ref.read(meProvider).firstName,
  );
  late final _last = TextEditingController(text: ref.read(meProvider).lastName);
  late final _email = TextEditingController(text: ref.read(meProvider).email);
  bool _saving = false;

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = L.of(context);
    FocusScope.of(context).unfocus();
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(authProvider.notifier)
          .updateProfile(
            firstName: _first.text.trim(),
            lastName: _last.text.trim(),
            email: _email.text.trim(),
          );
      if (!mounted) return;
      showMessage(context, l.profileUpdated);
      Navigator.pop(context);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    String? required(String? v) =>
        v == null || v.trim().isEmpty ? l.fieldRequired : null;
    return FormScaffold(
      title: l.accountInfoTitle,
      formKey: _form,
      saving: _saving,
      onSave: _save,
      children: [
        GroupedList(
          header: l.identity,
          indent: Space.lg,
          footer: l.accountNameFooter,
          children: [
            FieldRow(
              label: l.firstName,
              controller: _first,
              validator: required,
              textCapitalization: TextCapitalization.words,
              autofillHints: const [AutofillHints.givenName],
            ),
            FieldRow(
              label: l.lastName,
              controller: _last,
              validator: required,
              textCapitalization: TextCapitalization.words,
              autofillHints: const [AutofillHints.familyName],
            ),
          ],
        ),
        GroupedList(
          header: l.contactHeader,
          indent: Space.lg,
          children: [
            FieldRow(
              label: l.emailLabel,
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _save(),
              validator: (v) =>
                  v == null ||
                      !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())
                  ? l.emailInvalid
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}

/// Nouveau mot de passe : les autres appareils sont déconnectés, pas celui-ci.
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  static const _minLength = 8;

  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    // Les indications se mettent à jour pendant la saisie.
    _next.addListener(_refresh);
    _confirm.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = L.of(context);
    FocusScope.of(context).unfocus();
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(authProvider.notifier)
          .changePassword(_current.text, _next.text);
      if (!mounted) return;
      showMessage(
        context,
        l.passwordChanged,
      );
      Navigator.pop(context);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) {
        showMessage(
          context,
          e.status == 401 ? l.currentPasswordWrong : e.message,
          error: true,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final longEnough = _next.text.length >= _minLength;
    final same = _next.text.isNotEmpty && _next.text == _confirm.text;
    final different = _next.text.isNotEmpty && _next.text != _current.text;

    final l = L.of(context);
    return FormScaffold(
      title: l.passwordLabel,
      formKey: _form,
      saving: _saving,
      onSave: _save,
      children: [
        GroupedList(
          header: l.currentPasswordHeader,
          indent: Space.lg,
          children: [
            FieldRow(
              label: l.currentLabel,
              controller: _current,
              obscure: true,
              autofocus: true,
              autofillHints: const [AutofillHints.password],
              validator: (v) => v == null || v.isEmpty
                  ? l.enterCurrentPassword
                  : null,
            ),
          ],
        ),
        GroupedList(
          header: l.newPasswordHeader,
          indent: Space.lg,
          children: [
            FieldRow(
              label: l.newLabel,
              controller: _next,
              obscure: true,
              autofillHints: const [AutofillHints.newPassword],
              validator: (v) => v == null || v.length < _minLength
                  ? l.passwordMinChars(_minLength)
                  : v == _current.text
                  ? l.passwordChooseDifferent
                  : null,
            ),
            FieldRow(
              label: l.confirmLabel,
              controller: _confirm,
              obscure: true,
              autofillHints: const [AutofillHints.newPassword],
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _save(),
              validator: (v) =>
                  v != _next.text ? l.passwordMismatch : null,
            ),
          ],
        ),
        const SizedBox(height: Space.md),
        _Rule(ok: longEnough, label: l.passwordMinChars(_minLength)),
        _Rule(ok: different, label: l.ruleDifferent),
        _Rule(ok: same, label: l.ruleMatch),
        const SizedBox(height: Space.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          child: Text(
            l.passwordLogoutNote,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.ok, required this.label});

  final bool ok;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = ok
        ? toneColor(context, Tone.success)
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: 3),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_circle_rounded : Icons.circle_outlined,
            size: 16,
            color: color,
          ),
          const SizedBox(width: Space.sm),
          Expanded(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
