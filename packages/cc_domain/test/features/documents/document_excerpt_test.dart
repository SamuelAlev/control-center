import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:test/test.dart';

Document _doc(String content, {DocumentKind kind = DocumentKind.text}) {
  final now = DateTime.utc(2026, 12, 1);
  return Document(
    id: 'd1',
    workspaceId: 'ws1',
    kind: kind,
    title: 'Doc',
    content: content,
    createdByType: 'user',
    createdById: 'u1',
    updatedByType: 'user',
    updatedById: 'u1',
    createdAt: now,
    updatedAt: now,
  );
}

String _excerpt(Document d) => documentExcerpt(d.kind, d.content);

void main() {
  test('keeps the opening non-blank lines, still in Markdown', () {
    expect(
      _excerpt(_doc('# Title\n\n\nFirst **line**  \n\n- item\n')),
      '# Title\nFirst **line**\n- item',
    );
  });

  test('stops at the line limit and cuts a long line', () {
    final body = [for (var i = 0; i < 40; i++) 'line $i'].join('\n');
    expect(
      _excerpt(_doc(body)).split('\n'),
      hasLength(kDocumentExcerptMaxLines),
    );
    final long = _excerpt(_doc('é' * 500));
    expect(long.runes.length, kDocumentExcerptMaxLineLength);
  });

  test('a canvas has no excerpt: its body is not prose', () {
    expect(
      _excerpt(_doc('{"elements":[]}', kind: DocumentKind.canvas)),
      '',
    );
    expect(_excerpt(_doc('')), '');
  });
}
