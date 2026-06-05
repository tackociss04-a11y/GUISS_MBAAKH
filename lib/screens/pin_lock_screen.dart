import 'package:flutter/material.dart';

class PinLockScreen extends StatefulWidget {
  final String correctPin;
  final VoidCallback onUnlocked;

  const PinLockScreen({
    super.key,
    required this.correctPin,
    required this.onUnlocked,
  });

  @override
  State<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends State<PinLockScreen>
    with SingleTickerProviderStateMixin {
  String _entered = '';
  bool _error = false;
  late AnimationController _shakeCtrl;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _shakeCtrl, curve: Curves.elasticIn));
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    super.dispose();
  }

  void _onKey(String digit) {
    if (_entered.length >= 4) return;
    setState(() {
      _entered += digit;
      _error = false;
    });
    if (_entered.length == 4) {
      Future.delayed(const Duration(milliseconds: 100), _check);
    }
  }

  void _onDelete() {
    if (_entered.isEmpty) return;
    setState(() => _entered = _entered.substring(0, _entered.length - 1));
  }

  void _check() {
    if (_entered == widget.correctPin) {
      widget.onUnlocked();
    } else {
      setState(() => _error = true);
      _shakeCtrl.forward(from: 0).then((_) {
        setState(() {
          _entered = '';
          _error = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8527A), Color(0xFFB52060)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.lock_rounded, color: Colors.white, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Entrez votre code PIN',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),
              AnimatedBuilder(
                animation: _shakeAnim,
                builder: (context, child) {
                  final offset = _error
                      ? 12 * (0.5 - (_shakeAnim.value % 0.25) / 0.25).abs()
                      : 0.0;
                  return Transform.translate(
                    offset: Offset(offset, 0),
                    child: child,
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) {
                    final filled = i < _entered.length;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _error
                            ? Colors.red.shade300
                            : filled
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.3),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    );
                  }),
                ),
              ),
              if (_error) ...[
                const SizedBox(height: 12),
                const Text(
                  'Code incorrect',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
              const Spacer(),
              _numpad(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _numpad() {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '⌫'],
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Column(
        children: keys.map((row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: row.map((key) {
              if (key.isEmpty) return const SizedBox(width: 72, height: 72);
              final isDelete = key == '⌫';
              return GestureDetector(
                onTap: isDelete ? _onDelete : () => _onKey(key),
                child: Container(
                  width: 72,
                  height: 72,
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isDelete
                        ? const Icon(
                            Icons.backspace_outlined,
                            color: Colors.white,
                            size: 22,
                          )
                        : Text(
                            key,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
