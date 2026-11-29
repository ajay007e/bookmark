import 'package:flutter/material.dart';

import '../../common/dialogs/confirm_dialog.dart';

/// Asked when the reading progress reaches the end of a book.
Future<bool> confirmFinished(BuildContext context, String title) =>
    confirmDialog(
      context,
      title: 'Finished?',
      message: 'You reached the end of "$title". Mark it as read now?',
      yes: 'Mark as read',
    );
