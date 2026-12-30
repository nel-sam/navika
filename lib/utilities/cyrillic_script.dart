/// One Cyrillic letter and the Latin it stands for, or a character that both
/// scripts share, such as a space.
typedef ScriptLetter = ({String latin, String cyrillic});

/// [latin] split into the letters of Serbian Cyrillic. The digraphs lj, nj and
/// dž are single letters in Cyrillic, so they are matched first, except in the
/// rare words where they are two sounds, such as "injekcija".
List<ScriptLetter> cyrillicLetters(String latin) {
  final splits = _digraphSplits(latin);
  final letters = <ScriptLetter>[];
  var index = 0;
  while (index < latin.length) {
    if (index + 1 < latin.length && !splits.contains(index + 1)) {
      final pair = latin.substring(index, index + 2);
      final letter = _digraphs[pair];
      if (letter != null) {
        letters.add((latin: pair, cyrillic: letter));
        index += 2;
        continue;
      }
    }
    final letter = latin[index];
    letters.add((latin: letter, cyrillic: _letters[letter] ?? letter));
    index++;
  }
  return letters;
}

/// Latin to Serbian Cyrillic; see [cyrillicLetters].
String toCyrillic(String latin) =>
    cyrillicLetters(latin).map((letter) => letter.cyrillic).join();

/// The beginnings of words whose lj, nj or dž is two letters, with a | between
/// the two.
const _separateLetters = [
  'in|jekc',
  'kon|jug',
  'kon|junk',
  'nad|živ',
  'nad|žnj',
  'nad|žup',
  'od|živ',
  'od|žal',
  'pod|žanr',
  'pod|žup',
  'pred|živ',
  'tan|jug',
  'van|jezi',
  'izvan|jezi',
];

final _word = RegExp(r'\p{L}+', unicode: true);

/// Indexes in [latin] of letters that don't join the one before them.
Set<int> _digraphSplits(String latin) {
  final splits = <int>{};
  for (final match in _word.allMatches(latin)) {
    final word = match[0]!.toLowerCase();
    for (final pattern in _separateLetters) {
      if (word.startsWith(pattern.replaceFirst('|', ''))) {
        splits.add(match.start + pattern.indexOf('|'));
      }
    }
  }
  return splits;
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
