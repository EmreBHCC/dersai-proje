String noteTitleFrom(String content) {
  for (final line in content.split('\n')) {
    final cleaned = line.replaceFirst(RegExp(r'^[\s#*\-]+'), '').trim();
    if (cleaned.isNotEmpty) return cleaned;
  }
  return '';
}
