import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/controllers.dart';
import '../theme/campus_theme.dart';

enum _AuthViewMode { welcome, login, signUp, resetPassword }

/// Unified Auth Flow matching `02_welcome`, `02b_terms_conditions`, `03_log_in`,
/// `04_sign_up`, and `05_reset_password` from the Stitch UI kit.
class AuthGateScreen extends StatefulWidget {
  const AuthGateScreen({super.key});

  @override
  State<AuthGateScreen> createState() => _AuthGateScreenState();
}

class _AuthGateScreenState extends State<AuthGateScreen> {
  _AuthViewMode _mode = _AuthViewMode.welcome;

  final _loginFormKey = GlobalKey<FormState>();
  final _signUpFormKey = GlobalKey<FormState>();
  final _resetFormKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _rememberMe = true;
  bool _agreeTerms = true;
  String? _feedbackBanner;
  bool _resetSuccess = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  void _switchMode(_AuthViewMode next) {
    setState(() {
      _mode = next;
      _feedbackBanner = null;
      _resetSuccess = false;
    });
  }

  Future<void> _handleLogin(AuthController auth) async {
    setState(() => _feedbackBanner = null);
    if (!(_loginFormKey.currentState?.validate() ?? false)) return;
    final err = await auth.signIn(_emailCtrl.text, _passwordCtrl.text);
    if (err != null && mounted) {
      setState(() => _feedbackBanner = err);
    }
  }

  Future<void> _handleSignUp(AuthController auth) async {
    setState(() => _feedbackBanner = null);
    if (!(_signUpFormKey.currentState?.validate() ?? false)) return;
    if (!_agreeTerms) {
      setState(
        () => _feedbackBanner =
            'Please agree to the Terms & Conditions to create an account.',
      );
      return;
    }
    final err = await auth.signUp(
      _nameCtrl.text,
      _emailCtrl.text,
      _passwordCtrl.text,
      universityId: auth.currentUniversityId,
    );
    if (err != null && mounted) {
      setState(() => _feedbackBanner = err);
    }
  }

  Future<void> _handleResetPassword(AuthController auth) async {
    setState(() => _feedbackBanner = null);
    if (!(_resetFormKey.currentState?.validate() ?? false)) return;
    final err = await auth.resetPassword(_emailCtrl.text);
    if (!mounted) return;
    if (err != null) {
      setState(() => _feedbackBanner = err);
    } else {
      setState(() => _resetSuccess = true);
    }
  }

  Future<void> _handleGoogle(AuthController auth) async {
    setState(() => _feedbackBanner = null);
    final err = await auth.signInWithGoogle();
    if (err != null && mounted) {
      setState(() => _feedbackBanner = err);
    }
  }

  void _showTermsModal(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: CampusColors.lightSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          maxChildSize: 0.92,
          minChildSize: 0.45,
          builder: (_, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Center(
                  child: Container(
                    width: 40,
                    height: 6,
                    decoration: BoxDecoration(
                      color: CampusColors.paleOak,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Terms & Conditions',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: CampusColors.spaceIndigo,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '1. Campus Wayfinding & Safety\n'
                  'Campus Navigator provides indoor and outdoor wayfinding guidance across university campuses. Always follow posted campus safety signs and security instructions.\n\n'
                  '2. Location Permission & Privacy\n'
                  'Your GPS position is used strictly in the foreground to calculate walking routes, ETA, and on-site admin location captures. Raw shared map URLs are never logged or stored.\n\n'
                  '3. Multi-University Access & Roles\n'
                  'Student and Visitor accounts can browse, search, navigate, and use Ask Navigator. Admin privileges are strictly scoped to the administrator\'s assigned university campus via Row-Level Security.\n\n'
                  '4. Respectful Communication\n'
                  'Realtime Messages with Campus Admins must remain respectful and relevant to campus navigation, room updates, or academic facilities.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: CampusColors.blueSlate,
                  ),
                ),
                const SizedBox(height: 20),
                GradientPillButton(
                  label: 'I Understand',
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    switch (_mode) {
      case _AuthViewMode.welcome:
        return _buildWelcomeView(context, auth);
      case _AuthViewMode.login:
        return _buildLoginView(context, auth);
      case _AuthViewMode.signUp:
        return _buildSignUpView(context, auth);
      case _AuthViewMode.resetPassword:
        return _buildResetPasswordView(context, auth);
    }
  }

  // ---------------------------------------------------------------------------
  // 02_welcome
  // ---------------------------------------------------------------------------
  Widget _buildWelcomeView(BuildContext context, AuthController auth) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: CampusColors.headerWaveGradientLight,
        ),
        child: CustomPaint(
          painter: const WavePatternPainter(opacity: 0.24),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const SizedBox(height: 12),
                      // Hero card illustration
                      Container(
                        width: 240,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: CampusColors.lightSurface
                              .withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(
                              color: Color(0x242E294E),
                              blurRadius: 24,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: <Widget>[
                            SizedBox(
                              width: 72,
                              height: 72,
                              child: CustomPaint(
                                painter: CampusLogoPainter(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: CampusColors.lavenderVeil,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Icon(
                                    Icons.navigation_rounded,
                                    size: 14,
                                    color: CampusColors.amethyst,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Smart Campus Map',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: CampusColors.spaceIndigo,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Welcome to\nCampus Navigator',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          height: 36 / 28,
                          letterSpacing: -0.3,
                          color: CampusColors.spaceIndigo,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Find lecture rooms, examination halls, teachers\' offices, labs, and facilities with turn-by-turn map guidance.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 21 / 14,
                          color: CampusColors.blueSlate,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Multi-University Picker Card
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: CampusColors.lightSurfaceCard
                              .withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: CampusColors.paleOak),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Row(
                              children: <Widget>[
                                Icon(
                                  Icons.account_balance_rounded,
                                  size: 16,
                                  color: CampusColors.amethyst,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Select University Campus',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: CampusColors.spaceIndigo,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: auth.currentUniversityId,
                                isExpanded: true,
                                isDense: true,
                                dropdownColor: CampusColors.lightSurfaceCard,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                                items: auth.universities
                                    .map(
                                      (u) => DropdownMenuItem<String>(
                                        value: u.id,
                                        child: Text(
                                          u.name,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    auth.selectUniversity(val);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Action Buttons
                      GradientPillButton(
                        label: 'Log In',
                        onPressed: () => _switchMode(_AuthViewMode.login),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => _switchMode(_AuthViewMode.signUp),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            backgroundColor: CampusColors.lightSurfaceCard,
                            foregroundColor: CampusColors.spaceIndigo,
                            side: const BorderSide(
                              color: CampusColors.amethyst,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _GoogleAuthButton(
                        label: 'Continue with Google',
                        busy: auth.busy,
                        onPressed: () => _handleGoogle(auth),
                      ),
                      const SizedBox(height: 10),
                      TextButton.icon(
                        onPressed: auth.busy
                            ? null
                            : () => auth.continueAsVisitor(
                                  universityId: auth.currentUniversityId,
                                ),
                        icon: const Icon(
                          Icons.explore_outlined,
                          size: 18,
                          color: CampusColors.spaceIndigo,
                        ),
                        label: const Text(
                          'Continue as Visitor',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: CampusColors.spaceIndigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 03_log_in
  // ---------------------------------------------------------------------------
  Widget _buildLoginView(BuildContext context, AuthController auth) {
    return Scaffold(
      backgroundColor: CampusColors.lightSurface,
      body: Container(
        decoration: const BoxDecoration(
          gradient: CampusColors.headerWaveGradientLight,
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Top header with wave texture & Back
              CustomPaint(
                painter: const WavePatternPainter(opacity: 0.25),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 20, 20),
                  child: Row(
                    children: <Widget>[
                      TextButton.icon(
                        onPressed: () => _switchMode(_AuthViewMode.welcome),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: CampusColors.spaceIndigo,
                        ),
                        label: const Text(
                          'Back',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: CampusColors.spaceIndigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Overlapping white rounded sheet (`rounded-t-sheet` = 28px)
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: CampusColors.lightSurface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Color(0x1A2E294E),
                        blurRadius: 24,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                        child: Form(
                          key: _loginFormKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Text(
                                'Welcome Back',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Ready to find your way? Your route is right here.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: CampusColors.blueSlate,
                                ),
                              ),
                              const SizedBox(height: 20),

                              if (_feedbackBanner != null) ...<Widget>[
                                _ErrorAlertBanner(message: _feedbackBanner!),
                                const SizedBox(height: 16),
                              ],

                              const Text(
                                'Email',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _emailCtrl,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const <String>[
                                  AutofillHints.email,
                                ],
                                validator: AuthController.validateEmail,
                                decoration: const InputDecoration(
                                  hintText: 'ayesha.malik@ciitwah.edu.pk',
                                  prefixIcon: Icon(
                                    Icons.mail_outline_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              const Text(
                                'Password',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _passwordCtrl,
                                obscureText: _obscurePassword,
                                validator: (v) =>
                                    (v == null || v.isEmpty)
                                        ? 'Please enter your password'
                                        : null,
                                decoration: InputDecoration(
                                  hintText: 'Enter your password',
                                  prefixIcon: const Icon(
                                    Icons.lock_outline_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(
                                        () => _obscurePassword =
                                            !_obscurePassword,
                                      );
                                    },
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: CampusColors.blueSlate,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  InkWell(
                                    onTap: () => setState(
                                      () => _rememberMe = !_rememberMe,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Checkbox(
                                          value: _rememberMe,
                                          activeColor: CampusColors.amethyst,
                                          onChanged: (v) => setState(
                                            () => _rememberMe = v ?? true,
                                          ),
                                        ),
                                        const Text(
                                          'Remember me',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: CampusColors.spaceIndigo,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => _switchMode(
                                      _AuthViewMode.resetPassword,
                                    ),
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: CampusColors.amethyst,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              GradientPillButton(
                                label: 'Log In',
                                busy: auth.busy,
                                onPressed: () => _handleLogin(auth),
                              ),
                              const SizedBox(height: 20),

                              const Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Divider(
                                      color: CampusColors.lightOutline,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      'Sign in with',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: CampusColors.blueSlate,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: CampusColors.lightOutline,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              _GoogleAuthButton(
                                label: 'Continue with Google',
                                busy: auth.busy,
                                onPressed: () => _handleGoogle(auth),
                              ),
                              const SizedBox(height: 24),

                              Center(
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: <Widget>[
                                    const Text(
                                      "Don't have an account? ",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: CampusColors.blueSlate,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          _switchMode(_AuthViewMode.signUp),
                                      child: const Text(
                                        'Sign Up',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: CampusColors.amethyst,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 04_sign_up
  // ---------------------------------------------------------------------------
  Widget _buildSignUpView(BuildContext context, AuthController auth) {
    return Scaffold(
      backgroundColor: CampusColors.lightSurface,
      body: Container(
        decoration: const BoxDecoration(
          gradient: CampusColors.headerWaveGradientLight,
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              CustomPaint(
                painter: const WavePatternPainter(opacity: 0.25),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 20, 16),
                  child: Row(
                    children: <Widget>[
                      TextButton.icon(
                        onPressed: () => _switchMode(_AuthViewMode.welcome),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: CampusColors.spaceIndigo,
                        ),
                        label: const Text(
                          'Back',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: CampusColors.spaceIndigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: CampusColors.lightSurface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Color(0x1A2E294E),
                        blurRadius: 24,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                        child: Form(
                          key: _signUpFormKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Text(
                                'Create Your Account',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Save favorite rooms and message campus admins.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: CampusColors.blueSlate,
                                ),
                              ),
                              const SizedBox(height: 16),

                              if (_feedbackBanner != null) ...<Widget>[
                                _ErrorAlertBanner(message: _feedbackBanner!),
                                const SizedBox(height: 14),
                              ],

                              const Text(
                                'University Campus',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              DropdownButtonFormField<String>(
                                initialValue: auth.currentUniversityId,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.account_balance_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                ),
                                items: auth.universities
                                    .map(
                                      (u) => DropdownMenuItem<String>(
                                        value: u.id,
                                        child: Text(
                                          u.name,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    auth.selectUniversity(val);
                                  }
                                },
                              ),
                              const SizedBox(height: 14),

                              const Text(
                                'Full name',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _nameCtrl,
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                        ? 'Please enter your full name'
                                        : null,
                                decoration: const InputDecoration(
                                  hintText: 'Ayesha Malik',
                                  prefixIcon: Icon(
                                    Icons.person_outline_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              const Text(
                                'Email',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _emailCtrl,
                                keyboardType: TextInputType.emailAddress,
                                validator: AuthController.validateEmail,
                                decoration: const InputDecoration(
                                  hintText: 'ayesha.malik@ciitwah.edu.pk',
                                  prefixIcon: Icon(
                                    Icons.mail_outline_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              const Text(
                                'Password',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _passwordCtrl,
                                obscureText: _obscurePassword,
                                validator: (v) =>
                                    (v == null || v.length < 6)
                                        ? 'Password must be at least 6 characters'
                                        : null,
                                decoration: InputDecoration(
                                  hintText: 'At least 6 characters',
                                  prefixIcon: const Icon(
                                    Icons.lock_outline_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
                                    ),
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: CampusColors.blueSlate,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              const Text(
                                'Confirm password',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: CampusColors.spaceIndigo,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                controller: _confirmPasswordCtrl,
                                obscureText: _obscureConfirm,
                                validator: (v) => v != _passwordCtrl.text
                                    ? 'Passwords do not match'
                                    : null,
                                decoration: InputDecoration(
                                  hintText: 'Re-enter password',
                                  prefixIcon: const Icon(
                                    Icons.lock_reset_rounded,
                                    color: CampusColors.blueSlate,
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () => _obscureConfirm = !_obscureConfirm,
                                    ),
                                    icon: Icon(
                                      _obscureConfirm
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: CampusColors.blueSlate,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),

                              Row(
                                children: <Widget>[
                                  Checkbox(
                                    value: _agreeTerms,
                                    activeColor: CampusColors.amethyst,
                                    onChanged: (v) => setState(
                                      () => _agreeTerms = v ?? true,
                                    ),
                                  ),
                                  Expanded(
                                    child: Wrap(
                                      children: <Widget>[
                                        const Text(
                                          'I agree to the ',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: CampusColors.spaceIndigo,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => _showTermsModal(context),
                                          child: const Text(
                                            'Terms & Conditions',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: CampusColors.amethyst,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),

                              GradientPillButton(
                                label: 'Get Started',
                                busy: auth.busy,
                                onPressed: () => _handleSignUp(auth),
                              ),
                              const SizedBox(height: 16),

                              const Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Divider(
                                      color: CampusColors.lightOutline,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      'Sign up with',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: CampusColors.blueSlate,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: CampusColors.lightOutline,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              _GoogleAuthButton(
                                label: 'Continue with Google',
                                busy: auth.busy,
                                onPressed: () => _handleGoogle(auth),
                              ),
                              const SizedBox(height: 18),

                              Center(
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  children: <Widget>[
                                    const Text(
                                      'Already have an account? ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: CampusColors.blueSlate,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () =>
                                          _switchMode(_AuthViewMode.login),
                                      child: const Text(
                                        'Log In',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: CampusColors.amethyst,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 05_reset_password & 05b_reset_password_success
  // ---------------------------------------------------------------------------
  Widget _buildResetPasswordView(BuildContext context, AuthController auth) {
    return Scaffold(
      backgroundColor: CampusColors.lightSurface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _resetFormKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    TextButton.icon(
                      onPressed: () => _switchMode(_AuthViewMode.login),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: CampusColors.spaceIndigo,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: CampusColors.spaceIndigo,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: CampusColors.lavenderVeil,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Icon(
                          _resetSuccess
                              ? Icons.mark_email_read_rounded
                              : Icons.lock_reset_rounded,
                          size: 46,
                          color: CampusColors.amethyst,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _resetSuccess ? 'Check your inbox' : 'Reset Password',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: CampusColors.spaceIndigo,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _resetSuccess
                          ? 'We sent a password recovery link to ${_emailCtrl.text.trim()}. Tap the link in your email to set a new password.'
                          : 'Enter your registered campus email address and we will send you a link to reset your password.',
                      style: const TextStyle(
                        fontSize: 14,
                        color: CampusColors.blueSlate,
                      ),
                    ),
                    const SizedBox(height: 24),

                    if (_feedbackBanner != null) ...<Widget>[
                      _ErrorAlertBanner(message: _feedbackBanner!),
                      const SizedBox(height: 16),
                    ],

                    if (!_resetSuccess) ...<Widget>[
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: CampusColors.spaceIndigo,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        validator: AuthController.validateEmail,
                        decoration: const InputDecoration(
                          hintText: 'ayesha.malik@ciitwah.edu.pk',
                          prefixIcon: Icon(
                            Icons.mail_outline_rounded,
                            color: CampusColors.blueSlate,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      GradientPillButton(
                        label: 'Send reset link',
                        busy: auth.busy,
                        onPressed: () => _handleResetPassword(auth),
                      ),
                    ] else ...<Widget>[
                      GradientPillButton(
                        label: 'Back to Log In',
                        onPressed: () => _switchMode(_AuthViewMode.login),
                      ),
                    ],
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

class _ErrorAlertBanner extends StatelessWidget {
  final String message;

  const _ErrorAlertBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: CampusColors.error.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CampusColors.error, width: 1.4),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.error_outline_rounded,
            color: CampusColors.error,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: CampusColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoogleAuthButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool busy;

  const _GoogleAuthButton({
    required this.label,
    required this.onPressed,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      decoration: BoxDecoration(
        color: CampusColors.lightSurfaceCard,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: CampusColors.lightOutline),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x0F2E294E),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: busy ? null : onPressed,
          borderRadius: BorderRadius.circular(999),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF4285F4),
                      width: 2.2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'G',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF4285F4),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: CampusColors.spaceIndigo,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
