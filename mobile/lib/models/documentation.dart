class DocHighlight {
  final String word;
  final String meaning;

  const DocHighlight({required this.word, required this.meaning});
}

class DocumentationItem {
  final String id;
  final String title;
  final String language;
  final String content;
  final List<DocHighlight> highlights;
  final String description;

  const DocumentationItem({
    required this.id,
    required this.title,
    required this.language,
    required this.content,
    required this.highlights,
    required this.description,
  });
}
