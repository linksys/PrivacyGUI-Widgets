import 'package:flutter/material.dart';
import 'package:privacygui_widgets/widgets/gap/gap.dart';
import 'package:privacygui_widgets/widgets/semantics/identifier_semantics.dart';
import 'package:privacygui_widgets/widgets/text/app_text.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    this.text,
    this.isError = false,
    this.tristate = false,
    this.onChanged,
    this.semanticLabel,
    this.identifier,
  });

  final bool? value;
  final bool tristate;
  final bool isError;
  final String? text;
  final void Function(bool?)? onChanged;
  final String? semanticLabel;
  final String? identifier;

  @override
  Widget build(BuildContext context) {
    final text = this.text;
    // The checkbox and its text merge into the identifier's node.
    return IdentifierSemantics(
      identifier: identifier,
      child: _row(context, text),
    );
  }

  Widget _row(BuildContext context, String? text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          // Without a semanticLabel, the text beside the box is its name.
          semanticLabel:
              semanticLabel == null ? null : '$semanticLabel checkbox',
          fillColor:
              WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return Theme.of(context).colorScheme.primary;
            }
            return Colors.transparent;
          }),
          isError: isError,
          tristate: tristate,
          onChanged: onChanged,
        ),
        ..._buildText(text, onChanged != null),
      ],
    );
  }

  List<Widget> _buildText(String? text, bool enabled) {
    if (text != null) {
      final textWidget = AppText.bodyMedium(text);
      return [const AppGap.small3(), Flexible(child: textWidget)];
    } else {
      return [];
    }
  }
}
