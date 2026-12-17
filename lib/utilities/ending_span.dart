import 'package:material_ui/material_ui.dart';

/// How many letters [a] and [b] share from the start, ignoring case.
int sharedLength(String a, String b) {
  final lowerA = a.toLowerCase();
  final lowerB = b.toLowerCase();
  var shared = 0;
  while (shared < lowerA.length &&
      shared < lowerB.length &&
      lowerA[shared] == lowerB[shared]) {
    shared++;
  }
  return shared;
}

/// The beginning that all [forms] share, e.g. "da" for dam, daš and da.
String sharedStem(Iterable<String> forms) {
  if (forms.isEmpty) return '';
  return forms.reduce((a, b) => a.substring(0, sharedLength(a, b)));
}

/// [form], with the letters after its shared beginning with [stem] in
/// [endingColor]. [stem] is the dictionary word or the part all forms share.
TextSpan endingSpan({
  required String stem,
  required String form,
  required Color endingColor,
  TextStyle? style,
}) {
  final shared = sharedLength(stem, form);
  return TextSpan(
    style: style,
    children: [
      TextSpan(text: form.substring(0, shared)),
      TextSpan(
        text: form.substring(shared),
        style: TextStyle(color: endingColor),
      ),
    ],
  );
}
