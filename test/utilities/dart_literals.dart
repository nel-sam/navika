import 'package:navika/models/enums.dart';

/// A string literal of a Dart file: its text, with each interpolation
/// replaced by a space, and the dialects it can be shown in.
typedef DartLiteral = ({String text, int line, Set<DialectType> dialects});

/// The string literals of [source], each with the dialects whose branch it
/// sits in: the branch of a ternary, `if` or switch arm that tests the
/// dialect (`isSerbian ? … : …`, `dialect == DialectType.Croatia`,
/// `DialectType.Serbia => …`), an argument named for a dialect
/// (`croatian: …`), or code after `if (<dialect test>) return …;`. A literal
/// outside any such branch gets every dialect in [fileDialects].
///
/// This reads formatted Dart without parsing it: a ternary's `?` and `:` are
/// told from `String?` and `name:` by the space before them.
List<DartLiteral> dartLiterals(
  String source, {
  Set<DialectType> fileDialects = const {...DialectType.values},
}) {
  final scanner = _Scanner(source)..scanCode(0, stopAtBrace: false);
  final code = scanner.code.join();
  return [
    for (final (:text, :offset) in scanner.literals)
      (
        text: text,
        line: '\n'.allMatches(source.substring(0, offset)).length + 1,
        dialects: fileDialects.intersection(_dialectsAt(code, offset)),
      ),
  ];
}

const _allDialects = {...DialectType.values};

/// Finds the literals, and blanks out comments and the text of literals in
/// [code], so that what remains is the code's own brackets and operators.
class _Scanner {
  _Scanner(this.source) : code = source.split('');

  final String source;
  final List<String> code;
  final List<({String text, int offset})> literals = [];

  void _blank(int from, int to) {
    for (var index = from; index < to; index++) {
      if (code[index] != '\n') code[index] = ' ';
    }
  }

  /// Scans code from [start]; with [stopAtBrace], up to the `}` that closes
  /// an interpolation, whose index it returns.
  int scanCode(int start, {required bool stopAtBrace}) {
    var index = start;
    var depth = 0;
    while (index < source.length) {
      final char = source[index];
      if (source.startsWith('//', index)) {
        final end = source.indexOf('\n', index);
        final stop = end == -1 ? source.length : end;
        _blank(index, stop);
        index = stop;
      } else if (source.startsWith('/*', index)) {
        final end = source.indexOf('*/', index + 2);
        final stop = end == -1 ? source.length : end + 2;
        _blank(index, stop);
        index = stop;
      } else if (char == "'" || char == '"') {
        final raw = index > 0 &&
            source[index - 1] == 'r' &&
            (index < 2 || !_isIdentifierChar(source[index - 2]));
        index = _scanString(index, raw: raw);
      } else {
        if (char == '{') depth++;
        if (char == '}') {
          if (stopAtBrace && depth == 0) return index;
          depth--;
        }
        index++;
      }
    }
    return index;
  }

  /// Scans the literal starting at [start], and returns the index after it.
  int _scanString(int start, {required bool raw}) {
    final quote = source[start];
    final delimiter = source.startsWith(quote * 3, start) ? quote * 3 : quote;
    final text = StringBuffer();
    var index = start + delimiter.length;
    while (index < source.length && !source.startsWith(delimiter, index)) {
      final char = source[index];
      if (!raw && char == r'\' && index + 1 < source.length) {
        final escaped = source[index + 1];
        text.write(escaped == 'n' || escaped == 't' ? ' ' : escaped);
        _blank(index, index + 2);
        index += 2;
      } else if (!raw && char == r'$' && source.startsWith(r'${', index)) {
        // The interpolation stays code, so its own literals get their
        // branches.
        text.write(' ');
        index = scanCode(index + 2, stopAtBrace: true) + 1;
      } else if (!raw &&
          char == r'$' &&
          index + 1 < source.length &&
          _isIdentifierChar(source[index + 1])) {
        text.write(' ');
        var end = index + 1;
        while (end < source.length && _isIdentifierChar(source[end])) {
          end++;
        }
        _blank(index, end);
        index = end;
      } else {
        text.write(char);
        _blank(index, index + 1);
        index++;
      }
    }
    literals.add((text: text.toString(), offset: start));
    return index + delimiter.length;
  }
}

bool _isIdentifierChar(String char) => RegExp(r'[A-Za-z0-9_$]').hasMatch(char);

bool _isSpace(String char) => char.trim().isEmpty;

const _closers = {')': '(', ']': '[', '}': '{'};

/// The index of the bracket that opens the one closing at [close].
int _openOf(String code, int close) {
  var depth = 0;
  for (var index = close; index >= 0; index--) {
    final char = code[index];
    if (_closers.containsKey(char)) depth++;
    if (_closers.containsValue(char)) {
      depth--;
      if (depth == 0) return index;
    }
  }
  return 0;
}

/// The index of the bracket that encloses [from], or -1 at the top level.
int _enclosingOpen(String code, int from) {
  var index = from;
  while (index >= 0) {
    final char = code[index];
    if (_closers.containsKey(char)) {
      index = _openOf(code, index) - 1;
    } else if (_closers.containsValue(char)) {
      return index;
    } else {
      index--;
    }
  }
  return -1;
}

/// The identifier that ends at [end], exclusive.
String _wordBefore(String code, int end) {
  var index = end;
  while (index > 0 && _isSpace(code[index - 1])) {
    index--;
  }
  final stop = index;
  while (index > 0 && _isIdentifierChar(code[index - 1])) {
    index--;
  }
  return code.substring(index, stop);
}

/// The dialects in which [offset] of [code] is shown.
Set<DialectType> _dialectsAt(String code, int offset) {
  var dialects = {..._allDialects};
  var pendingColons = 0;
  var index = offset - 1;
  while (index >= 0) {
    final char = code[index];
    if (_closers.containsKey(char)) {
      final open = _openOf(code, index);
      // `if (…) 'text'` or `if (…) return 'text';`
      if (char == ')' && _wordBefore(code, open) == 'if') {
        dialects = dialects.intersection(
          _truth(code.substring(open + 1, index)) ?? _allDialects,
        );
      }
      index = open - 1;
    } else if (_closers.containsValue(char)) {
      final leaving = _leaving(code, index);
      dialects = dialects.intersection(leaving.dialects);
      pendingColons = 0;
      index = leaving.next;
    } else if (char == ',') {
      index = _enclosingOpen(code, index);
    } else if (char == ';') {
      final afterReturns = _afterEarlyReturns(code, index);
      dialects = dialects.intersection(afterReturns.dialects);
      index = afterReturns.blockOpen;
    } else if (char == '?' && _isTernaryMark(code, index)) {
      var isElse = false;
      if (pendingColons > 0) {
        pendingColons--;
        if (pendingColons > 0) {
          index--;
          continue;
        }
        isElse = true;
      }
      final (:condition, :start) = _conditionBefore(code, index);
      final truth = _truth(condition);
      if (truth != null) {
        dialects = dialects.intersection(
          isElse ? _allDialects.difference(truth) : truth,
        );
      }
      index = start - 1;
    } else if (char == ':') {
      if (index > 0 && _isSpace(code[index - 1])) {
        pendingColons++;
        index--;
      } else {
        // An argument's or a field's name.
        final label = _wordBefore(code, index);
        dialects = dialects.intersection(_labelDialects(label));
        index -= label.length + 1;
      }
    } else if (char == '>' && index > 0 && code[index - 1] == '=') {
      // A switch arm, e.g. `DialectType.Serbia => …`.
      final armStart = _expressionStart(code, index - 2);
      final arm = code.substring(armStart, index - 1);
      final named = {
        for (final match in RegExp(r'DialectType\.(\w+)').allMatches(arm))
          DialectType.values.byName(match[1]!),
      };
      if (named.isNotEmpty) dialects = dialects.intersection(named);
      index = armStart - 1;
    } else {
      index--;
    }
  }
  return dialects;
}

bool _isTernaryMark(String code, int index) =>
    index > 0 &&
    _isSpace(code[index - 1]) &&
    index + 1 < code.length &&
    code[index + 1] != '?' &&
    code[index + 1] != '.';

/// What leaving the bracket at [open] tells: the `if` or `else` it is the
/// block of. Also where to go on, before that `if`, so its condition isn't
/// read again.
({Set<DialectType> dialects, int next}) _leaving(String code, int open) {
  final none = (dialects: _allDialects, next: open - 1);
  if (code[open] != '{') return none;
  var before = open;
  while (before > 0 && _isSpace(code[before - 1])) {
    before--;
  }
  if (before > 0 && code[before - 1] == ')') {
    final conditionOpen = _openOf(code, before - 1);
    if (_wordBefore(code, conditionOpen) == 'if') {
      return (
        dialects: _truth(code.substring(conditionOpen + 1, before - 1)) ??
            _allDialects,
        next: code.lastIndexOf('if', conditionOpen) - 1,
      );
    }
  }
  if (_wordBefore(code, before) == 'else') {
    // The block after `} else {`: the `if` before it was false.
    var end = before - 'else'.length;
    while (end > 0 && _isSpace(code[end - 1])) {
      end--;
    }
    if (end > 0 && code[end - 1] == '}') {
      final ifBlock = _leaving(code, _openOf(code, end - 1));
      final otherwise = _allDialects.difference(ifBlock.dialects);
      return (
        dialects: otherwise.isEmpty ? _allDialects : otherwise,
        next: ifBlock.next,
      );
    }
  }
  return none;
}

/// The dialects left after the statements before [semicolon] in its block,
/// some of which may be `if (<dialect test>) return …;`, and the index of
/// the bracket that opens the block.
({Set<DialectType> dialects, int blockOpen}) _afterEarlyReturns(
  String code,
  int semicolon,
) {
  var dialects = {..._allDialects};
  var end = semicolon;
  while (true) {
    var index = end - 1;
    while (index >= 0 && code[index] != ';') {
      final char = code[index];
      if (_closers.containsKey(char)) {
        index = _openOf(code, index) - 1;
      } else if (_closers.containsValue(char)) {
        break;
      } else {
        index--;
      }
    }
    final statement = code.substring(index + 1, end).trimLeft();
    final start = end - statement.length;
    if (statement.startsWith(RegExp(r'if\s*\('))) {
      final conditionOpen = code.indexOf('(', start);
      final conditionClose = _closeOf(code, conditionOpen);
      final rest = code.substring(conditionClose + 1, end).trimLeft();
      final truth = _truth(code.substring(conditionOpen + 1, conditionClose));
      if (truth != null && rest.startsWith(RegExp(r'return\b'))) {
        dialects = dialects.difference(truth);
      }
    }
    if (index < 0 || code[index] != ';') {
      return (dialects: dialects, blockOpen: index);
    }
    end = index;
  }
}

/// The index of the bracket that closes the one opening at [open].
int _closeOf(String code, int open) {
  var depth = 0;
  for (var index = open; index < code.length; index++) {
    final char = code[index];
    if (_closers.containsValue(char)) depth++;
    if (_closers.containsKey(char)) {
      depth--;
      if (depth == 0) return index;
    }
  }
  return code.length - 1;
}

/// Where the expression ending at [end] starts: after the nearest `,`, `;`,
/// `?`, `:`, `=`, `=>` or opening bracket at its own level.
int _expressionStart(String code, int end) {
  var index = end;
  while (index >= 0) {
    final char = code[index];
    if (_closers.containsKey(char)) {
      index = _openOf(code, index) - 1;
      continue;
    }
    if (_closers.containsValue(char) ||
        char == ',' ||
        char == ';' ||
        char == ':' ||
        (char == '?' && _isTernaryMark(code, index))) {
      return index + 1;
    }
    if (char == '=' &&
        !'=!<>'.contains(index > 0 ? code[index - 1] : ' ') &&
        index + 1 < code.length &&
        code[index + 1] != '=') {
      return index + 1;
    }
    if (char == '>' && index > 0 && code[index - 1] == '=') return index + 1;
    index--;
  }
  return 0;
}

({String condition, int start}) _conditionBefore(String code, int mark) {
  final start = _expressionStart(code, mark - 1);
  final condition =
      code.substring(start, mark).replaceFirst(RegExp(r'^\s*return\b'), '');
  return (condition: condition, start: start);
}

/// The dialects a named argument or field holds, e.g. `croatian:` or
/// `serbianQuestion:`.
Set<DialectType> _labelDialects(String label) {
  final lower = label.toLowerCase();
  if (lower.contains('serbian')) return {DialectType.Serbia};
  if (lower.contains('croatian')) return {DialectType.Croatia};
  if (lower.contains('bosnian')) return {DialectType.Bosnia};
  return _allDialects;
}

/// The dialects in which [condition] is true, or null when it doesn't test
/// the dialect.
Set<DialectType>? _truth(String condition) {
  final tokens = RegExp(r'==|!=|&&|\|\||!|\(|\)|[\w.]+')
      .allMatches(condition)
      .map((match) => match[0]!)
      .toList();
  if (tokens.isEmpty) return null;
  try {
    final truth = {
      for (final dialect in DialectType.values)
        if (_BooleanParser(tokens, dialect).parse()) dialect,
    };
    return truth;
  } on FormatException {
    return null;
  }
}

/// Evaluates a condition about the dialect, e.g. `!isSerbian` or
/// `widget.dialect == DialectType.Croatia`, for one [dialect]. Throws a
/// [FormatException] at anything else.
class _BooleanParser {
  _BooleanParser(this.tokens, this.dialect);

  final List<String> tokens;
  final DialectType dialect;
  var _index = 0;

  String? get _peek => _index < tokens.length ? tokens[_index] : null;

  bool parse() {
    final value = _or();
    if (_peek != null) throw const FormatException();
    return value;
  }

  bool _or() {
    var value = _and();
    while (_peek == '||') {
      _index++;
      value = _and() || value;
    }
    return value;
  }

  bool _and() {
    var value = _unary();
    while (_peek == '&&') {
      _index++;
      value = _unary() && value;
    }
    return value;
  }

  bool _unary() {
    if (_peek == '!') {
      _index++;
      return !_unary();
    }
    if (_peek == '(') {
      _index++;
      final value = _or();
      if (_peek != ')') throw const FormatException();
      _index++;
      return value;
    }
    final left = _identifier();
    if (_peek == '==' || _peek == '!=') {
      final equals = tokens[_index++] == '==';
      final right = _identifier();
      final named = left.startsWith('DialectType.') ? left : right;
      final other = named == left ? right : left;
      if (!named.startsWith('DialectType.') ||
          !other.toLowerCase().contains('dialect')) {
        throw const FormatException();
      }
      final isSame =
          DialectType.values.byName(named.split('.').last) == dialect;
      return equals ? isSame : !isSame;
    }
    return switch (left.split('.').last.toLowerCase()) {
      'isserbian' || 'serbian' || 'isserbia' => dialect == DialectType.Serbia,
      'iscroatian' ||
      'croatian' ||
      'iscroatia' =>
        dialect == DialectType.Croatia,
      'isbosnian' || 'bosnian' || 'isbosnia' => dialect == DialectType.Bosnia,
      _ => throw const FormatException(),
    };
  }

  String _identifier() {
    final token = _peek;
    if (token == null || !RegExp(r'^[\w.]+$').hasMatch(token)) {
      throw const FormatException();
    }
    _index++;
    return token;
  }
}
