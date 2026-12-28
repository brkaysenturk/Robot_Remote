import 'package:material_ui/material_ui.dart';

/// The four tests listed in section 5.2 of the specification.
enum TaskType { staticBalance, direction, charging, integrated }

/// Expected motion for the "Robot Yönlendirmesi" test.
enum ExpectedMove { forward, backward, left, right }

extension TaskTypeInfo on TaskType {
  String get title => switch (this) {
        TaskType.staticBalance => 'Statik Denge',
        TaskType.direction => 'Robot Yönlendirmesi',
        TaskType.charging => 'Şarj Etme',
        TaskType.integrated => 'Bütünleşik Görev',
      };

  String get module => switch (this) {
        TaskType.staticBalance => 'Modül A',
        TaskType.direction => 'Modül B',
        TaskType.charging => 'Modül C',
        TaskType.integrated => 'Modül E',
      };

  String get metric => switch (this) {
        TaskType.staticBalance => '30 sn dengede kalmak',
        TaskType.direction => 'Doğru yön ve kat edilen mesafe (0,8–1,2 m)',
        TaskType.charging => 'İstasyona yerleşme ve 5 sn içinde şarj başlangıcı',
        TaskType.integrated => 'İlaç kutusunu düşürmeden taşıma, 5 sn denge ve istasyona yerleşme',
      };

  String get description => switch (this) {
        TaskType.staticBalance => 'Robot yerinde dengede bekler; kamera konumunu, robot eğimini izler. '
            '30 sn dolunca test kendiliğinden biter.',
        TaskType.direction => 'Eldivenle tek komut verilir. Yön ve kat edilen mesafe kameradan ölçülür; '
            'robot durup 2 sn beklediğinde test biter.',
        TaskType.charging => 'Robot istasyona otonom yerleşir; kamera konumu, robot ise eğim ve pil bilgisini gönderir. Ayarlarda CHG doğrulaması açıksa 5 sn içinde şarj sinyali de kontrol edilir.',
        TaskType.integrated => 'Kamera hareketi, 5 sn dengeyi, ilaç kutusunu ve kenetlenmeyi; robot ise eğim, pil ve (açıksa) şarj sinyalini raporlar.',
      };

  IconData get icon => switch (this) {
        TaskType.staticBalance => Icons.accessibility_new,
        TaskType.direction => Icons.open_with,
        TaskType.charging => Icons.battery_charging_full,
        TaskType.integrated => Icons.medication,
      };

  /// Hard upper limit on test length.
  double get timeoutS => switch (this) {
        TaskType.staticBalance => 60,
        TaskType.direction => 60,
        TaskType.charging => 120,
        TaskType.integrated => 300,
      };
}

extension ExpectedMoveInfo on ExpectedMove {
  String get label => switch (this) {
        ExpectedMove.forward => 'İleri',
        ExpectedMove.backward => 'Geri',
        ExpectedMove.left => 'Sola dön',
        ExpectedMove.right => 'Sağa dön',
      };

  bool get isTurn => this == ExpectedMove.left || this == ExpectedMove.right;

  IconData get icon => switch (this) {
        ExpectedMove.forward => Icons.arrow_upward,
        ExpectedMove.backward => Icons.arrow_downward,
        ExpectedMove.left => Icons.turn_left,
        ExpectedMove.right => Icons.turn_right,
      };
}
