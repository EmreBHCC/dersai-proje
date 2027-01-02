import '../domain/models/legal_document.dart';

abstract final class LegalDocuments {
  static const String contactEmail = 'info@bbclub.space';

  static const LegalDocument privacyPolicy = LegalDocument(
    title: 'Gizlilik Politikası',
    lastUpdated: '2 Ocak 2027',
    introduction:
        'DersAI uygulaması BBCLUB tarafından ücretsiz olarak geliştirilmiştir '
        've olduğu gibi sunulur. DersAI, el yazısı ya da basılı notlarını ve '
        'sesli anlatımlarını düzenli dijital notlara dönüştürmene, bu '
        'notlardan yapay zekayla özet, soru ve bilgi kartı oluşturmana '
        'yardımcı olur.',
    sections: [
      LegalSection(
        heading: 'Topladığımız bilgiler',
        paragraphs: [
          'DersAI\'ı kullanmak için e-posta adresin ve bir şifreyle hesap '
              'oluşturursun. Hesap oluştururken şu bilgileri alırız:',
        ],
        bullets: [
          'Ad soyad',
          'E-posta adresi (giriş için ve kayıtta tek seferlik doğrulama '
              'kodu göndermek için)',
          'Şifre (kimlik doğrulama sağlayıcımız tarafından yalnızca '
              'şifrelenmiş hâliyle saklanır, biz göremeyiz)',
        ],
      ),
      LegalSection(
        heading: 'Hesabında saklanan içerik',
        paragraphs: [
          'Uygulamayı kullandıkça aşağıdaki içerikler, giriş yaptığın her '
              'cihazda erişebilmen için sunucularımızda hesabına bağlı olarak '
              'saklanır:',
        ],
        bullets: [
          'Oluşturduğun, taradığın ya da sesle yazdırdığın notlar; başlıkları, '
              'metinleri ve yapay zeka özetleri',
          'Eklediğin dersler ve sınavlar; ders adları, programları ve sınav '
              'tarihleri',
        ],
      ),
      LegalSection(
        heading: 'Yalnızca cihazında kalan veriler',
        paragraphs: [
          'Aşağıdaki veriler yalnızca cihazında saklanır ve sunucularımıza '
              'gönderilmez:',
        ],
        bullets: [
          'Bilgi kartları ve çalışma ilerlemen',
          'Odak süresi istatistikleri ve haftalık hedeflerin',
          'Tema ve vurgu rengi gibi uygulama tercihlerin',
          'Günlük yapay zeka kullanım sayaçları',
        ],
      ),
      LegalSection(
        heading: 'Not tarama',
        paragraphs: [
          'Kamerayla bir sayfa çektiğinde ya da galeriden fotoğraf seçtiğinde, '
              'fotoğraftaki yazı Google ML Kit ile cihazının üzerinde okunur. '
              'Fotoğrafın kendisi sunucularımıza yüklenmez. Yalnızca okunan '
              'metin, düzenli bir nota dönüştürülmesi için aşağıda anlatılan '
              'yapay zeka hizmetine gönderilir.',
        ],
      ),
      LegalSection(
        heading: 'Sesli notlar',
        paragraphs: [
          'Sesli not aldığında konuşman, cihazının yerleşik konuşma tanıma '
              'hizmetiyle metne çevrilir (çoğu Android cihazda bu hizmeti '
              'Google sağlar). Cihaz ayarlarına bağlı olarak bu hizmet sesini '
              'kendi gizlilik politikasına göre kendi sunucularında işleyebilir. '
              'DersAI ses dosyası kaydetmez ve saklamaz; yalnızca notu '
              'kaydedersen ortaya çıkan metin saklanır.',
        ],
      ),
      LegalSection(
        heading: 'Yapay zeka özellikleri',
        paragraphs: [
          'Taramadan not oluşturma, özetleme, sadeleştirme, soru üretme ya da '
              'bilgi kartı oluşturma gibi yapay zeka özelliklerini '
              'kullandığında ilgili not metni güvenli bir bağlantıyla yapay '
              'zeka sağlayıcımız Groq\'a gönderilir ve sonuç sana döner. '
              'Gönderdiğin içerik yalnızca istediğin sonucu üretmek için '
              'kullanılır. Bu isteklerle adın ya da e-posta adresin '
              'gönderilmez.',
        ],
      ),
      LegalSection(
        heading: 'Üçüncü taraf hizmetler',
        paragraphs: [
          'Uygulama aşağıdaki hizmetleri kullanır. Bu hizmetler verileri kendi '
              'gizlilik politikalarına göre işler:',
        ],
        bullets: [
          'Supabase (kimlik doğrulama ve veritabanı)',
          'Resend (kayıt doğrulama e-postası)',
          'Groq (not metninin yapay zekayla işlenmesi)',
          'Google ML Kit (cihaz üzerinde yazı tanıma)',
          'Cihazının konuşma tanıma hizmeti (sesli notlar)',
        ],
      ),
      LegalSection(
        heading: 'Reklam ve takip',
        paragraphs: [
          'DersAI reklam göstermez, analiz ya da reklam takip araçları '
              'kullanmaz. Verilerini satmayız ve yasal bir zorunluluk olmadıkça '
              'kişisel bilgilerini başka kimseyle paylaşmayız.',
        ],
      ),
      LegalSection(
        heading: 'İzinler',
        bullets: [
          'Kamera: notları, kitapları ya da fotokopileri taramak için.',
          'Fotoğraflar: taranacak hazır bir fotoğrafı seçmek için.',
          'Mikrofon: sesli notlarda konuşmanı metne çevirmek için.',
          'Bildirimler: odak oturumları, sınavlar ve çalışma planları için '
              'cihazında planlanan hatırlatmalar için.',
        ],
        paragraphs: ['Uygulama konumuna ya da rehberine erişmez.'],
      ),
      LegalSection(
        heading: 'Saklama süresi ve hesap silme',
        paragraphs: [
          'Hesabın ve içeriğin, hesabın var olduğu sürece saklanır. Hesabını '
              've ona bağlı tüm verileri istediğin zaman uygulama içinden '
              '(Profil → Hesabı Sil) ya da hesabına bağlı e-posta adresinden '
              '$contactEmail adresine yazarak silebilirsin. Hesabın '
              'silindiğinde hesap bilgilerin, notların, derslerin ve sınavların '
              'sunucularımızdan kalıcı olarak kaldırılır. Yalnızca cihazında '
              'duran veriler uygulama içinden hesap silindiğinde ya da '
              'uygulamayı kaldırdığında silinir.',
        ],
      ),
      LegalSection(
        heading: 'Güvenlik',
        bullets: [
          'Tüm ağ iletişimi güvenli HTTPS bağlantısıyla yapılır.',
          'Şifreler hiçbir zaman düz metin olarak saklanmaz.',
          'Sunucudaki notların, derslerin ve sınavların yalnızca kendi '
              'hesabına açıktır.',
        ],
      ),
      LegalSection(
        heading: 'Çocukların gizliliği',
        paragraphs: [
          'Bu uygulama 13 yaşın altındaki çocuklara yönelik değildir ve bu '
              'yaştaki çocuklardan bilerek kişisel bilgi toplamayız. 13 yaşın '
              'altında bir çocuğun hesap oluşturduğunu düşünüyorsan bize '
              'yaz, hesabı sileriz.',
        ],
      ),
      LegalSection(
        heading: 'Değişiklikler',
        paragraphs: [
          'Bu politikayı zaman zaman güncelleyebiliriz. Değişiklikler bu '
              'sayfada yayımlandığında geçerli olur.',
        ],
      ),
      LegalSection(
        heading: 'İletişim',
        paragraphs: [
          'Sorun ya da önerin için bize $contactEmail adresinden '
              'ulaşabilirsin.',
        ],
      ),
    ],
  );

  static const LegalDocument termsOfUse = LegalDocument(
    title: 'Kullanım Şartları',
    lastUpdated: '2 Ocak 2027',
    introduction:
        'DersAI\'ı kullanarak bu şartları kabul etmiş olursun. Lütfen '
        'uygulamayı kullanmadan önce dikkatlice oku.',
    sections: [
      LegalSection(
        heading: 'Hizmet',
        paragraphs: [
          'DersAI, BBCLUB tarafından ücretsiz sunulan bir çalışma '
              'asistanıdır. Notlarını düzenlemene, yapay zekayla özet, soru ve '
              'bilgi kartı oluşturmana ve derslerini, sınavlarını takip '
              'etmene yardımcı olur. Uygulama olduğu gibi sunulur; '
              'özellikleri zaman içinde değiştirebilir, ekleyebilir ya da '
              'kaldırabiliriz.',
        ],
      ),
      LegalSection(
        heading: 'Hesabın',
        bullets: [
          'Hesap oluştururken doğru bilgiler vermelisin.',
          'Şifrenin güvenliğinden sen sorumlusun; hesabında yapılan '
              'işlemlerden de sen sorumlu olursun.',
          'Uygulamayı kullanmak için en az 13 yaşında olmalısın.',
        ],
      ),
      LegalSection(
        heading: 'İçeriğin',
        paragraphs: [
          'Uygulamaya eklediğin notlar ve diğer içerikler sana aittir. '
              'Bu içerikleri yalnızca sana hizmeti sunmak için, örneğin '
              'saklamak ve istediğin yapay zeka sonuçlarını üretmek için '
              'işleriz. Eklediğin içeriği paylaşma ve kullanma hakkına sahip '
              'olduğundan emin olmalısın.',
        ],
      ),
      LegalSection(
        heading: 'Yapay zeka sonuçları',
        paragraphs: [
          'Yapay zekanın ürettiği özetler, sorular ve bilgi kartları hatalı '
              'ya da eksik olabilir. Bu sonuçları bir çalışma yardımcısı '
              'olarak kullan ve önemli bilgileri ders kaynaklarından kontrol '
              'et. Yapay zeka sonuçlarına dayanarak verilen kararlardan BBCLUB '
              'sorumlu tutulamaz.',
        ],
      ),
      LegalSection(
        heading: 'Kullanım kuralları',
        paragraphs: ['Uygulamayı kullanırken şunları yapmamayı kabul edersin:'],
        bullets: [
          'Yasa dışı, zararlı ya da başkalarının haklarını ihlal eden içerik '
              'eklemek',
          'Uygulamayı ya da sunucularını bozmaya, aşırı yüklemeye veya '
              'yetkisiz erişim sağlamaya çalışmak',
          'Günlük kullanım sınırlarını aşmak için uygulamayı değiştirmek ya '
              'da otomatik araçlar kullanmak',
        ],
      ),
      LegalSection(
        heading: 'Hesabın sona ermesi',
        paragraphs: [
          'Hesabını istediğin zaman Profil → Hesabı Sil bölümünden '
              'silebilirsin. Bu şartları ihlal eden hesapları askıya alma ya '
              'da silme hakkımız saklıdır.',
        ],
      ),
      LegalSection(
        heading: 'Sorumluluğun sınırı',
        paragraphs: [
          'Hizmetin kesintisiz ya da hatasız olacağını garanti etmeyiz. '
              'Önemli notlarının ayrıca bir yedeğini tutmanı öneririz. Yasaların '
              'izin verdiği ölçüde, uygulamanın kullanımından doğan dolaylı '
              'zararlardan BBCLUB sorumlu değildir.',
        ],
      ),
      LegalSection(
        heading: 'Değişiklikler',
        paragraphs: [
          'Bu şartları zaman zaman güncelleyebiliriz. Güncellemeden sonra '
              'uygulamayı kullanmaya devam etmen yeni şartları kabul ettiğin '
              'anlamına gelir.',
        ],
      ),
      LegalSection(
        heading: 'İletişim',
        paragraphs: [
          'Bu şartlarla ilgili sorularını $contactEmail adresine '
              'gönderebilirsin.',
        ],
      ),
    ],
  );
}
