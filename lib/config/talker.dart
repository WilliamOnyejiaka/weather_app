import 'package:talker/talker.dart';

class HttpLog extends TalkerLog {
  HttpLog(String super.message);

  /// Log title
  static get getTitle => 'Http';

  /// Log key
  static get getKey => 'http';

  /// Log color
  static get getPen => AnsiPen()..yellow();

  @override
  String get title => getTitle;

  @override
  String get key => getKey;

  @override
  AnsiPen get pen => getPen;
}

final talker = Talker();
