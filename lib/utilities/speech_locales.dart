import 'dart:ui';

import 'package:flutter/semantics.dart';

/// Tells screen readers to read text as Croatian instead of the UI language.
const latinSpeech = Locale('hr');

/// The same for Serbian Cyrillic.
const cyrillicSpeech =
    Locale.fromSubtags(languageCode: 'sr', scriptCode: 'Cyrl');

/// [text] as a semantics label spoken in [locale].
AttributedString spokenLabel(String text, Locale? locale) => AttributedString(
      text,
      attributes: [
        if (locale != null && text.isNotEmpty)
          LocaleStringAttribute(
            range: TextRange(start: 0, end: text.length),
            locale: locale,
          ),
      ],
    );
