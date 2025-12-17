import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';

import 'filter_options_list.dart';

Future<List<T>?> showFilterOptionsModal<T>({
  required BuildContext context,
  required String title,
  required List<FilterOption<T>> options,
  required List<T> initialSelectedValues,
}) {
  return showPrimaryBottomSheet<List<T>>(
    context: context,
    title: title,
    builder: (context) => _FilterOptionsModalContent(
      options: options,
      initialSelectedValues: initialSelectedValues,
    ),
  );
}

class _FilterOptionsModalContent<T> extends StatefulWidget {
  final List<FilterOption<T>> options;
  final List<T> initialSelectedValues;

  const _FilterOptionsModalContent({
    required this.options,
    required this.initialSelectedValues,
  });

  @override
  State<_FilterOptionsModalContent<T>> createState() =>
      _FilterOptionsModalContentState<T>();
}

class _FilterOptionsModalContentState<T>
    extends State<_FilterOptionsModalContent<T>> {
  late List<T> selectedValues;

  @override
  void initState() {
    super.initState();
    selectedValues = List<T>.from(widget.initialSelectedValues);
  }

  void _handleUpdateSelectedValues(List<T> newValues) {
    setState(() {
      selectedValues = newValues;
    });
  }

  void _handleSave() {
    Navigator.pop(context, selectedValues);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        FilterOptionsList<T>(
          options: widget.options,
          selectedValues: selectedValues,
          onChanged: _handleUpdateSelectedValues,
        ),
        SizedBox(height: 20.h),
        PrimaryButton(text: 'Save', onPressed: _handleSave),
      ],
    );
  }
}
