import 'package:flutter/material.dart';

import '../../domain/models/app_tour_step.dart';
import 'app_tour_targets.dart';

abstract final class AppTourSteps {
  static List<AppTourStep> get all => [
    const AppTourStep(
      title: 'DersAI\'a hoş geldin',
      description:
          'Sana uygulamada nerede ne yapabileceğini kısaca gösterelim. '
          'Bir sonraki adıma geçmek için ekrana dokunabilirsin.',
      icon: Icons.waving_hand_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.summary,
      title: 'Bugünün özeti',
      description:
          'Yaklaşan en yakın sınavın burada görünür. '
          'Dokunarak sınav detayına ve çalışma planına geçebilirsin.',
      icon: Icons.today_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.scan,
      title: 'Tara ve not oluştur',
      description:
          'Ders notunun ya da kitabının fotoğrafını çek. '
          'Birden fazla sayfa ekleyebilirsin, yapay zeka hepsini düzenli bir nota çevirir.',
      icon: Icons.document_scanner_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.voice,
      title: 'Sesli not',
      description:
          'Yazmakla uğraşma. Konuş, söylediklerin metne dönüşsün ve dersine kaydedilsin.',
      icon: Icons.mic_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.studyTools,
      title: 'Çalışma araçları',
      description:
          'Notlarından bilgi kartları üret, odak zamanlayıcısıyla çalış '
          've haftalık ders programına göz at.',
      icon: Icons.auto_awesome_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.notesTab,
      title: 'Tüm notların',
      description:
          'Notlarını ara, derse göre filtrele, sabitle. '
          'Bir notu açınca özetleme, soru üretme ve paylaşma seçenekleri seni bekler.',
      icon: Icons.sticky_note_2_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.examsTab,
      title: 'Sınavların',
      description:
          'Sınavlarını ekle. Sınav yaklaşınca sana hatırlatma gönderir '
          've günlere bölünmüş bir çalışma planı hazırlarız.',
      icon: Icons.event_note_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.coursesTab,
      title: 'Derslerin',
      description:
          'Derslerini ve hangi günler olduklarını buradan yönet. '
          'Notların bu derslere göre düzenlenir.',
      icon: Icons.menu_book_rounded,
    ),
    AppTourStep(
      targetKey: AppTourTargets.profileTab,
      title: 'Profilin',
      description:
          'Serini, haftalık hedefini ve kazandığın rozetleri takip et. '
          'Tema rengini de buradan değiştirebilir, bu turu yeniden izleyebilirsin.',
      icon: Icons.person_rounded,
    ),
    const AppTourStep(
      title: 'Hazırsın',
      description: 'İlk notunu oluşturmak için Tara\'ya dokun. Kolay gelsin!',
      icon: Icons.rocket_launch_rounded,
    ),
  ];
}
