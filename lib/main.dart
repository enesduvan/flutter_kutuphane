// 1. Kütüphane İçe Aktarma: Flutter'ın Material Design bileşenlerini (renkler, butonlar, boşluklar) kullanmamızı sağlar.
import 'package:flutter/material.dart';

// 2. Ana Giriş Fonksiyonu: Uygulamanın çalışmaya başladığı ilk noktadır.
void main() {
  // runApp: MyApp sınıfını ekranın kök widget'ı olarak sisteme tanıtır ve çizmeye başlar.
  runApp(const MyApp());
}

// 3. Kök Widget (MyApp): Uygulamanın genel ayarlarının (tema, başlık) yapıldığı yerdir.
class MyApp extends StatelessWidget {
  // Constructor: Widget'ın benzersiz kimliğini bir üst sınıfa (StatelessWidget) iletir.
  const MyApp({super.key});

  // build: Arayüzün nasıl görüneceğini belirleyen ana çizim metodudur.
  @override
  Widget build(BuildContext context) {
    // MaterialApp: Navigasyon, tema desteği ve uygulama iskeletini sağlayan ana çatıdır.
    return MaterialApp(
      // Debug Bandı: Ekranın sağ üstündeki kırmızı "Debug" yazısını gizler.
      debugShowCheckedModeBanner: false,
      // Uygulama Başlığı: İşletim sistemi düzeyinde görünen isim.
      title: '6. Hafta: Asenkron Listeleme',
      // Tema Ayarları: Uygulamanın genel renk paleti burada tanımlanır.
      theme: ThemeData(
        // Uygulamanın ana renk tonunu mavi (blue) olarak belirler.
        primarySwatch: Colors.blue,
        // Material 3: Modern Android tasarım dilini aktif hale getirir.
        useMaterial3: true,
      ),
      // Home: Uygulama açıldığında ekranda görülecek olan ilk sayfayı belirler.
      home: const GorevListesiSayfasi(),
    );
  }
}

// 4. Ana Sayfa (StatefulWidget): Dinamik veri değişimi ve initState kullanımı için bu tip seçilmiştir.
class GorevListesiSayfasi extends StatefulWidget {
  // Sınıf kurucu metodu.
  const GorevListesiSayfasi({super.key});

  // createState: Bu widget'ın durumunu (State) yönetecek olan sınıfı sisteme bağlar.
  @override
  State<GorevListesiSayfasi> createState() => _GorevListesiSayfasiState();
}

// 5. Sayfanın Durum Sınıfı: Değişkenler ve mantıksal işlemler burada tutulur.
class _GorevListesiSayfasiState extends State<GorevListesiSayfasi> {
  // late: Değişkenin tipi belli ama değeri 'initState' içinde birazdan atanacak demektir.
  // Future: İçinde gelecekte tamamlanacak (biraz bekletecek) bir veri taşıyan özel bir objedir.
  late Future<List<Map<String, String>>> _gorevlerFuture;

  // initState: Sayfa belleğe ilk yüklendiğinde (henüz çizilmeden) çalışan özel metod.
  @override
  void initState() {
    super.initState(); // Üst sınıfın initState metodunu çalıştırır.
    // Veri çekme işlemini burada 1 kez başlatıyoruz.
    // Optimizasyon: Eğer bunu builder içinde yaparsak, ekran her yenilendiğinde (SnackBar gibi) veri tekrar yüklenir.
    _gorevlerFuture = gorevleriGetir();
  }

  // asenkron fonksiyon: Veritabanı veya internetten veri geliyormuş gibi simülasyon yapar.
  // async: Bu fonksiyonun içinde bekleme (await) yapılabileceğini Flutter'a bildirir.
  Future<List<Map<String, String>>> gorevleriGetir() async {
    // await: Arka planda 3 saniye beklerken uygulamanın donmasını (kilitlenmesini) engeller.
    await Future.delayed(const Duration(seconds: 3));

    // 2 saniye bekledikten sonra döndürülen temsilî veri listesi (Veritabanı yanıtı gibi).
    return [
      {"baslik": "Nutuk", "Yazar": "Mustafa Kemal Atatürk"},
      {"baslik": "Çalıkuşu", "Yazar": "Reşat Nuri Güntekin"},
      {"baslik": "Dokuzuncu harbiye koğuşu", "Yazar": "Peyami Safa"},
      {"baslik": "Şeker Portakalı", "Yazar": "José Mauro de Vasconcelos"},
      {"baslik": "Simyacı", "Yazar": "Paulo Coelho"},
      {"baslik": "Suç ve Ceza", "Yazar": "Dostoyevski"},
    ];
  }

  // 6. Arayüz İnşası (build): Ekranda neyin nerede duracağını belirlediğimiz yer.
  @override
  Widget build(BuildContext context) {
    // Scaffold: Mobil sayfa iskeletini (Başlık çubuğu + içerik alanı) sağlar.
    return Scaffold(
      // AppBar: Sayfanın en üstündeki başlık kısmıdır.
      appBar: AppBar(
        // Başlık metni widget'ı.
        title: const Text("Kütüphane Yönetim Sistemi"),
        // Başlığı ekranın yatayda tam ortasına hizalar.
        centerTitle: true,
        // AppBar'ın arka plan rengini tema renklerinden açık mavi yapar.
        backgroundColor: Colors.red[400],
      ),
      // body: Sayfanın ana içerik alanıdır.
      body: Padding(
        // İçeriği tüm kenarlardan 8 birim (pixel) içeriye doğru iter.
        padding: const EdgeInsets.all(8.0),
        // FutureBuilder: Bekleme yapan (Future) bir işlemin durumuna göre (yükleniyor/geldi) arayüz çizer.
        child: FutureBuilder<List<Map<String, String>>>(
          // Gelecek olan veriyi dinleyen değişkenimiz (initState'de başlattığımız).
          future: _gorevlerFuture,
          // builder: İşlemin o anki durumu her değiştiğinde bu fonksiyon tekrar çalışır.
          builder: (context, snapshot) {
            // DURUM 1: Veri yolda, işlem devam ediyor (Waiting).
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                // İçeriği ekranın merkezine alır.
                child: Column(
                  // Alt alta bileşenler dizmek için Column kullanılır.
                  mainAxisAlignment:
                      MainAxisAlignment.center, // Dikeyde merkezler.
                  children: [
                    // CircularProgressIndicator: Dönen mavi yükleme simgesidir.
                    CircularProgressIndicator(),
                    // SizedBox: Araya 15 birimlik görünmez bir dikey boşluk (mesafe) koyar.
                    SizedBox(height: 15),
                    // Kullanıcıyı bilgilendiren metin.P
                    Text("Kitaplar Getiriliyor, Lütfen Bekleyin..."),
                  ],
                ),
              );
            }
            // DURUM 2: İşlem sırasında (internet yoksa vb.) bir hata oluşursa.
            else if (snapshot.hasError) {
              return const Center(
                child: Text("Hata: Veriler yüklenirken bir sorun oluştu."),
              );
            }
            // DURUM 3: Veri başarıyla geldiyse (Success).
            else if (snapshot.hasData) {
              // ListView.builder: Listeyi dinamik olarak ve sadece görünen kısmını çizerek oluşturur.
              return ListView.builder(
                // Listedeki toplam eleman sayısı (Veriden gelen listenin uzunluğu).
                itemCount: snapshot.data!.length,
                // itemBuilder: Her bir liste satırı (index) için tasarımın yapıldığı döngüdür.
                itemBuilder: (context, index) {
                  // O anki satırın (sıradaki) verisini bir değişkene alıyoruz.
                  var gorev = snapshot.data![index];

                  // Card: Her satır elemanına gölgeli ve şık bir kutu görünümü kazandırır.
                  return Card(
                    // Gölgenin ne kadar derin olacağını belirler (Z ekseni).
                    elevation: 3,
                    // Kartlar arasındaki dikey mesafe (Dış boşluk).
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    // ListTile: Liste elemanları için hazır (ikon + başlık + alt yazı) tasarımdır.
                    child: ListTile(
                      // leading: Satırın en solundaki dairesel bileşen (Sıra numarası).
                      leading: CircleAvatar(child: Text("K${index + 1}")),
                      // title: Satırın ana metni (Kalın stil verilmiş görev başlığı).
                      title: Text(
                        gorev["baslik"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // subtitle: Ana başlığın altına eklenen kategori bilgisi.
                      subtitle: Text("Yazar: ${gorev["Yazar"]}"),
                      // trailing: Satırın en sağındaki 'sağa doğru ok' ikonu.
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.blue,
                      ),
                      // onTap: Bir satıra dokunulduğunda ne yapılacağını tanımlarız.
                      onTap: () {
                        // ScaffoldMessenger: Ekranın altında SnackBar göstermeyi yönetir.
                        // removeCurrentSnackBar(): Varsa ekrandaki eski bildirimi anında siler (Hız sağlar).
                        ScaffoldMessenger.of(context).removeCurrentSnackBar();

                        // Ekranın altında kısa süreli bir mesaj kutusu açar.
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            // Bildirim mesajı içeriği.
                            content: Text("${gorev["baslik"]} seçildi."),
                            // Bildirimin ekranda ne kadar süre (milisaniye) kalacağı.
                            duration: const Duration(milliseconds: 500),
                            // Bildirimin arka plan rengini koyu mavi yapar.
                            backgroundColor: Colors.blue[800],
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            }
            // DURUM 4: Veri boşsa veya hiçbir duruma girmezse gösterilecek son çare.
            else {
              return const Center(child: Text("Henüz bir görev bulunmuyor."));
            }
          },
        ),
      ),
    );
  }

  // Asenkron: Uygulama donmaz
}
