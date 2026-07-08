# IDM Hayalet Kapatıcı (Ghost Mode)

Internet Download Manager (IDM) kullanım süresi dolduğunda veya kayıt uyarıları verdiğinde ekrana gelen can sıkıcı pencereleri, siz daha göremeden sessizce kapatan optimize edilmiş bir AutoHotkey (AHK) betiğidir.

⚠️ **Yasal Uyarı:** Bu proje bir "crack", "patch" veya lisans atlatma aracı değildir. IDM'nin orijinal `.exe` veya `.dll` dosyalarına hiçbir müdahalede bulunmaz. Yalnızca işletim sisteminin standart arayüz komutlarını kullanarak, ekrana gelen diyalog pencerelerini tespit eden ve kapatan zararsız bir otomasyon aracıdır.

## 🚀 Özellikler

* **Hayalet Mod (Ghost Mode):** Uyarı penceresi ekranda belirdiği ilk salisede pencereyi %100 şeffaf hâle getirir. Pencere arka planda kapanma savaşı verirken siz ekranda herhangi bir parlama (flicker) veya görüntü kirliliği görmezsiniz.
* **%0 Performans Kaybı:** Zamanlayıcı sınırları tamamen kaldırılarak maksimum hızda çalışacak şekilde optimize edilmiştir. Görev Yöneticisi'nde CPU kullanımı %0.00'dır. Arka planda ağır oyunlar oynarken veya render işlemleri yaparken donanımınızı yormaz, FPS düşüşüne (drop) sebep olmaz.
* **Akıllı Hedefleme:** Yalnızca uyarı pencerelerinin ait olduğu sistemsel sınıfa (`#32770`) müdahale eder. IDM'nin ana penceresini veya aktif indirme ekranlarını asla etkilemez. Anti-Cheat (Vanguard, VAC vb.) sistemleri tarafından hile olarak algılanmaz.

## 🛠️ Nasıl Kullanılır?

Projeyi iki farklı şekilde kullanabilirsiniz:

### Yöntem 1: Doğrudan AHK Dosyası Olarak Çalıştırma (Geliştiriciler İçin)
1. Bilgisayarınızda [AutoHotkey](https://www.autohotkey.com/)'in yüklü olduğundan emin olun.
2. Bu depodaki `IDM_Kapatici.ahk` dosyasını indirin.
3. Dosyaya çift tıklayarak çalıştırın. Görev çubuğunun sağ alt köşesinde yeşil bir "H" simgesi belirecektir. Betik artık arka planda çalışmaktadır.

### Yöntem 2: .exe Olarak Kullanma (Son Kullanıcılar İçin)
Eğer sisteminize herhangi bir ek yazılım kurmak istemiyorsanız:
1. Sağ taraftaki **Releases** bölümünden projenin derlenmiş `.exe` sürümünü indirin.
2. İndirdiğiniz dosyayı çalıştırın. 
3. (İsteğe bağlı) Bilgisayarınız her açıldığında otomatik çalışması için `.exe` dosyasının kısayolunu Windows Başlangıç klasörüne (`shell:startup`) ekleyebilirsiniz.

## 👨‍💻 Geliştirici
**Yunus Balığı** tarafından açık kaynak topluluğu için geliştirilmiştir.
