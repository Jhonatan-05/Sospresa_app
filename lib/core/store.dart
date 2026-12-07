import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';

class Question {
  const Question({required this.text, required this.options, required this.correct});
  final String text;
  final List<String> options;
  final int correct;
}

class Photo {
  const Photo(this.file, this.caption);
  final String file, caption;
}

class Milestone {
  const Milestone(this.date, this.title, this.desc, this.photo);
  final String date, title, desc;
  final String? photo;
}

class Coupon {
  const Coupon(this.id, this.title, this.desc, this.icon);
  final String id, title, desc, icon;
}

class Track {
  const Track(this.file, this.title, this.artist, this.note, this.cover);
  final String file, title, artist, note;
  final String? cover;
}

/// Todo el contenido viene de assets/content.json (lo prepara el creador).
/// En el teléfono solo se guardan los cupones canjeados y el progreso del quiz.
class AppStore extends ChangeNotifier {
  late SharedPreferences _p;

  String herName = 'Mi amor';
  String yourName = 'Tu nombre';
  DateTime startDate = DateTime(2024, 2, 14);

  String letterTo = 'Mi amor';
  String letterBody = '';
  int letterFont = 0;
  int letterColor = 1;

  List<Photo> photos = [];
  List<Question> questions = [];
  List<Milestone> timeline = [];
  List<Coupon> coupons = [];
  List<Track> music = [];
  Map<String, String> redeemed = {};

  /// Clave de acceso (candado suave). Vacía = sin clave.
  String accessCode = '';
  String accessHint = '';
  bool unlocked = false;
  int bestQuizScore = -1;
  int bestQuizTotal = 0;

  Future<void> load() async {
    _p = await SharedPreferences.getInstance();
    final j = jsonDecode(await rootBundle.loadString('assets/content.json'))
        as Map<String, dynamic>;

    herName = (j['herName'] as String?) ?? herName;
    yourName = (j['yourName'] as String?) ?? yourName;
    startDate = DateTime.tryParse((j['startDate'] as String?) ?? '') ?? startDate;

    final l = (j['letter'] as Map<String, dynamic>?) ?? {};
    letterTo = (l['to'] as String?) ?? letterTo;
    letterBody = (l['body'] as String?) ?? '';
    letterFont = (l['font'] as int?) ?? 0;
    letterColor = (l['color'] as int?) ?? 1;

    photos = ((j['photos'] as List?) ?? [])
        .map((e) => Photo(e['file'] as String, (e['caption'] as String?) ?? ''))
        .toList();

    questions = ((j['questions'] as List?) ?? [])
        .map((e) => Question(
              text: e['text'] as String,
              options: List<String>.from(e['options'] as List),
              correct: e['correct'] as int,
            ))
        .toList();

    timeline = ((j['timeline'] as List?) ?? [])
        .map((e) => Milestone(e['date'] as String, e['title'] as String,
            (e['desc'] as String?) ?? '', e['photo'] as String?))
        .toList();

    coupons = ((j['coupons'] as List?) ?? [])
        .map((e) => Coupon(e['id'] as String, e['title'] as String,
            (e['desc'] as String?) ?? '', (e['icon'] as String?) ?? 'heart'))
        .toList();

    music = ((j['music'] as List?) ?? [])
        .map((e) => Track(e['file'] as String, (e['title'] as String?) ?? 'Canción',
            (e['artist'] as String?) ?? '', (e['note'] as String?) ?? '',
            e['cover'] as String?))
        .toList();

    accessCode = ((j['accessCode'] as String?) ?? '').trim();
    accessHint = (j['accessHint'] as String?) ?? '';
    unlocked = _p.getBool('unlocked') ?? false;
    bestQuizScore = _p.getInt('bestQuizScore') ?? -1;
    bestQuizTotal = _p.getInt('bestQuizTotal') ?? 0;

    final r = _p.getString('redeemed_v2');
    redeemed = r == null ? {} : Map<String, String>.from(jsonDecode(r) as Map);
  }

  Future<void> redeem(String id, DateTime date) async {
    redeemed[id] = date.toIso8601String();
    await _p.setString('redeemed_v2', jsonEncode(redeemed));
    notifyListeners();
  }

  Future<void> unredeem(String id) async {
    redeemed.remove(id);
    await _p.setString('redeemed_v2', jsonEncode(redeemed));
    notifyListeners();
  }

  Future<void> unlock() async {
    unlocked = true;
    await _p.setBool('unlocked', true);
  }

  Future<void> saveBestQuiz(int score, int total) async {
    if (bestQuizScore < 0 || score > bestQuizScore || (score == bestQuizScore && total != bestQuizTotal)) {
      bestQuizScore = score;
      bestQuizTotal = total;
      await _p.setInt('bestQuizScore', score);
      await _p.setInt('bestQuizTotal', total);
      notifyListeners();
    }
  }

  int get daysTogether => DateTime.now().difference(startDate).inDays;
  int get redeemedCount => redeemed.length;
  bool get hasBestQuiz => bestQuizScore >= 0 && bestQuizTotal > 0;
}

final store = AppStore();
