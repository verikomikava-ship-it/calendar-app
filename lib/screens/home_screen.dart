import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../l10n/app_strings.dart';
import '../models/event.dart';
import '../providers/event_provider.dart';
import '../providers/language_provider.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'add_event_screen.dart';
import 'install_guide_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _focusedDay  = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final s = context.watch<LanguageProvider>().strings;

    return Scaffold(
      appBar: _tabIndex == 1
          ? AppBar(title: Text(s.upcomingLabel))
          : null,
      body: _tabIndex == 0 ? _calendarTab(s) : _upcomingTab(s),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add, size: 20),
        label: Text(s.newBtn, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month),
            label: s.calendarLabel,
          ),
          NavigationDestination(
            icon: const Icon(Icons.list_alt_outlined),
            selectedIcon: const Icon(Icons.list_alt),
            label: s.upcomingLabel,
          ),
        ],
      ),
    );
  }

  // ── Gradient header ───────────────────────────────────────────
  Widget _buildGradientHeader(AppStrings s) {
    final now = DateTime.now();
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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.calendarLabel,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      s.formatDate(now),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
              _LangButton(),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const InstallGuideScreen())),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.phone_android,
                      size: 18, color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => setState(() {
                  _focusedDay  = DateTime.now();
                  _selectedDay = DateTime.now();
                  _tabIndex = 0;
                }),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.18),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(s.todayBtn,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              ),
              const SizedBox(width: 8),
              _AuthWidget(),
            ],
          ),
        ),
      ),
    );
  }

  // ── Calendar tab ──────────────────────────────────────────────
  Widget _calendarTab(AppStrings s) {
    final provider = context.watch<EventProvider>();
    final dayEvents = provider.forDay(_selectedDay);

    return Column(
      children: [
        _buildGradientHeader(s),
        _InstallBanner(),
        _buildCalendarNavHeader(s),
        _buildCalendarBody(provider, s),
        Container(height: 1, color: kBorder),
        _dayHeader(dayEvents.length, s),
        Expanded(
          child: dayEvents.isEmpty
              ? _emptyState(
                  icon: Icons.event_note_outlined,
                  message: s.noEventsDay,
                  sub: s.tapToAdd,
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  itemCount: dayEvents.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => _EventCard(
                    event: dayEvents[i],
                    strings: s,
                    onDelete: () => provider.delete(dayEvents[i].id),
                  ),
                ),
        ),
      ],
    );
  }

  // ── Custom nav header (<<  <  [month year ▾]  >  >>) ─────────
  Widget _buildCalendarNavHeader(AppStrings s) {
    return Container(
      color: kSurface,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 2),
      child: Row(
        children: [
          _navBtn(Icons.keyboard_double_arrow_left, () => setState(() {
            _focusedDay = DateTime(_focusedDay.year - 1, _focusedDay.month, 1);
          })),
          const SizedBox(width: 6),
          _navBtn(Icons.chevron_left, () => setState(() {
            _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
          })),
          Expanded(
            child: GestureDetector(
              onTap: _showYearPicker,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${s.months[_focusedDay.month - 1]}  ${_focusedDay.year}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: kText1,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(Icons.arrow_drop_down, size: 20, color: kText2),
                  ],
                ),
              ),
            ),
          ),
          _navBtn(Icons.chevron_right, () => setState(() {
            _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
          })),
          const SizedBox(width: 6),
          _navBtn(Icons.keyboard_double_arrow_right, () => setState(() {
            _focusedDay = DateTime(_focusedDay.year + 1, _focusedDay.month, 1);
          })),
        ],
      ),
    );
  }

  Widget _navBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: kBorder),
          borderRadius: BorderRadius.circular(8),
          color: kSurface,
        ),
        child: Icon(icon, size: 17, color: kText2),
      ),
    );
  }

  Widget _buildCalendarBody(EventProvider provider, AppStrings s) {
    return Container(
      color: kSurface,
      padding: const EdgeInsets.only(bottom: 8),
      child: TableCalendar<CalendarEvent>(
        firstDay: DateTime(2000),
        lastDay: DateTime(2100),
        focusedDay: _focusedDay,
        selectedDayPredicate: (d) => isSameDay(d, _selectedDay),
        eventLoader: provider.forDay,
        startingDayOfWeek: StartingDayOfWeek.monday,
        rowHeight: 48,
        headerVisible: false,
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600, color: kText2),
          weekendStyle: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFEF4444)),
          dowTextFormatter: (date, _) => s.weekdays[date.weekday % 7],
        ),
        calendarStyle: CalendarStyle(
          outsideDaysVisible: true,
          outsideTextStyle: const TextStyle(color: kText3, fontSize: 13),
          defaultTextStyle: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w500, color: kText1),
          weekendTextStyle: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFFEF4444)),
          todayDecoration: BoxDecoration(
            border: Border.all(color: kPrimary, width: 1.5),
            shape: BoxShape.circle,
          ),
          todayTextStyle: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700, color: kPrimary),
          selectedDecoration: const BoxDecoration(
              color: kPrimary, shape: BoxShape.circle),
          selectedTextStyle: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white),
          markerDecoration: const BoxDecoration(color: Colors.transparent),
          cellPadding: const EdgeInsets.all(4),
        ),
        calendarBuilders: CalendarBuilders(
          markerBuilder: (context, day, events) {
            if (events.isEmpty) return const SizedBox.shrink();
            return Positioned(
              bottom: 5,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: events.take(3).map((e) => Container(
                  width: 4, height: 4,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                      color: e.type.color, shape: BoxShape.circle),
                )).toList(),
              ),
            );
          },
        ),
        onDaySelected: (selected, focused) => setState(() {
          _selectedDay = selected;
          _focusedDay  = focused;
        }),
        onPageChanged: (focused) => setState(() => _focusedDay = focused),
      ),
    );
  }

  // ── Year picker ───────────────────────────────────────────────
  Future<void> _showYearPicker() async {
    const startYear = 2000;
    const endYear   = 2060;
    final selectedYear = _focusedDay.year;
    final rowIndex = ((selectedYear - startYear) ~/ 4 - 1).clamp(0, 100);
    final scrollCtrl = ScrollController(initialScrollOffset: rowIndex * 56.0);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.52,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              children: [
                Container(
                  width: 36, height: 4,
                  decoration: BoxDecoration(
                      color: kBorder, borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(height: 16),
                const Text('წელი / Year / Год',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: kText1)),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    controller: scrollCtrl,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 1.55,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: endYear - startYear + 1,
                    itemBuilder: (_, i) {
                      final year  = startYear + i;
                      final isSel = year == selectedYear;
                      final isNow = year == DateTime.now().year;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _focusedDay = DateTime(year, _focusedDay.month, 1);
                          });
                          Navigator.pop(ctx);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          decoration: BoxDecoration(
                            color: isSel
                                ? kPrimary
                                : isNow
                                    ? kPrimary.withValues(alpha: 0.08)
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSel ? kPrimary : isNow ? kPrimary : kBorder,
                              width: isSel || isNow ? 1.5 : 1,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '$year',
                            style: TextStyle(
                              color: isSel ? Colors.white : isNow ? kPrimary : kText1,
                              fontWeight: isSel || isNow ? FontWeight.w700 : FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    scrollCtrl.dispose();
  }

  // ── Day header ────────────────────────────────────────────────
  Widget _dayHeader(int count, AppStrings s) {
    final isToday = isSameDay(_selectedDay, DateTime.now());
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isToday ? s.todayHeader : s.formatDate(_selectedDay),
                style: const TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 15, color: kText1),
              ),
              if (isToday)
                Text(s.formatDate(_selectedDay),
                    style: const TextStyle(fontSize: 12, color: kText2)),
            ],
          ),
          const Spacer(),
          if (count > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: kPrimary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('$count',
                  style: const TextStyle(
                      color: kPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }

  // ── Upcoming tab ──────────────────────────────────────────────
  Widget _upcomingTab(AppStrings s) {
    final events = context.watch<EventProvider>().upcoming();
    if (events.isEmpty) {
      return _emptyState(
        icon: Icons.upcoming_outlined,
        message: s.noUpcoming,
        sub: s.addInCalendar,
      );
    }

    final grouped = <String, List<CalendarEvent>>{};
    for (final e in events) {
      final key = '${s.months[e.date.month - 1]} ${e.date.year}';
      (grouped[key] ??= []).add(e);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      children: grouped.entries.map((entry) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            child: Text(entry.key,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700,
                    color: kText2, letterSpacing: 0.5)),
          ),
          ...entry.value.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _EventCard(
              event: e,
              strings: s,
              showDate: true,
              onDelete: () => context.read<EventProvider>().delete(e.id),
            ),
          )),
        ],
      )).toList(),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String message,
    required String sub,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                color: kPrimary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 34, color: kPrimary.withValues(alpha: 0.5)),
            ),
            const SizedBox(height: 16),
            Text(message,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600, color: kText2)),
            const SizedBox(height: 4),
            Text(sub,
                style: const TextStyle(fontSize: 12, color: kText3),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  void _openAdd() => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => AddEventScreen(initialDate: _selectedDay)),
  );
}

// ── Install banner ────────────────────────────────────────────
class _InstallBanner extends StatefulWidget {
  const _InstallBanner();

  @override
  State<_InstallBanner> createState() => _InstallBannerState();
}

class _InstallBannerState extends State<_InstallBanner> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();
    final s = context.watch<LanguageProvider>().strings;

    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const InstallGuideScreen())),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: const BoxDecoration(
          color: Color(0xFFEEF2FF),
          border: Border(bottom: BorderSide(color: Color(0xFFE0E7FF), width: 1)),
        ),
        child: Row(
          children: [
            const Icon(Icons.phone_android, color: kPrimary, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'აპლიკაციის ინსტალაცია',
                    style: TextStyle(
                        color: kPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13),
                  ),
                  Text(
                    s.installSubtitle,
                    style: const TextStyle(color: kText2, fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: kPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('ნახე',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 11)),
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: () => setState(() => _dismissed = true),
              child: const Icon(Icons.close, size: 16, color: kText2),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Language button ───────────────────────────────────────────
class _LangButton extends StatelessWidget {
  const _LangButton();

  @override
  Widget build(BuildContext context) {
    final lp = context.watch<LanguageProvider>();
    return GestureDetector(
      onTap: () => lp.cycle(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        ),
        child: Text(
          lp.strings.langCode,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

// ── Auth widget ───────────────────────────────────────────────
class _AuthWidget extends StatefulWidget {
  const _AuthWidget();

  @override
  State<_AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<_AuthWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _glow;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _glow = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<LanguageProvider>().strings;

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (user == null) {
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
            child: AnimatedBuilder(
              animation: _glow,
              builder: (_, __) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.lerp(const Color(0xFFF59E0B), const Color(0xFFFBBF24), _glow.value)!,
                      Color.lerp(const Color(0xFFFBBF24), const Color(0xFFF59E0B), _glow.value)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF59E0B).withValues(
                          alpha: 0.4 + _glow.value * 0.4),
                      blurRadius: 8 + _glow.value * 8,
                      spreadRadius: _glow.value * 2,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.lock_open_rounded,
                        size: 15, color: Colors.white.withValues(alpha: 0.9)),
                    const SizedBox(width: 6),
                    Text(
                      s.authBtn,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return GestureDetector(
          onTap: () => _showUserMenu(context, user, s),
          child: Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 2),
            ),
            child: ClipOval(
              child: user.photoURL != null
                  ? Image.network(user.photoURL!, fit: BoxFit.cover)
                  : Container(
                      color: Colors.white.withValues(alpha: 0.3),
                      child: Center(
                        child: Text(
                          (user.displayName ?? user.email ?? '?')[0].toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  void _showUserMenu(BuildContext context, User user, AppStrings s) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36, height: 4,
              decoration: BoxDecoration(
                  color: kBorder, borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: user.photoURL != null
                      ? NetworkImage(user.photoURL!) : null,
                  backgroundColor: kPrimary.withValues(alpha: 0.1),
                  child: user.photoURL == null
                      ? Text(
                          (user.displayName ?? user.email ?? '?')[0].toUpperCase(),
                          style: const TextStyle(
                              color: kPrimary, fontWeight: FontWeight.w700),
                        )
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (user.displayName != null)
                        Text(user.displayName!,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: kText1)),
                      Text(user.email ?? '',
                          style: const TextStyle(fontSize: 12, color: kText2)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.logout, color: Color(0xFFEF4444)),
              title: Text(s.signOutBtn,
                  style: const TextStyle(
                      color: Color(0xFFEF4444), fontWeight: FontWeight.w500)),
              onTap: () async {
                Navigator.pop(context);
                await AuthService.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ── Event card ────────────────────────────────────────────────
class _EventCard extends StatelessWidget {
  final CalendarEvent event;
  final AppStrings strings;
  final bool showDate;
  final VoidCallback onDelete;

  const _EventCard({
    required this.event,
    required this.strings,
    required this.onDelete,
    this.showDate = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = event.type.color;
    return Container(
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 4, color: color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                child: Row(
                  children: [
                    Text(event.type.emoji,
                        style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(event.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: kText1,
                              )),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(strings.eventTypeLabel(event.type),
                                    style: TextStyle(
                                      color: color,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    )),
                              ),
                              if (showDate) ...[
                                const SizedBox(width: 6),
                                Text(strings.relativeDays(event.date),
                                    style: const TextStyle(
                                        fontSize: 11, color: kText2)),
                              ],
                            ],
                          ),
                          if (event.note.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(event.note,
                                style: const TextStyle(
                                    fontSize: 12, color: kText2),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: Color(0xFFD1D5DB), size: 18),
                      onPressed: () => _confirmDelete(context),
                      splashRadius: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext ctx) => showDialog(
    context: ctx,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(strings.deleteTitle, style: const TextStyle(fontSize: 16)),
      content: Text(strings.deleteMessage(event.name)),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(strings.cancelBtn,
                style: const TextStyle(color: kText2))),
        TextButton(
            onPressed: () { Navigator.pop(ctx); onDelete(); },
            child: Text(strings.deleteBtn,
                style: const TextStyle(
                    color: Color(0xFFEF4444),
                    fontWeight: FontWeight.w600))),
      ],
    ),
  );
}
