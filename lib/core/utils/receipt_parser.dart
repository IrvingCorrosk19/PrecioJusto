double? extractTotalAmount(String text) {
  final regex = RegExp(r'(\d+[.,]\d{2})');
  final matches = regex.allMatches(text);

  if (matches.isEmpty) return null;

  // Tomamos el número más alto (suele ser el total)
  final values = matches
      .map((m) => double.tryParse(m.group(0)!.replaceAll(',', '.')))
      .whereType<double>()
      .toList();

  if (values.isEmpty) return null;

  values.sort();
  return values.last;
}

