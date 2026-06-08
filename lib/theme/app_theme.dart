import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ── Palette ──────────────────────────────────────────────────
const kBg       = Color(0xFFF7F8FC);   // very light blue-gray
const kSurface  = Color(0xFFFFFFFF);
const kPrimary  = Color(0xFF6366F1);   // soft indigo
const kPrimary2 = Color(0xFF818CF8);   // lighter indigo
const kText1    = Color(0xFF1F2937);   // near-black
const kText2    = Color(0xFF6B7280);   // medium gray
const kText3    = Color(0xFFD1D5DB);   // light gray (disabled)
const kBorder   = Color(0xFFE5E7EB);

// ── Event type colors (muted, tasteful) ──────────────────────
const cBirthday = Color(0xFFEC4899); // rose
const cMeeting  = Color(0xFF3B82F6); // blue
const cEvent    = Color(0xFF10B981); // emerald
const cReunion  = Color(0xFF8B5CF6); // violet
const cCall     = Color(0xFFF59E0B); // amber
const cDeath    = Color(0xFF6B7280); // gray

// ── Theme ────────────────────────────────────────────────────
final appTheme = ThemeData(
  useMaterial3: true,
  textTheme: GoogleFonts.notoSansGeorgianTextTheme(),
  colorScheme: ColorScheme.fromSeed(
    seedColor: kPrimary,
    brightness: Brightness.light,
    surface: kSurface,
  ),
  scaffoldBackgroundColor: kBg,
  appBarTheme: const AppBarTheme(
    backgroundColor: kSurface,
    foregroundColor: kText1,
    elevation: 0,
    scrolledUnderElevation: 1,
    shadowColor: Color(0x14000000),
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: kText1,
      fontSize: 17,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
    ),
    iconTheme: IconThemeData(color: kText2),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: kPrimary,
    foregroundColor: Colors.white,
    elevation: 3,
    shape: StadiumBorder(),
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: kSurface,
    indicatorColor: const Color(0xFFEEF2FF),
    labelTextStyle: WidgetStateProperty.all(
      const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
    ),
  ),
  cardTheme: CardThemeData(
    color: kSurface,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: kBorder, width: 1),
    ),
    margin: EdgeInsets.zero,
  ),
  dividerTheme: const DividerThemeData(color: kBorder, thickness: 1, space: 1),
);

// ── Georgian strings ─────────────────────────────────────────
const geoMonths = [
  'იანვარი', 'თებერვალი', 'მარტი', 'აპრილი',
  'მაისი',   'ივნისი',    'ივლისი', 'აგვისტო',
  'სექტემბერი', 'ოქტომბერი', 'ნოემბერი', 'დეკემბერი',
];
const geoWeekdays = ['კვი', 'ორშ', 'სამ', 'ოთხ', 'ხუთ', 'პარ', 'შაბ'];

String formatGeoDate(DateTime d) =>
    '${d.day} ${geoMonths[d.month - 1]}, ${d.year}';

String relativeDays(DateTime target) {
  final today = DateTime.now();
  final t = DateTime(target.year, target.month, target.day);
  final n = DateTime(today.year, today.month, today.day);
  final diff = t.difference(n).inDays;
  if (diff == 0) return 'დღეს';
  if (diff == 1) return 'ხვალ';
  if (diff < 0)  return '${-diff} დღის წინ';
  return '$diff დღეში';
}
