import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:control_center/features/messaging/providers/repo_content_search_provider.dart';
import 'package:control_center/features/pr_review/presentation/utils/pr_diff_search.dart';
import 'package:flutter_test/flutter_test.dart';

PrFile _file(String path, String patch) => PrFile(
  filename: path,
  status: PrFileStatus.modified,
  additions: 0,
  deletions: 0,
  patch: patch,
);

const _patch =
    '@@ -88,4 +88,4 @@ export const Form = () => {\n'
    '         <header />\n'
    '-            <div className="scroll-y">\n'
    '+            <div className="relative">\n'
    '+                <ScrollArea maxHeight="100%">\n'
    '         <footer />';

void main() {
  List<PrDiffSearchFile> search(
    String query, {
    ContentSearchOptions options = const ContentSearchOptions(),
    List<PrFile>? files,
  }) => searchPrDiff(
    files ?? [_file('client/Uploader/MetadataForm.tsx', _patch)],
    query,
    options,
  );

  test('finds added and removed lines, each numbered on its own side', () {
    final hits = search('Scroll');

    expect(hits.single.path, 'client/Uploader/MetadataForm.tsx');
    expect(hits.single.lines, [
      (line: 89, text: '            <div className="scroll-y">', removed: true),
      (
        line: 90,
        text: '                <ScrollArea maxHeight="100%">',
        removed: false,
      ),
    ]);
  });

  test('finds context lines on the new side', () {
    expect(search('footer').single.lines.single, (
      line: 91,
      text: '        <footer />',
      removed: false,
    ));
  });

  test('does not search hunk headers', () {
    expect(search('export const Form'), isEmpty);
  });

  test('honours case, whole word and regex', () {
    expect(
      search(
        'Scroll',
        options: const ContentSearchOptions(caseSensitive: true),
      ).single.lines.map((l) => l.line),
      [90],
    );
    expect(
      search('Area', options: const ContentSearchOptions(wholeWord: true)),
      isEmpty,
    );
    expect(
      search(
        r'scroll-\w',
        options: const ContentSearchOptions(regex: true),
      ).single.lines.map((l) => l.line),
      [89],
    );
  });

  test('a regex that can match nothing does not list every line', () {
    expect(
      search('z*', options: const ContentSearchOptions(regex: true)),
      isEmpty,
    );
  });

  test('include and exclude globs filter by path', () {
    final files = [
      _file('client/a.tsx', '@@ -1,0 +1,1 @@\n+needle'),
      _file('server/b.php', '@@ -1,0 +1,1 @@\n+needle'),
    ];
    List<String> paths(ContentSearchOptions options) => [
      for (final hit in search('needle', options: options, files: files))
        hit.path,
    ];

    expect(paths(const ContentSearchOptions(include: '*.tsx')), [
      'client/a.tsx',
    ]);
    expect(paths(const ContentSearchOptions(include: 'server')), [
      'server/b.php',
    ]);
    expect(paths(const ContentSearchOptions(exclude: 'server/, *.md')), [
      'client/a.tsx',
    ]);
  });

  test('a file without a patch has nothing to search', () {
    expect(search('needle', files: [_file('big.bin', '')]), isEmpty);
  });
}
