import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wazeh_app/core/theme/app_text_theme.dart';
import 'package:wazeh_app/presentation/widgets/shared_widgets/master_form_sheet_actions.dart';

void main() {
  testWidgets('form actions stay centered in one row with a fixed gap', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTextTheme.light,
        home: const Scaffold(
          body: MasterFormSheetActions(saveLabel: 'ADD', onSave: _noop),
        ),
      ),
    );

    final cancel = tester.getRect(
      find.widgetWithText(ElevatedButton, 'CANCEL'),
    );
    final add = tester.getRect(find.widgetWithText(ElevatedButton, 'ADD'));

    expect(cancel.top, add.top);
    expect(cancel.width, 96);
    expect(add.width, 96);
    expect(add.left - cancel.right, 12);
    expect(tester.takeException(), isNull);
  });
}

void _noop() {}
