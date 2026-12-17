import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/registration_entry.dart';
import '../widgets/theme_toggle_button.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static const List<String> _majors = <String>[
    'Computer Science',
    'Software Engineering',
    'Artificial Intelligence',
    'Cybersecurity',
    'Data Science',
    'Information Systems',
  ];

  /// Starts disabled and switches to onUserInteraction after the first failed submit.
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  bool _obscurePassword = true;
  String? _selectedMajor;
  double _experienceLevel = 3.0;
  bool _acceptedTerms = false;

  /// Incremented on Reset to guarantee Dropdown and FormField widgets rebuild cleanly.
  int _resetCounter = 0;

  // Saved field values populated by _formKey.currentState!.save().
  String _savedFullName = '';
  String _savedEmail = '';
  String _savedPassword = '';
  String _savedPhone = '';
  String _savedMajor = '';
  bool _savedTermsAccepted = false;

  final List<RegistrationEntry> _submittedRegistrations = <RegistrationEntry>[];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final FormState? formState = _formKey.currentState;
    if (formState == null) {
      return;
    }

    if (!formState.validate()) {
      // Enable live re-validation as the user edits fields after the first failed submit.
      if (_autovalidateMode != AutovalidateMode.onUserInteraction) {
        setState(() {
          _autovalidateMode = AutovalidateMode.onUserInteraction;
        });
      }
      return;
    }

    formState.save();
    FocusScope.of(context).unfocus();

    final RegistrationEntry entry = RegistrationEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      fullName: _savedFullName,
      email: _savedEmail,
      passwordLength: _savedPassword.length,
      phone: _savedPhone,
      major: _savedMajor,
      experienceLevel: _experienceLevel.round(),
      termsAccepted: _savedTermsAccepted,
    );

    setState(() {
      _submittedRegistrations.insert(0, entry);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Registration submitted successfully for ${entry.fullName}!',
          ),
        ),
      );

    _showSummaryDialog(entry);
  }

  void _handleReset() {
    FocusScope.of(context).unfocus();
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _phoneController.clear();

    setState(() {
      _selectedMajor = null;
      _acceptedTerms = false;
      _experienceLevel = 3.0;
      _obscurePassword = true;
      _autovalidateMode = AutovalidateMode.disabled;
      _savedFullName = '';
      _savedEmail = '';
      _savedPassword = '';
      _savedPhone = '';
      _savedMajor = '';
      _savedTermsAccepted = false;
      _resetCounter++;
    });
  }

  void _showSummaryDialog(RegistrationEntry entry) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          icon: Icon(
            Icons.verified_user_outlined,
            color: colorScheme.primary,
            size: 32.0,
          ),
          title: Text(
            'Registration Summary',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildSummaryRow(dialogContext, 'Full Name', entry.fullName),
                _buildSummaryRow(dialogContext, 'Email', entry.email),
                _buildSummaryRow(
                  dialogContext,
                  'Password',
                  '${entry.maskedPassword} (${entry.passwordLength} chars)',
                ),
                _buildSummaryRow(dialogContext, 'Phone', entry.phone),
                _buildSummaryRow(dialogContext, 'Major', entry.major),
                _buildSummaryRow(
                  dialogContext,
                  'Experience',
                  entry.experienceLabel,
                ),
                _buildSummaryRow(
                  dialogContext,
                  'Terms',
                  entry.termsAccepted ? 'Accepted' : 'Declined',
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryRow(BuildContext context, String label, String value) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 96.0,
            child: Text(
              '$label:',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Form'),
        actions: <Widget>[
          ThemeToggleButton(onToggleTheme: widget.onToggleTheme),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: _autovalidateMode,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Text(
                              'Create Student Account',
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              'Complete all required fields below to register.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 20.0),

                            // 1. Full Name (required, min 3 characters)
                            TextFormField(
                              key: const Key('full_name_field'),
                              controller: _nameController,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                                hintText: 'e.g., Saeed Al-Sleam',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                              validator: (String? value) {
                                final String trimmed = value?.trim() ?? '';
                                if (trimmed.isEmpty) {
                                  return 'Full name is required.';
                                }
                                if (trimmed.length < 3) {
                                  return 'Full name must be at least 3 characters.';
                                }
                                return null;
                              },
                              onSaved: (String? value) {
                                _savedFullName = value?.trim() ?? '';
                              },
                            ),
                            const SizedBox(height: 16.0),

                            // 2. Email (email keyboard + RegExp validation)
                            TextFormField(
                              key: const Key('email_field'),
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Email Address',
                                hintText: 'name@university.edu.sa',
                                prefixIcon: Icon(Icons.email_outlined),
                              ),
                              validator: (String? value) {
                                final String trimmed = value?.trim() ?? '';
                                if (trimmed.isEmpty) {
                                  return 'Email address is required.';
                                }
                                if (!_emailPattern.hasMatch(trimmed)) {
                                  return 'Enter a valid email address.';
                                }
                                return null;
                              },
                              onSaved: (String? value) {
                                _savedEmail = value?.trim() ?? '';
                              },
                            ),
                            const SizedBox(height: 16.0),

                            // 3. Password (obscureText, min 8 chars, visibility toggle)
                            TextFormField(
                              key: const Key('password_field'),
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: 'At least 8 characters',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  key: const Key('password_visibility_toggle'),
                                  tooltip: _obscurePassword
                                      ? 'Show password'
                                      : 'Hide password',
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: (String? value) {
                                final String text = value ?? '';
                                if (text.isEmpty) {
                                  return 'Password is required.';
                                }
                                if (text.length < 8) {
                                  return 'Password must be at least 8 characters.';
                                }
                                return null;
                              },
                              onSaved: (String? value) {
                                _savedPassword = value ?? '';
                              },
                            ),
                            const SizedBox(height: 16.0),

                            // 4. Phone Number (digits only using inputFormatters)
                            TextFormField(
                              key: const Key('phone_field'),
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(15),
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Phone Number',
                                hintText: '0512345678',
                                helperText: 'Digits only (9 to 15 digits)',
                                prefixIcon: Icon(Icons.phone_outlined),
                              ),
                              validator: (String? value) {
                                final String digits = value?.trim() ?? '';
                                if (digits.isEmpty) {
                                  return 'Phone number is required.';
                                }
                                if (digits.length < 9) {
                                  return 'Phone number must be at least 9 digits.';
                                }
                                return null;
                              },
                              onSaved: (String? value) {
                                _savedPhone = value?.trim() ?? '';
                              },
                            ),
                            const SizedBox(height: 16.0),

                            // 5. Academic Major (required DropdownButtonFormField)
                            KeyedSubtree(
                              key: ValueKey<int>(_resetCounter),
                              child: DropdownButtonFormField<String>(
                                key: const Key('major_dropdown'),
                                initialValue: _selectedMajor,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Academic Major',
                                  prefixIcon: Icon(Icons.school_outlined),
                                ),
                                hint: const Text('Select your major'),
                                items: _majors.map((String major) {
                                  return DropdownMenuItem<String>(
                                    value: major,
                                    child: Text(
                                      major,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? value) {
                                  setState(() {
                                    _selectedMajor = value;
                                  });
                                },
                                validator: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please select your academic major.';
                                  }
                                  return null;
                                },
                                onSaved: (String? value) {
                                  _savedMajor = value ?? '';
                                },
                              ),
                            ),
                            const SizedBox(height: 18.0),

                            // 6. Experience Level (Slider with divisions and label)
                            Container(
                              padding: const EdgeInsets.fromLTRB(
                                14.0,
                                12.0,
                                14.0,
                                6.0,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(12.0),
                                border: Border.all(
                                  color: colorScheme.outlineVariant,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          'Flutter Experience Level',
                                          style: textTheme.titleSmall?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0,
                                          vertical: 4.0,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colorScheme.primaryContainer,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Text(
                                          RegistrationEntry
                                              .experienceLevelLabel(
                                            _experienceLevel.round(),
                                          ),
                                          style: textTheme.labelMedium?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color:
                                                colorScheme.onPrimaryContainer,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Slider(
                                    key: const Key('experience_slider'),
                                    value: _experienceLevel,
                                    min: 1.0,
                                    max: 5.0,
                                    divisions: 4,
                                    label: RegistrationEntry
                                        .experienceLevelLabel(
                                      _experienceLevel.round(),
                                    ),
                                    onChanged: (double value) {
                                      setState(() {
                                        _experienceLevel = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16.0),

                            // 7. Terms & Conditions (Checkbox inside FormField wrapped in Material)
                            KeyedSubtree(
                              key: ValueKey<String>('terms_$_resetCounter'),
                              child: FormField<bool>(
                                initialValue: _acceptedTerms,
                                validator: (bool? value) {
                                  if (value != true) {
                                    return 'You must accept the Terms and Conditions.';
                                  }
                                  return null;
                                },
                                onSaved: (bool? value) {
                                  _savedTermsAccepted = value ?? false;
                                },
                                builder: (FormFieldState<bool> field) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Material(
                                        color:
                                            colorScheme.surfaceContainerLowest,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                          side: BorderSide(
                                            color: field.hasError
                                                ? colorScheme.error
                                                : colorScheme.outlineVariant,
                                          ),
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: CheckboxListTile(
                                          key: const Key('terms_checkbox'),
                                          value: field.value ?? false,
                                          controlAffinity:
                                              ListTileControlAffinity.leading,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 8.0,
                                          ),
                                          title: Text(
                                            'I agree to the Terms and Conditions',
                                            style:
                                                textTheme.bodyMedium?.copyWith(
                                              color: colorScheme.onSurface,
                                            ),
                                          ),
                                          onChanged: (bool? checked) {
                                            final bool nextValue =
                                                checked ?? false;
                                            field.didChange(nextValue);
                                            setState(() {
                                              _acceptedTerms = nextValue;
                                            });
                                          },
                                        ),
                                      ),
                                      if (field.hasError)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 14.0,
                                            top: 6.0,
                                          ),
                                          child: Text(
                                            field.errorText!,
                                            style:
                                                textTheme.bodySmall?.copyWith(
                                              color: colorScheme.error,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 24.0),

                            // Action buttons using modern Material 3 buttons styled via styleFrom & theme.
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: OutlinedButton.icon(
                                    key: const Key('reset_button'),
                                    onPressed: _handleReset,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: colorScheme.primary,
                                    ),
                                    icon: const Icon(Icons.refresh_rounded),
                                    label: const Text(
                                      'Reset',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12.0),
                                Expanded(
                                  child: FilledButton.icon(
                                    key: const Key('submit_button'),
                                    onPressed: _handleSubmit,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: colorScheme.primary,
                                      foregroundColor: colorScheme.onPrimary,
                                    ),
                                    icon:
                                        const Icon(Icons.check_circle_outline),
                                    label: const Text(
                                      'Submit',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24.0),

                  // Submitted Registrations section demonstrating Dismissible & GestureDetector.
                  _buildSubmittedSection(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmittedSection(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Submitted Registrations (${_submittedRegistrations.length})',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4.0),
        Text(
          'Swipe left on any card to delete, or long-press to inspect details.',
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12.0),
        if (_submittedRegistrations.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.inbox_outlined,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      'No submitted registrations yet. Fill and submit the form above.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _submittedRegistrations.length,
            separatorBuilder: (BuildContext context, int index) =>
                const SizedBox(height: 10.0),
            itemBuilder: (BuildContext context, int index) {
              final RegistrationEntry entry = _submittedRegistrations[index];

              // Gesture 1: Dismissible enables swipe-to-delete with Undo support.
              return Dismissible(
                key: ValueKey<String>(entry.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        'Delete',
                        style: textTheme.labelLarge?.copyWith(
                          color: colorScheme.onErrorContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Icon(
                        Icons.delete_outline,
                        color: colorScheme.onErrorContainer,
                      ),
                    ],
                  ),
                ),
                onDismissed: (DismissDirection direction) {
                  final RegistrationEntry removedEntry = entry;
                  final int removedIndex = index;

                  setState(() {
                    _submittedRegistrations.removeAt(removedIndex);
                  });

                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text('Deleted ${removedEntry.fullName}.'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            setState(() {
                              final int insertAt =
                                  removedIndex <= _submittedRegistrations.length
                                      ? removedIndex
                                      : _submittedRegistrations.length;
                              _submittedRegistrations.insert(
                                insertAt,
                                removedEntry,
                              );
                            });
                          },
                        ),
                      ),
                    );
                },
                // Gesture 2: GestureDetector opens the full summary dialog on long-press.
                child: GestureDetector(
                  onLongPress: () => _showSummaryDialog(entry),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 6.0,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: colorScheme.secondaryContainer,
                        child: Icon(
                          Icons.person_outline,
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      title: Text(
                        entry.fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        '${entry.major} • ${entry.email}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 4.0,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          'Lvl ${entry.experienceLevel}',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}