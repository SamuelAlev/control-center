import 'dart:ui' show Color, ColorFilter;

// Kept out of `canvas/`: a document card recolours a board's stored picture
// with this mapping, and must not pull the deferred Canvas editor into the
// web main bundle to do it.

/// How the dark theme shows a board's stored light colours: Excalidraw's dark
/// filter, `invert(93%) hue-rotate(180deg)`. Lightness flips, hue stays. Rows
/// are red, green and blue: three weights, then the offset.
const canvasDarkMatrix = <List<double>>[
  [0.49364, -1.2298, -0.12384, 0.93],
  [-0.36636, -0.3698, -0.12384, 0.93],
  [-0.36636, -1.2298, 0.73616, 0.93],
];

/// The dark mapping as a filter, for board content that paints a stored
/// colour itself.
final ColorFilter canvasDarkFilter = ColorFilter.matrix([
  for (final row in canvasDarkMatrix) ...[
    row[0],
    row[1],
    row[2],
    0,
    row[3] * 255,
  ],
  0, 0, 0, 1, 0, //
]);

/// The dark mapping for a stored picture of a whole board, which has the
/// board's white baked in: white lands exactly on [paper], the surface the
/// picture sits on, and black stays where the dark mapping puts it.
ColorFilter canvasPictureDarkFilter(Color paper) {
  final target = [paper.r, paper.g, paper.b];
  final values = <double>[];
  for (final (i, row) in canvasDarkMatrix.indexed) {
    final black = row[3];
    final white = row[0] + row[1] + row[2] + row[3];
    final scale = (black - target[i]) / (black - white);
    final shift = target[i] - white * scale;
    values.addAll([
      row[0] * scale,
      row[1] * scale,
      row[2] * scale,
      0,
      (row[3] * scale + shift) * 255,
    ]);
  }
  return ColorFilter.matrix([...values, 0, 0, 0, 1, 0]);
}
