import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_strings.dart';
import '../providers/language_provider.dart';
import '../theme/app_theme.dart';

class InstallGuideScreen extends StatefulWidget {
  const InstallGuideScreen({super.key});

  @override
  State<InstallGuideScreen> createState() => _InstallGuideScreenState();
}

class _InstallGuideScreenState extends State<InstallGuideScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<LanguageProvider>().strings;

    return Scaffold(
      body: Column(
        children: [
          _buildHeader(s),
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: [
                _IosGuide(s: s),
                _AndroidGuide(s: s),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppStrings s) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 20, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.installTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            )),
                        const SizedBox(height: 2),
                        Text(s.installSubtitle,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 12,
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            TabBar(
              controller: _tab,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 13),
              tabs: [
                Tab(
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.apple, size: 16),
                      const SizedBox(width: 6),
                      Text(s.iosTab),
                    ]),
                ),
                Tab(
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.android, size: 16),
                      const SizedBox(width: 6),
                      Text(s.androidTab),
                    ]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── iOS Guide ─────────────────────────────────────────────────
class _IosGuide extends StatelessWidget {
  final AppStrings s;
  const _IosGuide({required this.s});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
      children: [
        _StepCard(
          step: 1,
          color: const Color(0xFF3B82F6),
          title: s.iosStep1Title,
          desc: s.iosStep1Desc,
          illustration: const _IosStep1(),
        ),
        _StepCard(
          step: 2,
          color: const Color(0xFF10B981),
          title: s.iosStep2Title,
          desc: s.iosStep2Desc,
          illustration: const _IosStep2(),
        ),
        _StepCard(
          step: 3,
          color: const Color(0xFFF59E0B),
          title: s.iosStep3Title,
          desc: s.iosStep3Desc,
          illustration: const _IosStep3(),
        ),
        _StepCard(
          step: 4,
          color: const Color(0xFF8B5CF6),
          title: s.iosStep4Title,
          desc: s.iosStep4Desc,
          illustration: const _IosStep4(),
        ),
        const SizedBox(height: 4),
        _DoneBanner(text: s.installDone),
      ],
    );
  }
}

// ── Android Guide ─────────────────────────────────────────────
class _AndroidGuide extends StatelessWidget {
  final AppStrings s;
  const _AndroidGuide({required this.s});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
      children: [
        _StepCard(
          step: 1,
          color: const Color(0xFF3B82F6),
          title: s.andStep1Title,
          desc: s.andStep1Desc,
          illustration: const _AndStep1(),
        ),
        _StepCard(
          step: 2,
          color: const Color(0xFF10B981),
          title: s.andStep2Title,
          desc: s.andStep2Desc,
          illustration: const _AndStep2(),
        ),
        _StepCard(
          step: 3,
          color: const Color(0xFFF59E0B),
          title: s.andStep3Title,
          desc: s.andStep3Desc,
          illustration: const _AndStep3(),
        ),
        _StepCard(
          step: 4,
          color: const Color(0xFF8B5CF6),
          title: s.andStep4Title,
          desc: s.andStep4Desc,
          illustration: const _AndStep4(),
        ),
        const SizedBox(height: 4),
        _DoneBanner(text: s.installDone),
      ],
    );
  }
}

// ── Step card ─────────────────────────────────────────────────
class _StepCard extends StatelessWidget {
  final int step;
  final Color color;
  final String title;
  final String desc;
  final Widget illustration;

  const _StepCard({
    required this.step,
    required this.color,
    required this.title,
    required this.desc,
    required this.illustration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  child: Center(
                    child: Text('$step',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: kText1)),
                      Text(desc,
                          style: const TextStyle(
                              fontSize: 12, color: kText2, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            illustration,
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  PHONE FRAME
// ════════════════════════════════════════════════════════════

class _Phone extends StatelessWidget {
  final Widget screen;
  final bool isIos;

  const _Phone({required this.screen, this.isIos = true});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 180,
        height: 320,
        decoration: BoxDecoration(
          color: isIos ? const Color(0xFF1A1A1A) : const Color(0xFF202124),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.06),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(23),
            child: Column(
              children: [
                // Status bar
                _PhoneStatusBar(isIos: isIos),
                // Screen content
                Expanded(child: screen),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneStatusBar extends StatelessWidget {
  final bool isIos;
  const _PhoneStatusBar({required this.isIos});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isIos ? 28 : 22,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          if (isIos) ...[
            const Text('9:41',
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
            // Dynamic island
            const Spacer(),
            Container(
              width: 60, height: 12,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const Spacer(),
            Row(children: const [
              Icon(Icons.signal_cellular_alt, size: 10, color: Colors.black),
              SizedBox(width: 2),
              Icon(Icons.wifi, size: 10, color: Colors.black),
              SizedBox(width: 2),
              Icon(Icons.battery_full, size: 12, color: Colors.black),
            ]),
          ] else ...[
            const Text('9:41',
                style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: Colors.black)),
            const Spacer(),
            Row(children: const [
              Icon(Icons.signal_cellular_alt, size: 9, color: Colors.black),
              SizedBox(width: 2),
              Icon(Icons.wifi, size: 9, color: Colors.black),
              SizedBox(width: 2),
              Icon(Icons.battery_full, size: 10, color: Colors.black),
            ]),
          ],
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  iOS ILLUSTRATIONS
// ════════════════════════════════════════════════════════════

class _IosStep1 extends StatelessWidget {
  const _IosStep1();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: true,
      screen: Column(
        children: [
          // Safari address bar
          Container(
            color: const Color(0xFFF2F2F7),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            child: Container(
              height: 26,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 2)],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  const Icon(Icons.lock, size: 9, color: Color(0xFF34C759)),
                  const SizedBox(width: 4),
                  const Expanded(
                    child: Text('calendar-app.web.app',
                        style: TextStyle(fontSize: 9, color: Colors.black87)),
                  ),
                  const Icon(Icons.refresh, size: 11, color: Colors.grey),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ),
          // Page
          Expanded(
            child: Container(
              color: const Color(0xFFF7F8FC),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.calendar_month,
                        color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 8),
                  const Text('კალენდარი',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          color: kText1)),
                ],
              ),
            ),
          ),
          // Safari bottom bar
          Container(
            height: 36,
            color: const Color(0xFFF2F2F7),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.arrow_back_ios, size: 14, color: Colors.grey.shade400),
                Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade300),
                const Icon(Icons.ios_share, size: 16, color: Color(0xFF007AFF)),
                Icon(Icons.bookmark_border, size: 16, color: Colors.grey.shade500),
                Icon(Icons.copy, size: 14, color: Colors.grey.shade500),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IosStep2 extends StatelessWidget {
  const _IosStep2();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: true,
      screen: Stack(
        children: [
          // Background (page)
          Column(
            children: [
              Container(height: 36, color: const Color(0xFFF2F2F7)),
              Expanded(
                child: Container(
                  color: const Color(0xFFF7F8FC),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.calendar_month,
                            color: Colors.white, size: 26),
                      ),
                    ],
                  ),
                ),
              ),
              // Safari bottom bar — share highlighted
              Container(
                height: 36, color: const Color(0xFFF2F2F7),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.arrow_back_ios, size: 14, color: Colors.grey.shade400),
                    Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade300),
                    // Highlighted share
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF007AFF).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(Icons.ios_share, size: 18,
                          color: Color(0xFF007AFF)),
                    ),
                    Icon(Icons.bookmark_border, size: 16, color: Colors.grey.shade500),
                    Icon(Icons.copy, size: 14, color: Colors.grey.shade500),
                  ],
                ),
              ),
            ],
          ),
          // Tap indicator arrow
          Positioned(
            bottom: 36,
            left: 0, right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF007AFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('დააჭირე',
                    style: TextStyle(color: Colors.white, fontSize: 8,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IosStep3 extends StatelessWidget {
  const _IosStep3();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: true,
      screen: Stack(
        children: [
          Column(
            children: [
              Container(height: 36, color: const Color(0xFFF2F2F7)),
              Expanded(child: Container(color: const Color(0xFFF7F8FC))),
            ],
          ),
          // Share sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 195,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F7),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 6),
                  Container(width: 32, height: 3,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(2))),
                  const SizedBox(height: 8),
                  // App icons row
                  SizedBox(
                    height: 52,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      children: [
                        _ShareAppIcon(color: const Color(0xFF34C759), icon: Icons.message, label: 'Messages'),
                        _ShareAppIcon(color: const Color(0xFF007AFF), icon: Icons.mail, label: 'Mail'),
                        _ShareAppIcon(color: const Color(0xFFFF9500), icon: Icons.copy, label: 'Copy'),
                        _ShareAppIcon(color: const Color(0xFF5856D6), icon: Icons.more_horiz, label: 'More'),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Color(0xFFD1D1D6)),
                  // Add to Home Screen - highlighted
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF007AFF).withValues(alpha: 0.4)),
                      color: const Color(0xFF007AFF).withValues(alpha: 0.06),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 26, height: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFF007AFF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.add, size: 16, color: Colors.white),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text('Add to Home Screen',
                                style: TextStyle(fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF007AFF))),
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              size: 10, color: Color(0xFF007AFF)),
                        ],
                      ),
                    ),
                  ),
                  // Another option (dimmed)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Icon(Icons.share_outlined, size: 14, color: Colors.grey.shade500),
                        const SizedBox(width: 8),
                        Text('Share…', style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShareAppIcon extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  const _ShareAppIcon({required this.color, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 16, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 7, color: kText2)),
        ],
      ),
    );
  }
}

class _IosStep4 extends StatelessWidget {
  const _IosStep4();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: true,
      screen: Container(
        color: const Color(0xFFF2F2F7),
        child: Column(
          children: [
            // Navigation
            Container(
              height: 36,
              color: const Color(0xFFF2F2F7),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Text('Cancel',
                      style: TextStyle(fontSize: 10,
                          color: Color(0xFF007AFF))),
                  const Spacer(),
                  const Text('Add to Home Screen',
                      style: TextStyle(fontSize: 10,
                          fontWeight: FontWeight.w700, color: Colors.black)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF007AFF),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('Add',
                        style: TextStyle(fontSize: 10, color: Colors.white,
                            fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFD1D1D6)),
            const SizedBox(height: 20),
            // App icon preview
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.calendar_month, color: Colors.white, size: 30),
            ),
            const SizedBox(height: 8),
            const Text('კალენდარი',
                style: TextStyle(fontWeight: FontWeight.w600,
                    fontSize: 11, color: Colors.black)),
            const SizedBox(height: 4),
            Text('calendar-app.web.app',
                style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
            const SizedBox(height: 14),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text('კალენდარი',
                        style: const TextStyle(fontSize: 10, color: Colors.black)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  ANDROID ILLUSTRATIONS
// ════════════════════════════════════════════════════════════

class _AndStep1 extends StatelessWidget {
  const _AndStep1();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: false,
      screen: Column(
        children: [
          // Chrome toolbar
          Container(
            height: 40, color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                const Icon(Icons.arrow_back, size: 15, color: Colors.black54),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward, size: 15, color: Colors.black26),
                const SizedBox(width: 4),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F3F4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        const Icon(Icons.lock, size: 9, color: Color(0xFF188038)),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text('calendar-app.web.app',
                              style: TextStyle(fontSize: 9, color: Colors.black87)),
                        ),
                        const Icon(Icons.refresh, size: 11, color: Colors.black45),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.more_vert, size: 16, color: Colors.black54),
              ],
            ),
          ),
          // Page
          Expanded(
            child: Container(
              color: const Color(0xFFF7F8FC),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.calendar_month,
                        color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 8),
                  const Text('კალენდარი',
                      style: TextStyle(fontWeight: FontWeight.w700,
                          fontSize: 11, color: kText1)),
                ],
              ),
            ),
          ),
          // Android nav bar
          Container(
            height: 24, color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_back, size: 12, color: Colors.grey.shade600),
                const SizedBox(width: 24),
                Container(width: 12, height: 12,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade600),
                        borderRadius: BorderRadius.circular(2))),
                const SizedBox(width: 24),
                Container(width: 12, height: 2,
                    color: Colors.grey.shade600),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AndStep2 extends StatelessWidget {
  const _AndStep2();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: false,
      screen: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 40, color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back, size: 15, color: Colors.black54),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F3F4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: const Text('calendar-app.web.app',
                            style: TextStyle(fontSize: 9, color: Colors.black87)),
                      ),
                    ),
                    const SizedBox(width: 4),
                    // Highlighted three dots
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A73E8).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(Icons.more_vert, size: 17,
                          color: Color(0xFF1A73E8)),
                    ),
                  ],
                ),
              ),
              Expanded(child: Container(color: const Color(0xFFF7F8FC),
                child: Column(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 50, height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.calendar_month, color: Colors.white, size: 26),
                    ),
                  ],
                ),
              )),
            ],
          ),
          Positioned(
            top: 36, right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF1A73E8),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('დააჭირე',
                  style: TextStyle(color: Colors.white, fontSize: 8,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AndStep3 extends StatelessWidget {
  const _AndStep3();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: false,
      screen: Stack(
        children: [
          Column(
            children: [
              Container(height: 40, color: Colors.white),
              Expanded(child: Container(color: const Color(0xFFF7F8FC))),
            ],
          ),
          // Dropdown menu
          Positioned(
            top: 40, right: 4,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 155,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _AndMenuItem(icon: Icons.tab_outlined, label: 'New tab'),
                    _AndMenuItem(icon: Icons.bookmark_border, label: 'Bookmarks'),
                    _AndMenuItem(icon: Icons.history, label: 'History'),
                    // Highlighted
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A73E8).withValues(alpha: 0.08),
                        border: Border(
                          left: BorderSide(
                              color: const Color(0xFF1A73E8), width: 3),
                        ),
                      ),
                      child: _AndMenuItem(
                        icon: Icons.add_to_home_screen,
                        label: 'Add to Home screen',
                        highlight: true,
                      ),
                    ),
                    _AndMenuItem(icon: Icons.share_outlined, label: 'Share…'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AndMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool highlight;
  const _AndMenuItem({required this.icon, required this.label, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 14, color: highlight ? const Color(0xFF1A73E8) : Colors.black54),
          const SizedBox(width: 8),
          Flexible(
            child: Text(label,
                style: TextStyle(
                    fontSize: 10,
                    color: highlight ? const Color(0xFF1A73E8) : Colors.black87,
                    fontWeight: highlight ? FontWeight.w700 : FontWeight.w400)),
          ),
        ],
      ),
    );
  }
}

class _AndStep4 extends StatelessWidget {
  const _AndStep4();

  @override
  Widget build(BuildContext context) {
    return _Phone(
      isIos: false,
      screen: Stack(
        children: [
          Column(
            children: [
              Container(height: 40, color: Colors.white),
              Expanded(child: Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: const SizedBox.expand(),
              )),
            ],
          ),
          // Install dialog
          Center(
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(top: 60),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 20,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.calendar_month,
                            color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('კალენდარი',
                                style: TextStyle(fontWeight: FontWeight.w700,
                                    fontSize: 11, color: Colors.black)),
                            Text('web.app',
                                style: TextStyle(fontSize: 8, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('Add to Home Screen?',
                      style: TextStyle(fontSize: 10, color: Colors.black87,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(
                            child: Text('Cancel',
                                style: TextStyle(fontSize: 9,
                                    color: Colors.black54)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A73E8),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(
                            child: Text('Install',
                                style: TextStyle(fontSize: 9,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Done banner ───────────────────────────────────────────────
class _DoneBanner extends StatelessWidget {
  final String text;
  const _DoneBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
