/// Latin to Serbian Cyrillic, one letter at a time. The digraphs lj, nj and dž
/// are single letters in Cyrillic, so they are matched first.
///
/// Rare words where the two letters are separate sounds, such as
/// "konjugacija", come out with љ/њ; the exercise words don't include them.
String toCyrillic(String latin) {
  final buffer = StringBuffer();
  var index = 0;
  while (index < latin.length) {
    if (index + 1 < latin.length) {
      final pair = _digraphs[latin.substring(index, index + 2)];
      if (pair != null) {
        buffer.write(pair);
        index += 2;
        continue;
      }
    }
    final letter = latin[index];
    buffer.write(_letters[letter] ?? letter);
    index++;
  }
  return buffer.toString();
}

/// [values] plus their Cyrillic spellings, so either script is accepted.
///
/// A hint fills in the first answer, so pass [cyrillicFirst] when the
/// exercise is showing Cyrillic.
List<String> withCyrillic(List<String> values, {bool cyrillicFirst = false}) {
  final cyrillic = [
    for (final value in values)
      if (toCyrillic(value) != value) toCyrillic(value),
  ];
  return cyrillicFirst ? [...cyrillic, ...values] : [...values, ...cyrillic];
}

const _digraphs = {
  'lj': 'љ',
  'Lj': 'Љ',
  'LJ': 'Љ',
  'nj': 'њ',
  'Nj': 'Њ',
  'NJ': 'Њ',
  'dž': 'џ',
  'Dž': 'Џ',
  'DŽ': 'Џ',
};

const _letters = {
  'a': 'а',
  'b': 'б',
  'c': 'ц',
  'č': 'ч',
  'ć': 'ћ',
  'd': 'д',
  'đ': 'ђ',
  'e': 'е',
  'f': 'ф',
  'g': 'г',
  'h': 'х',
  'i': 'и',
  'j': 'ј',
  'k': 'к',
  'l': 'л',
  'm': 'м',
  'n': 'н',
  'o': 'о',
  'p': 'п',
  'r': 'р',
  's': 'с',
  'š': 'ш',
  't': 'т',
  'u': 'у',
  'v': 'в',
  'z': 'з',
  'ž': 'ж',
  'A': 'А',
  'B': 'Б',
  'C': 'Ц',
  'Č': 'Ч',
  'Ć': 'Ћ',
  'D': 'Д',
  'Đ': 'Ђ',
  'E': 'Е',
  'F': 'Ф',
  'G': 'Г',
  'H': 'Х',
  'I': 'И',
  'J': 'Ј',
  'K': 'К',
  'L': 'Л',
  'M': 'М',
  'N': 'Н',
  'O': 'О',
  'P': 'П',
  'R': 'Р',
  'S': 'С',
  'Š': 'Ш',
  'T': 'Т',
  'U': 'У',
  'V': 'В',
  'Z': 'З',
  'Ž': 'Ж',
};
