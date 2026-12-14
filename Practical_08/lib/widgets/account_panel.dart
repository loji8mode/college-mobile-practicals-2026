import 'package:flutter/material.dart';

import '../validators.dart';

class AccountPanel extends StatefulWidget {
  const AccountPanel({
    super.key,
    required this.title,
    required this.action,
    this.showName = false,
    this.showPassword = true,
    this.links = const [],
  });

  final String title;
  final String action;
  final bool showName;
  final bool showPassword;
  final List<Widget> links;

  @override
  State<AccountPanel> createState() => _AccountPanelState();
}

class _AccountPanelState extends State<AccountPanel> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Повідомлення'),
        content: Text('Дія "${widget.action}" успішно перевірена.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset('assets/logo.png', height: 64),
                    const SizedBox(height: 12),
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (widget.showName) ...[
                      TextFormField(
                        key: const ValueKey('name'),
                        controller: _name,
                        decoration: const InputDecoration(
                          labelText: 'Ім’я користувача',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: requiredValue,
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextFormField(
                      key: const ValueKey('email'),
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.alternate_email),
                      ),
                      validator: emailValidator,
                    ),
                    const SizedBox(height: 14),
                    if (widget.showPassword) ...[
                      TextFormField(
                        key: const ValueKey('password'),
                        controller: _password,
                        obscureText: _hidePassword,
                        decoration: InputDecoration(
                          labelText: 'Пароль',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _hidePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () =>
                                setState(() => _hidePassword = !_hidePassword),
                          ),
                        ),
                        validator: passwordValidator,
                      ),
                      const SizedBox(height: 16),
                    ],
                    ElevatedButton(
                      key: const ValueKey('submit'),
                      onPressed: _submit,
                      child: Text(widget.action),
                    ),
                    const SizedBox(height: 12),
                    ...widget.links,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
