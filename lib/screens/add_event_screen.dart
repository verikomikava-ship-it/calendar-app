import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../l10n/app_strings.dart';
import '../models/event.dart';
import '../providers/event_provider.dart';
import '../providers/language_provider.dart';
import '../theme/app_theme.dart';

class AddEventScreen extends StatefulWidget {
  final DateTime? initialDate;
  const AddEventScreen({super.key, this.initialDate});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _nameCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  final _formKey  = GlobalKey<FormState>();

  late DateTime _date;
  EventType? _type;
  bool _triedSave = false;

  @override
  void initState() {
    super.initState();
    _date = widget.initialDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<LanguageProvider>().strings;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.newEventTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              onPressed: () => _save(s),
              style: FilledButton.styleFrom(
                backgroundColor: kPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(s.saveBtn,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _label(s.nameLabel),
            const SizedBox(height: 6),
            TextFormField(
              controller: _nameCtrl,
              decoration: _dec(s.namePlaceholder),
              style: const TextStyle(fontSize: 15),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? s.nameRequired : null,
              textCapitalization: TextCapitalization.sentences,
              autofocus: true,
            ),

            const SizedBox(height: 20),

            _label(s.dateLabel),
            const SizedBox(height: 6),
            _dateTile(s),

            const SizedBox(height: 20),

            _label(s.typeLabel),
            if (_triedSave && _type == null) ...[
              const SizedBox(height: 4),
              Text(s.typeRequired,
                  style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12)),
            ],
            const SizedBox(height: 8),
            _typeGrid(s),

            const SizedBox(height: 20),

            _label(s.noteLabel),
            const SizedBox(height: 6),
            TextFormField(
              controller: _noteCtrl,
              decoration: _dec(s.notePlaceholder),
              style: const TextStyle(fontSize: 15),
              maxLines: 3,
              minLines: 2,
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Text(text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: kText2,
        letterSpacing: 0.5,
      ));

  InputDecoration _dec(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: kText3, fontSize: 14),
    filled: true,
    fillColor: kSurface,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: kBorder),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: kBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: kPrimary, width: 1.8),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFEF4444)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.8),
    ),
  );

  Widget _dateTile(AppStrings s) => InkWell(
    onTap: () => _pickDate(s),
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: kSurface,
        border: Border.all(color: kBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
              color: kPrimary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.calendar_today_outlined,
                size: 17, color: kPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(s.formatDate(_date),
                style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w500, color: kText1)),
          ),
          const Icon(Icons.chevron_right, size: 18, color: kText3),
        ],
      ),
    ),
  );

  Widget _typeGrid(AppStrings s) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 3.0,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: EventType.values.map((type) {
        final sel = _type == type;
        return GestureDetector(
          onTap: () => setState(() => _type = type),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: sel ? type.color.withValues(alpha: 0.08) : kSurface,
              border: Border.all(
                color: sel ? type.color : kBorder,
                width: sel ? 1.8 : 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Row(
              children: [
                Text(type.emoji, style: const TextStyle(fontSize: 17)),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(s.eventTypeLabel(type),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: sel ? type.color : kText2,
                      ),
                      overflow: TextOverflow.ellipsis),
                ),
                if (sel) ...[
                  const Spacer(),
                  Icon(Icons.check_circle, size: 14, color: type.color),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _pickDate(AppStrings s) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      locale: const Locale('ka'),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: kPrimary),
          dialogTheme: DialogThemeData(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save(AppStrings s) {
    setState(() => _triedSave = true);
    if (!_formKey.currentState!.validate()) return;
    if (_type == null) return;

    context.read<EventProvider>().add(CalendarEvent(
      id:   const Uuid().v4(),
      name: _nameCtrl.text.trim(),
      date: _date,
      type: _type!,
      note: _noteCtrl.text.trim(),
    ));
    Navigator.pop(context);
  }
}
