import 'package:flutter/material.dart';

import '../../../../models/reading/drop_reasons.dart';
import '../../../../models/reading/drop_result.dart';
import '../../common/sheets/sheet_actions.dart';
import 'drop_reason_picker.dart';
import 'stopped_page_picker.dart';

/// Returns null if the sheet is dismissed or cancelled.
Future<DropResult?> showDropSheet(
  BuildContext context, {
  String? reason,
  int? page,
  int? pageCount,
}) {
  return showModalBottomSheet<DropResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) =>
        _DropSheet(reason: reason, page: page, pageCount: pageCount),
  );
}

class _DropSheet extends StatefulWidget {
  const _DropSheet({this.reason, this.page, this.pageCount});

  final String? reason;
  final int? page;
  final int? pageCount;

  @override
  State<_DropSheet> createState() => _DropSheetState();
}

class _DropSheetState extends State<_DropSheet> {
  final _custom = TextEditingController();
  String? _choice; // a fixed reason, "Other", or null for no reason
  int? _page;

  int get _max => (widget.pageCount != null && widget.pageCount! > 0)
      ? widget.pageCount!
      : 1000;

  @override
  void initState() {
    super.initState();
    _page = widget.page;
    final r = widget.reason;
    if (r != null && r.isNotEmpty) {
      if (dropReasons.contains(r)) {
        _choice = r;
      } else {
        _choice = otherReason;
        _custom.text = r;
      }
    }
  }

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  void _bump(int delta) =>
      setState(() => _page = ((_page ?? 0) + delta).clamp(0, _max).toInt());

  void _save() {
    String? reason;
    if (_choice == otherReason) {
      final t = _custom.text.trim();
      reason = t.isEmpty ? null : t;
    } else {
      reason = _choice;
    }
    Navigator.of(context).pop(
      DropResult(
        reason: reason,
        page: (_page == null || _page == 0) ? null : _page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom, // lift above the keyboard
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Did not complete', style: text.titleLarge),
            const SizedBox(height: 4),
            Text('Both parts are optional.', style: text.bodyMedium),
            const SizedBox(height: 20),
            DropReasonPicker(
              choice: _choice,
              customController: _custom,
              onChanged: (v) => setState(() => _choice = v),
            ),
            const SizedBox(height: 20),
            StoppedPagePicker(
              page: _page,
              max: _max,
              onChanged: (v) => setState(() => _page = v),
              onStep: _bump,
            ),
            const SizedBox(height: 24),
            SheetActions(confirmLabel: 'Save', onConfirm: _save),
          ],
        ),
      ),
    );
  }
}
