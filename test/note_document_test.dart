import 'package:dersai/features/notes/domain/note_document.dart';
import 'package:flutter_test/flutter_test.dart';

const String _generatedNote = '''
# Limit ve Süreklilik

Limit, bir fonksiyonun bir noktaya yaklaşırken aldığı değeri inceler.

## Limit Kavramı

Bir fonksiyonun **sağdan** ve soldan limiti eşitse limit vardır.
Bu kural her fonksiyon için geçerlidir.

Örnekler:
- x 2'ye giderken x+1 ifadesinin limiti 3'tür.
- Sabit fonksiyonun limiti kendisidir.

## Önemli Noktalar

- Sağdan ve soldan limit eşit olmalıdır.
- Süreklilik için limit fonksiyon değerine eşit olmalıdır.
''';

void main() {
  test('splits a generated note into title, summary and sections', () {
    final document = NoteDocument.parse(_generatedNote);

    expect(document.title, 'Limit ve Süreklilik');
    expect(document.intro.single.type, NoteBlockType.paragraph);
    expect(document.sections, hasLength(2));

    final concept = document.sections.first;
    expect(concept.heading, 'Limit Kavramı');
    expect(concept.isKeyPoints, isFalse);
    expect(concept.blocks.map((block) => block.type), [
      NoteBlockType.paragraph,
      NoteBlockType.examples,
    ]);
    expect(concept.blocks.first.lines, hasLength(2));
    expect(concept.blocks.last.lines, hasLength(2));

    final keyPoints = document.sections.last;
    expect(keyPoints.isKeyPoints, isTrue);
    expect(keyPoints.blocks.single.type, NoteBlockType.bullets);
  });

  test('keeps a plain voice note as a single intro paragraph', () {
    final document = NoteDocument.parse(
      'bugün türev konusunu işledik ve zincir kuralını öğrendik',
    );

    expect(document.title, isNull);
    expect(document.sections, isEmpty);
    expect(document.intro.single.text, contains('zincir kuralını'));
    expect(document.readingMinutes, 1);
  });

  test('treats bullets after a normal paragraph as a regular list', () {
    final document = NoteDocument.parse('## Konu\n\nMaddeler:\n- bir\n- iki');

    expect(document.sections.single.blocks.last.type, NoteBlockType.bullets);
  });
}
