import 'package:material_ui/material_ui.dart';

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
  }) : assert(maxValue > 0),
       assert(initialValue >= 0 && initialValue <= maxValue);

  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late int _value;
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _pulse = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.13), weight: 35),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.13,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 65,
      ),
    ]).animate(_controller);
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = widget.animationDuration;
    if (oldWidget.initialValue != widget.initialValue) {
      _value = widget.initialValue;
    } else if (_value > widget.maxValue) {
      _value = widget.maxValue;
    }
  }

  void _change(int delta) {
    final next = (_value + delta).clamp(0, widget.maxValue);
    if (next == _value) return;
    setState(() => _value = next);
    if (!MediaQuery.disableAnimationsOf(context)) _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxed = _value == widget.maxValue;
    final color = maxed
        ? theme.colorScheme.tertiary
        : widget.primaryColor ?? theme.colorScheme.primary;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : widget.animationDuration;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ScaleTransition(
                scale: _pulse,
                alignment: Alignment.centerLeft,
                child: AnimatedDefaultTextStyle(
                  duration: duration,
                  style: theme.textTheme.displaySmall!.copyWith(color: color),
                  child: Text(
                    '$_value',
                    semanticsLabel: 'Значення $_value з ${widget.maxValue}',
                  ),
                ),
              ),
            ),
            PressBounce(
              child: IconButton.filledTonal(
                tooltip: 'Зменшити',
                onPressed: _value == 0 ? null : () => _change(-1),
                icon: const Icon(Icons.remove),
              ),
            ),
            const SizedBox(width: 6),
            PressBounce(
              child: IconButton.filled(
                tooltip: 'Збільшити',
                onPressed: maxed ? null : () => _change(1),
                icon: const Icon(Icons.add),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TweenAnimationBuilder<double>(
          tween: Tween(end: _value / widget.maxValue),
          duration: duration,
          curve: Curves.easeOutCubic,
          builder: (context, progress, _) => LinearProgressIndicator(
            value: progress,
            color: color,
            minHeight: 8,
            borderRadius: BorderRadius.circular(6),
            semanticsLabel: 'Прогрес лічильника',
          ),
        ),
      ],
    );
  }
}

class PressBounce extends StatefulWidget {
  const PressBounce({super.key, required this.child});
  final Widget child;

  @override
  State<PressBounce> createState() => _PressBounceState();
}

class _PressBounceState extends State<PressBounce> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) => _setPressed(true),
    onPointerUp: (_) => _setPressed(false),
    onPointerCancel: (_) => _setPressed(false),
    child: AnimatedScale(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 150),
      curve: _pressed ? Curves.easeOut : Curves.easeOutBack,
      scale: _pressed ? .94 : 1,
      child: widget.child,
    ),
  );
}
