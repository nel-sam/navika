/// Sorts in the order of the Latin alphabet of Croatian, Bosnian and Serbian,
/// where č and ć follow c, đ follows d, š follows s and ž follows z.
int compareAlphabetically(String a, String b) =>
    _sortKey(a).compareTo(_sortKey(b));

String _sortKey(String word) => word
    .toLowerCase()
    .replaceAll('č', 'c{')
    .replaceAll('ć', 'c|')
    .replaceAll('đ', 'd{')
    .replaceAll('š', 's{')
    .replaceAll('ž', 'z{');
