import 'package:cupertino_ui/cupertino_ui.dart';

DateTime _dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

Future<DateTime?> showBeseechDatePicker(
  BuildContext context, {
  required DateTime initialDate,
  required DateTime minimumDate,
  required DateTime maximumDate,
}) async {
  var selected = _dateOnly(initialDate);

  return showCupertinoModalPopup<DateTime>(
    context: context,
    builder: (ctx) {
      final background = CupertinoColors.systemBackground.resolveFrom(ctx);
      return Container(
        height: 320,
        decoration: BoxDecoration(color: background),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Cancel'),
                  ),
                  CupertinoButton(
                    onPressed: () => Navigator.of(ctx).pop(selected),
                    child: const Text('Done'),
                  ),
                ],
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: selected,
                  minimumDate: _dateOnly(minimumDate),
                  maximumDate: _dateOnly(maximumDate),
                  onDateTimeChanged: (value) => selected = _dateOnly(value),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}