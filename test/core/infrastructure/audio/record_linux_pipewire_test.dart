// Covers patches/record_linux@*.patch: on a PipeWire-only system (no
// `pactl`/`parecord`, e.g. NixOS) the plugin lists inputs from `pw-dump`.
import 'package:flutter_test/flutter_test.dart';
import 'package:record_linux/record_linux.dart';

// Trimmed from a real `pw-dump`.
const _dump = '''
[
  {"id": 0, "type": "PipeWire:Interface:Core", "info": {"props": {"core.name": "pipewire-0"}}},
  {"id": 40, "type": "PipeWire:Interface:Device",
   "info": {"props": {"media.class": "Audio/Device", "device.name": "alsa_card.pci-0000_00_1f.3"}}},
  {"id": 46, "type": "PipeWire:Interface:Node",
   "info": {"props": {"media.class": "Audio/Sink",
     "node.name": "alsa_output.pci-0000_00_1f.3.analog-stereo",
     "node.description": "Built-in Audio Analog Stereo"}}},
  {"id": 45, "type": "PipeWire:Interface:Node",
   "info": {"props": {"media.class": "Audio/Source", "alsa.card": 0,
     "node.name": "alsa_input.pci-0000_00_1f.3.analog-stereo",
     "node.description": "Built-in Audio Analog Stereo",
     "node.nick": "ALC285 Analog"}}},
  {"id": 60, "type": "PipeWire:Interface:Node",
   "info": {"props": {"media.class": "Audio/Source/Virtual",
     "node.name": "rnnoise_source"}}},
  {"id": 61, "type": "PipeWire:Interface:Node",
   "info": {"props": {"media.class": "Stream/Input/Audio", "node.name": "pw-record"}}},
  {"id": 62, "type": "PipeWire:Interface:Node", "info": {"props": {"node.name": "Dummy-Driver"}}}
]
''';

void main() {
  test('pw-dump sources become input devices keyed by node name', () {
    final devices = RecordLinux.parsePipeWireInputDevices(_dump);

    expect(devices.map((d) => d.id), [
      'alsa_input.pci-0000_00_1f.3.analog-stereo',
      'rnnoise_source',
    ]);
    expect(devices.map((d) => d.label), [
      'Built-in Audio Analog Stereo',
      'rnnoise_source',
    ]);
  });

  test('a dump with no nodes lists nothing', () {
    expect(RecordLinux.parsePipeWireInputDevices('[]'), isEmpty);
  });
}
