import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/reading/progress_result.dart';
import '../../common/sheets/sheet_actions.dart';
import '../stepped_slider.dart';
import 'page_count_dialog.dart';
import 'page_count_row.dart';
import 'progress_unit_selector.dart';
import 'progress_value_label.dart';
import 'time_spent_picker.dart';

/// Asks how far the reader is. Gives null when cancelled. A [mandatory] sheet
/// cannot be closed without saving.
Future<ProgressResult?> showProgressSheet(
  BuildContext context, {
  required MediaItem item,
  required bool starting,
  int? suggestedPageCount,
  int? fixedMinutes,
  bool mandatory = false,
}) {
  return showModalBottomSheet<ProgressResult>(
    context: context,
    isScrollControlled: true,
    isDismissible: !mandatory,
    enableDrag: !mandatory,
    showDragHandle: !mandatory,
    builder: (_) => PopScope(
      canPop: !mandatory,
      child: _ProgressSheet(
        item: item,
        starting: starting,
        suggestedPageCount: suggestedPageCount,
        fixedMinutes: fixedMinutes,
        mandatory: mandatory,
      ),
    ),
  );
}

class _ProgressSheet extends StatefulWidget {
  const _ProgressSheet({
    required this.item,
    required this.starting,
    this.suggestedPageCount,
    this.fixedMinutes,
    this.mandatory = false,
  });

  final MediaItem item;
  final bool starting;
  final int? suggestedPageCount;
  final int? fixedMinutes;
  final bool mandatory;

  @override
  State<_ProgressSheet> createState() => _ProgressSheetState();
}

class _ProgressSheetState extends State<_ProgressSheet> {
  late int? _pageCount;
  late ProgressUnit _unit;
  late int _value;
  int? _minutes;

  int get _max => _unit == ProgressUnit.pages ? _pageCount! : 100;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    final count = item.hasPages ? item.pageCount : widget.suggestedPageCount;
    _pageCount = (count ?? 0) > 0 ? count : null;
    _unit = _pageCount == null
        ? ProgressUnit.percent
        : (item.progressUnit ?? ProgressUnit.pages);
    final base = (widget.starting && item.status == Status.done)
        ? 0
        : item.currentPage;
    _value = convertValue(
      base,
      item.unit,
      _unit,
      _pageCount,
    ).clamp(0, _max).toInt();
  }

  void _bump(int delta) =>
      setState(() => _value = (_value + delta).clamp(0, _max).toInt());

  void _setUnit(ProgressUnit next) {
    if (next == _unit) return;
    setState(() {
      _value = convertValue(_value, _unit, next, _pageCount);
      _unit = next;
    });
  }

  Future<void> _editCount() async {
    final n = await showDialog<int>(
      context: context,
      builder: (_) => PageCountDialog(initial: _pageCount),
    );
    if (n == null) return;
    setState(() {
      _pageCount = n;
      if (_unit == ProgressUnit.pages) _value = _value.clamp(0, n).toInt();
    });
  }

  void _save() {
    Navigator.of(context).pop(
      ProgressResult(
        unit: _unit,
        pageCount: _pageCount,
        value: _value,
        minutes: widget.fixedMinutes ?? _minutes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final fixed = widget.fixedMinutes;
    final mandatory = widget.mandatory;

    final title = mandatory
        ? 'Reading session ended'
        : (widget.starting ? 'Start reading' : 'Update progress');
    final subtitle = mandatory
        ? 'Update your progress to continue.'
        : (widget.starting ? 'Where are you in the book?' : null);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, mandatory ? 24 : 0, 20, 20),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: text.titleLarge),
            if (subtitle != null) Text(subtitle, style: text.bodyMedium),
            const SizedBox(height: 16),
            ProgressUnitSelector(
              unit: _unit,
              pagesEnabled: _pageCount != null,
              onChanged: _setUnit,
            ),
            const SizedBox(height: 8),
            PageCountRow(pageCount: _pageCount, onEdit: _editCount),
            const SizedBox(height: 16),
            Text(
              progressValueLabel(_unit, _value, _pageCount),
              style: text.titleMedium,
            ),
            SteppedSlider(
              value: _value,
              max: _max,
              onChanged: (v) => setState(() => _value = v),
              onStep: _bump,
            ),
            if (fixed != null) ...[
              const SizedBox(height: 16),
              Text('Time spent: $fixed min', style: text.titleSmall),
            ] else if (!widget.starting && !mandatory) ...[
              const SizedBox(height: 16),
              TimeSpentPicker(
                minutes: _minutes,
                onChanged: (m) => setState(() => _minutes = m),
              ),
            ],
            const SizedBox(height: 24),
            if (mandatory)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save progress'),
                ),
              )
            else
              SheetActions(
                confirmLabel: widget.starting ? 'Start reading' : 'Save',
                onConfirm: _save,
              ),
          ],
        ),
      ),
    );
  }
}
