import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final hasNode = _isNodeAvailable();

  group('web/index.html gnosisSpeak helper', () {
    test(
      'keeps iOS Safari voice unset across sentences even after getVoices populates',
      () {
        final result = _runWebTtsScenario(
          ua: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Mobile/15E148 Safari/604.1',
          voicesSequence: [
            [],
            [
              {
                'name': 'Eddy (Portuguese (Brazil))',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.eloquence.pt-BR.Eddy',
              },
              {
                'name': 'Felipe',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.voice.compact.pt-BR.Felipe',
              },
              {
                'name': 'Luciana',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.voice.compact.pt-BR.Luciana',
              },
            ],
          ],
          langTag: 'pt-BR',
        );

        expect(result['spokenVoices'], equals([null, null]));
        expect(result['langs'], equals(['pt-BR', 'pt-BR']));
        expect(result['completed'], equals(1));
        expect(result['cancelCalls'], equals(1));
      },
      skip: !hasNode ? 'node runtime not available' : false,
    );

    test(
      'treats iPadOS desktop-mode Safari as iOS and keeps voice unset',
      () {
        final result = _runWebTtsScenario(
          ua: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
          platform: 'MacIntel',
          maxTouchPoints: 5,
          voicesSequence: [
            [
              {
                'name': 'Felipe',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.voice.compact.pt-BR.Felipe',
              },
            ],
          ],
          langTag: 'es-ES',
        );

        expect(result['spokenVoices'], equals([null, null]));
        expect(result['langs'], equals(['es-ES', 'es-ES']));
      },
      skip: !hasNode ? 'node runtime not available' : false,
    );

    test(
      'selects preferred neural pt-br-x-ptd voice on Android Chrome',
      () {
        final result = _runWebTtsScenario(
          ua: 'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 Chrome/130.0.0.0 Mobile Safari/537.36',
          voicesSequence: [
            [
              {
                'name': 'pt-br-x-afs-local',
                'lang': 'pt-BR',
                'voiceURI': 'pt-br-x-afs-local',
              },
              {
                'name': 'pt-br-x-ptd-local',
                'lang': 'pt-BR',
                'voiceURI': 'pt-br-x-ptd-local',
              },
            ],
          ],
          langTag: 'pt-BR',
        );

        expect(
          result['spokenVoices'],
          equals(['pt-br-x-ptd-local', 'pt-br-x-ptd-local']),
        );
      },
      skip: !hasNode ? 'node runtime not available' : false,
    );

    test(
      'skips Eloquence/super-compact voices on macOS desktop Safari',
      () {
        final result = _runWebTtsScenario(
          ua: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
          platform: 'MacIntel',
          maxTouchPoints: 0,
          voicesSequence: [
            [
              {
                'name': 'Eddy',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.eloquence.pt-BR.Eddy',
              },
              {
                'name': 'Felipe',
                'lang': 'pt-BR',
                'voiceURI': 'com.apple.voice.enhanced.pt-BR.Felipe',
              },
            ],
          ],
          langTag: 'pt-BR',
        );

        expect(result['spokenVoices'], equals(['Felipe', 'Felipe']));
      },
      skip: !hasNode ? 'node runtime not available' : false,
    );
  });
}

bool _isNodeAvailable() {
  try {
    final res = Process.runSync('node', ['--version']);
    return res.exitCode == 0;
  } catch (_) {
    return false;
  }
}

Map<String, dynamic> _runWebTtsScenario({
  required String ua,
  required List<List<Map<String, String>>> voicesSequence,
  required String langTag,
  String platform = '',
  int maxTouchPoints = 0,
}) {
  final payload = jsonEncode({
    'ua': ua,
    'platform': platform,
    'maxTouchPoints': maxTouchPoints,
    'voicesSequence': voicesSequence,
    'langTag': langTag,
  });

  const runnerScript = r'''
const fs = require("fs");
const vm = require("vm");
const cfg = JSON.parse(process.argv[1]);
const html = fs.readFileSync("web/index.html", "utf8");
const m = html.match(/<!-- Web Speech API Helper[\s\S]*?<script>([\s\S]*?)<\/script>/);
if (!m) throw new Error("TTS script block not found in web/index.html");

let getVoicesCalls = 0;
let cancelCalls = 0;
const spoken = [];
let speaking = false;
let completed = 0;

class MockUtterance {
  constructor(text) { this.text = text; this.voice = null; this.lang = ""; }
}

const sandbox = {
  navigator: {
    userAgent: cfg.ua,
    platform: cfg.platform,
    maxTouchPoints: cfg.maxTouchPoints,
  },
  SpeechSynthesisUtterance: MockUtterance,
  console,
  window: {
    onGnosisTtsComplete: () => { completed++; },
    speechSynthesis: {
      get speaking() { return speaking; },
      get pending() { return false; },
      get paused() { return false; },
      getVoices() {
        const idx = Math.min(getVoicesCalls++, cfg.voicesSequence.length - 1);
        return cfg.voicesSequence[idx];
      },
      cancel() { cancelCalls++; speaking = false; },
      speak(u) { speaking = true; spoken.push(u); },
    },
  },
};
sandbox.window.navigator = sandbox.navigator;
vm.runInNewContext(m[1], sandbox);

sandbox.window.gnosisSpeak("Frase um.", 0.88, 1.0, cfg.langTag);
speaking = false;
spoken[0].onend();

sandbox.window.gnosisSpeak("Frase dois.", 0.88, 1.0, cfg.langTag);
sandbox.window.gnosisStopTts();
spoken[1].onend();

process.stdout.write(JSON.stringify({
  spokenVoices: spoken.map(u => u.voice ? u.voice.name : null),
  langs: spoken.map(u => u.lang),
  cancelCalls,
  completed,
}));
''';

  final res = Process.runSync('node', ['-e', runnerScript, payload]);
  if (res.exitCode != 0) {
    fail('Node test runner failed: ${res.stderr}');
  }
  return jsonDecode(res.stdout as String) as Map<String, dynamic>;
}
