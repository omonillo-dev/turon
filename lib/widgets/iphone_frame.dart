import 'package:material_ui/material_ui.dart';

class IPhone15ProMaxFrame extends StatefulWidget {
  final Widget child;

  const IPhone15ProMaxFrame({super.key, required this.child});

  @override
  State<IPhone15ProMaxFrame> createState() => _IPhone15ProMaxFrameState();
}

class _IPhone15ProMaxFrameState extends State<IPhone15ProMaxFrame> {
  bool enableFrame = true;

  @override
  Widget build(BuildContext context) {
    if (!enableFrame) {
      return widget.child;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0F1015),
      body: Stack(
        children: [
          // Background ambient glow
          Center(
            child: Container(
              width: 500,
              height: 980,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8B5CF6).withValues(alpha: 0.12),
              ),
            ),
          ),

          // iPhone 15 Pro Max Container
          Center(
            child: Container(
              width: 420, // iPhone 15 Pro Max width scaling
              height: 870, // iPhone 15 Pro Max height scaling
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(54), // Curved screen
                border: Border.all(
                  color: const Color(0xFF4A4B53), // Natural Titanium Bezel
                  width: 6,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.8),
                    blurRadius: 40,
                    spreadRadius: 10,
                    offset: const Offset(0, 20),
                  ),
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(48),
                child: Stack(
                  children: [
                    // Main App Content inside iPhone Screen
                    Positioned.fill(child: widget.child),

                    // Top iOS Status Bar & Dynamic Island Overlay
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: 54,
                      child: IgnorePointer(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Time 9:41
                              const Text(
                                '9:41',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Roboto',
                                ),
                              ),

                              // Dynamic Island Pill
                              Container(
                                width: 120,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.08),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      width: 10,
                                      height: 10,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF1C1C1E),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF0F172A),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.blueAccent.withValues(
                                            alpha: 0.4,
                                          ),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Status Bar Icons (Signal, Wi-Fi, Battery)
                              Row(
                                children: const [
                                  Icon(
                                    Icons.signal_cellular_alt_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.wifi_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.battery_full_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Bottom iOS Home Indicator Bar
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: Center(
                          child: Container(
                            width: 135,
                            height: 5,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Floating Frame Control Toggle Badge in Top Right
          Positioned(
            top: 20,
            right: 20,
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  enableFrame = !enableFrame;
                });
              },
              icon: const Icon(Icons.phone_iphone_rounded, size: 18),
              label: Text(enableFrame ? 'Toliq ekran' : 'iPhone 15 Pro Max'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E2132),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
