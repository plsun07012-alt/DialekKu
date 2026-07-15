import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../models/app_state.dart';
import '../models/foochow_lessons.dart';
import '../models/learning_category.dart';
import '../services/audio_classifier.dart';

class PronunciationLessonScreen extends StatefulWidget {
  final String dialectId;
  final String categoryId;

  const PronunciationLessonScreen({
    super.key,
    required this.dialectId,
    required this.categoryId,
  });

  @override
  State<PronunciationLessonScreen> createState() =>
      _PronunciationLessonScreenState();
}

class _PronunciationLessonScreenState extends State<PronunciationLessonScreen> {
  bool isRecording = false;
  double currentAccuracy = 0;
  bool hasRecorded = false;
  bool? passedLesson;
  Timer? _fiveSecondTimer;

  final AudioPlayer _audioPlayer = AudioPlayer();
  final AudioRecorder _recorder = AudioRecorder();
  final AudioClassifier _audioClassifier = AudioClassifier();
  bool _classifierReady = false;
  String? _recordFilePath;

  @override
  void initState() {
    super.initState();
    _initializeClassifier();
  }

  @override
  void dispose() {
    _cleanupRecording();
    _audioPlayer.dispose();
    _audioClassifier.dispose();
    super.dispose();
  }

  Future<void> _initializeClassifier() async {
    await _audioClassifier.initModel();
    if (mounted) {
      setState(() {
        _classifierReady = true;
      });
    }
  }

  void _startLiveListening(String expectedWord) async {
    // 🌐 WEB MODE MOCK RECORDER FLOW
    if (kIsWeb) {
      setState(() {
        isRecording = true;
        passedLesson = null;
        hasRecorded = false;
        currentAccuracy = 0;
      });

      // Simulate a 2-second duration where the user speaks, then automatically finish
      _fiveSecondTimer = Timer(const Duration(seconds: 2), () {
        if (isRecording) {
          _stopLiveListening(expectedWord);
        }
      });
      return; 
    }

    // 📱 MOBILE / DESKTOP FLOW
    try {
      if (!await _recorder.hasPermission()) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Microphone permission is required.')),
        );
        return;
      }

      final tempDir = await getTemporaryDirectory();
      _recordFilePath = '${tempDir.path}/pronunciation_attempt.wav';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          bitRate: 128000,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: _recordFilePath!,
      );

      setState(() {
        isRecording = true;
        passedLesson = null;
        hasRecorded = false;
        currentAccuracy = 0;
      });

      _fiveSecondTimer = Timer(const Duration(seconds: 5), () {
        if (isRecording) {
          _stopLiveListening(expectedWord, timeout: true);
        }
      });
    } catch (e) {
      debugPrint('❌ Recording start failed: $e');
      if (mounted) {
        setState(() {
          isRecording = false;
          passedLesson = false;
          hasRecorded = true;
          currentAccuracy = 0;
        });
      }
    }
  }

  void _stopLiveListening(String expectedWord, {bool timeout = false}) async {
    _fiveSecondTimer?.cancel();

    // 🌐 WEB MODE EVALUATION SKIP
    if (kIsWeb) {
      final result = _audioClassifier.verifyPronunciation([], expectedWord);
      if (!mounted) return;
      setState(() {
        isRecording = false;
        hasRecorded = true;
        currentAccuracy = result['accuracy'] as double;
        passedLesson = result['isCorrect'] as bool;
      });
      return;
    }

    // 📱 MOBILE / DESKTOP INFERENCE FLOW
    if (await _recorder.isRecording()) {
      await _recorder.stop();
    }

    List<double> features = List.filled(AudioClassifier.targetFeatureLength, 0.0);
    if (_recordFilePath != null) {
      final file = File(_recordFilePath!);
      if (await file.exists()) {
        final bytes = await file.readAsBytes();
        features = _audioClassifier.extractMfccFeaturesFromBytes(bytes, AudioClassifier.targetFeatureLength);
      }
    }

    final result = _audioClassifier.verifyPronunciation(features, expectedWord);
    final bool pass = result['isCorrect'] as bool;
    final double accuracy = result['accuracy'] as double;

    if (!mounted) return;

    setState(() {
      isRecording = false;
      hasRecorded = true;
      currentAccuracy = accuracy;
      passedLesson = pass;
      if (timeout && currentAccuracy == 0.0) {
        passedLesson = false;
      }
    });
  }

  void _cleanupRecording() {
    _fiveSecondTimer?.cancel();
    _recorder.isRecording().then((recording) {
      if (recording) {
        _recorder.stop();
      }
    }).catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    final phrases = FoochowLessons.getByCategory(widget.categoryId);
    final category = LearningCategory.getById(widget.categoryId);

    if (phrases.isEmpty || category == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('No lessons found')),
      );
    }

    final currentPhraseIndex = context.watch<AppState>().currentPhraseIndex;
    final currentPhrase = phrases[currentPhraseIndex];
    final isLastPhrase = currentPhraseIndex == phrases.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          category.name,
          style: const TextStyle(
            color: Color(0xFF3C3C3C),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF3C3C3C)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Progress Tracker Indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E5E5)),
                ),
                child: Text(
                  'Phrase ${currentPhraseIndex + 1} of ${phrases.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF58CC02),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Phrase Display Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFE5E5E5),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      currentPhrase.nativeScript,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF58CC02),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      currentPhrase.nativePinyin,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF58CC02).withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        currentPhrase.englishTranslation,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF3C3C3C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Audio Playback Button Design Layout
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF58CC02),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(
                        color: Color(0xFF58CC02),
                        width: 2,
                      ),
                    ),
                  ),
                  onPressed: () async {
                    try {
                      String cleanPath = currentPhrase.audioAssetPath.replaceFirst('assets/', '');
                      await _audioPlayer.stop();
                      await _audioPlayer.play(AssetSource(cleanPath));
                    } catch (e) {
                      debugPrint('❌ Error playing audio asset: $e');
                    }
                  },
                  icon: const Icon(Icons.volume_up, size: 24),
                  label: const Text(
                    'Listen to Pronunciation',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Full-Width Recording Button Layout Block
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isRecording ? Colors.red : const Color(0xFF58CC02),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: !_classifierReady
                      ? null
                      : () {
                          if (isRecording) {
                            _stopLiveListening(currentPhrase.nativeScript, timeout: true);
                          } else {
                            _startLiveListening(currentPhrase.nativeScript);
                          }
                        },
                  icon: Icon(isRecording ? Icons.stop : Icons.mic, size: 24),
                  label: Text(
                    isRecording ? 'Stop Listening' : 'Record Your Attempt',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              // Recording Status Indicator
              if (isRecording)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Listening live... Speak clearly (Max 5s)',
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

              // Accuracy Feedback Panel Block
              if (hasRecorded && passedLesson != null)
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: passedLesson!
                              ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                              : Colors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: passedLesson! ? Colors.green : Colors.orange,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              passedLesson! ? '✅ Pass (Great Job!)' : '⚠️ Try Again',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: passedLesson! ? Colors.green : Colors.orange,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              passedLesson!
                                  ? 'Your accuracy: ${currentAccuracy.toStringAsFixed(0)}%'
                                  : (currentAccuracy > 0 
                                      ? 'Your accuracy: ${currentAccuracy.toStringAsFixed(0)}% (Requires 70%)'
                                      : 'No valid word detected within 5 seconds.'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3C3C3C),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              passedLesson!
                                  ? 'Nice pronunciation! Moving to next...'
                                  : 'Listen again and try to match the accent',
                              style: const TextStyle(fontSize: 13, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF58CC02),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: () {
                            if (passedLesson!) {
                              if (isLastPhrase) {
                                context.read<AppState>().completeCategory(
                                      widget.categoryId,
                                      phrases.length * 10,
                                    );
                                Navigator.of(context).pop();
                              } else {
                                context.read<AppState>().nextPhrase();
                                setState(() {
                                  hasRecorded = false;
                                  passedLesson = null;
                                  currentAccuracy = 0;
                                });
                              }
                            } else {
                              setState(() {
                                hasRecorded = false;
                                passedLesson = null;
                              });
                            }
                          },
                          child: Text(
                            passedLesson!
                                ? (isLastPhrase ? 'Complete Category 🎉' : 'Next Phrase →')
                                : 'Try Again',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
