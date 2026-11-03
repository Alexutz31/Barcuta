import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_routes.dart';
import '../generated/l10n.dart';
import '../repositories/name_repository.dart';
import 'home_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    NameRepository().getName().then((value) {
      if (mounted && value != null && value.isNotEmpty) {
        _nameController.text = value;
      }
    });
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F1E4),
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );

            return LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 740;
                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(24, compact ? 8 : 16, 24, 24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _HomeHeading(compact: compact),
                          SizedBox(height: compact ? 4 : 12),
                          SizedBox(
                            height: compact ? 174 : 218,
                            child: _TabletopIllustration(compact: compact),
                          ),
                          SizedBox(height: compact ? 8 : 16),
                          _FieldWithSparks(
                            child: TextField(
                              controller: _nameController,
                              style: const TextStyle(
                                fontFamily: 'LilitaOne',
                                fontSize: 20,
                              ),
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.done,
                              decoration: _fieldDecoration(
                                label: strings.yourNameHint,
                                icon: Icons.person_outline_rounded,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _CozyActionButton(
                            label: strings.hostGame.toUpperCase(),
                            onPressed: isLoading ? null : _hostGame,
                            color: const Color(0xFF087BFA),
                            disabledColor: colors.surfaceContainerHighest,
                            accentColor: const Color(0xFF0786FF),
                            onColor: Colors.white,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(color: Color(0xFFD9CFBD)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                child: Text(
                                  strings.or.toUpperCase(),
                                  style: const TextStyle(
                                    fontFamily: 'LilitaOne',
                                    color: Color(0xFF5D5B64),
                                    fontSize: 15,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Divider(color: Color(0xFFD9CFBD)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _FieldWithSparks(
                            child: TextField(
                              controller: _codeController,
                              style: const TextStyle(
                                fontFamily: 'LilitaOne',
                                fontSize: 20,
                              ),
                              keyboardType: TextInputType.number,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.go,
                              maxLength: 4,
                              decoration: _fieldDecoration(
                                label: strings.gameCodeHint,
                                icon: Icons.tag_rounded,
                              ).copyWith(counterText: ''),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _CozyActionButton(
                            label: strings.joinGame.toUpperCase(),
                            onPressed: isLoading ? null : _joinGame,
                            color: const Color(0xFFF33D55),
                            disabledColor: colors.surfaceContainerHighest,
                            accentColor: const Color(0xFFFF3658),
                            onColor: Colors.white,
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Gather your crew and play.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'LilitaOne',
                              color: Color(0xFF4C4B55),
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: label,
      hintStyle: const TextStyle(
        fontFamily: 'LilitaOne',
        fontSize: 20,
        color: Color(0xFF85838A),
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF85838A), size: 27),
      filled: true,
      fillColor: const Color(0xFFFFFEFA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: const BorderSide(color: Color(0xFFB8B4B0), width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: const BorderSide(color: Color(0xFF087BFA), width: 2),
      ),
    );
  }

  Future<void> _hostGame() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    try {
      final gameId = await context.read<HomeCubit>().hostGameWithName(name);
      if (!mounted) return;
      context.go('${AppRoutes.lounge}?gameId=$gameId&isHost=true');
    } catch (_) {
      _showGameActionError();
    }
  }

  Future<void> _joinGame() async {
    final code = _codeController.text.trim();
    final nameRepository = context.read<NameRepository>();
    final homeCubit = context.read<HomeCubit>();
    final enteredName = _nameController.text.trim();
    final name = enteredName.isEmpty
        ? (await nameRepository.getName() ?? '')
        : enteredName;
    if (code.length != 4 || name.isEmpty) return;
    try {
      final join = await homeCubit.joinGameWithName(
        code: code,
        playerName: name,
      );
      if (!mounted) return;
      context.go('${AppRoutes.lounge}?gameId=${join.$1}&isHost=false');
    } catch (error) {
      if (!mounted) return;
      final strings = S.of(context);
      final message = error is StateError && error.message == 'game_not_found'
          ? strings.gameCodeNotFound
          : strings.gameActionFailed;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _showGameActionError() {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(S.of(context).gameActionFailed)));
  }
}

class _CozyActionButton extends StatelessWidget {
  const _CozyActionButton({
    required this.label,
    required this.onPressed,
    required this.color,
    required this.disabledColor,
    required this.accentColor,
    required this.onColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color disabledColor;
  final Color accentColor;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IgnorePointer(
            child: CustomPaint(
              size: const Size(26, 56),
              painter: _ButtonSparkPainter(color: accentColor),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Stack(
                fit: StackFit.loose,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: onColor,
                        disabledBackgroundColor: disabledColor,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontFamily: 'LilitaOne',
                          fontSize: 23,
                          letterSpacing: .5,
                        ),
                        elevation: 4,
                        shadowColor: color.withValues(alpha: .35),
                      ),
                      child: Text(label),
                    ),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: CustomPaint(
                        painter: _ButtonShinePainter(
                          color: Colors.white.withValues(alpha: .32),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          IgnorePointer(
            child: Transform.flip(
              flipX: true,
              child: CustomPaint(
                size: const Size(26, 56),
                painter: _ButtonSparkPainter(color: accentColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldWithSparks extends StatelessWidget {
  const _FieldWithSparks({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const sparkColor = Color(0xFFF6B51B);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const IgnorePointer(
            child: CustomPaint(
              size: Size(26, 56),
              painter: _FieldSparkPainter(color: sparkColor),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(child: child),
          const SizedBox(width: 4),
          IgnorePointer(
            child: Transform.flip(
              flipX: true,
              child: const CustomPaint(
                size: Size(26, 56),
                painter: _FieldSparkPainter(color: sparkColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ButtonShinePainter extends CustomPainter {
  const _ButtonShinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: .12),
            color.withValues(alpha: .04),
            color.withValues(alpha: 0),
          ],
          stops: const [0, .32, .78],
        ).createShader(Offset.zero & size),
    );

    final shine = Path()
      ..moveTo(size.width * .045, size.height * .18)
      ..cubicTo(
        size.width * .105,
        size.height * .035,
        size.width * .195,
        size.height * .045,
        size.width * .255,
        size.height * .15,
      )
      ..cubicTo(
        size.width * .205,
        size.height * .28,
        size.width * .115,
        size.height * .33,
        size.width * .055,
        size.height * .265,
      )
      ..cubicTo(
        size.width * .015,
        size.height * .225,
        size.width * .02,
        size.height * .19,
        size.width * .045,
        size.height * .18,
      )
      ..close();
    canvas.drawPath(
      shine,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withValues(alpha: .12)],
        ).createShader(Offset.zero & size),
    );

    final glint = Path()
      ..moveTo(size.width * .065, size.height * .32)
      ..cubicTo(
        size.width * .11,
        size.height * .39,
        size.width * .18,
        size.height * .37,
        size.width * .22,
        size.height * .30,
      );
    canvas.drawPath(
      glint,
      Paint()
        ..color = color.withValues(alpha: .55)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ButtonShinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ButtonSparkPainter extends CustomPainter {
  const _ButtonSparkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    final rays = [
      (Offset(25, 9), Offset(12, 3)),
      (Offset(25, 27), Offset(7, 27)),
      (Offset(25, 45), Offset(12, 51)),
    ];
    for (final (start, end) in rays) {
      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ButtonSparkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _FieldSparkPainter extends CustomPainter {
  const _FieldSparkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width - 1, size.height * .25),
      Offset(size.width * .44, size.height * .12),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - 1, size.height * .5),
      Offset(size.width * .28, size.height * .5),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - 1, size.height * .75),
      Offset(size.width * .44, size.height * .88),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _FieldSparkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _HomeHeading extends StatelessWidget {
  const _HomeHeading({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Barcuța',
      image: true,
      child: Image.asset(
        'assets/images/game/barcuta_logo.png',
        width: compact ? 190 : 230,
        height: compact ? 108 : 132,
        fit: BoxFit.contain,
      ),
    );
  }
}

class _TabletopIllustration extends StatelessWidget {
  const _TabletopIllustration({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Players gathered around the Barcuța card table',
      image: true,
      child: Image.asset(
        compact
            ? 'assets/images/game/home_table_hero_transparent.png'
            : 'assets/images/game/home_table_hero.png',
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
