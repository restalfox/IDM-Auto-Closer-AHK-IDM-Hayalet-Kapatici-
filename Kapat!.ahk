; ==============================================================================
; IDM HAYALET KAPATICI (GHOST MODE)
; ==============================================================================
; Geliştirici: Yunus Balığı
; Açıklama: IDM'nin can sıkıcı uyarı ve kayıt pencerelerini ekranda belirdiği an,
; siz daha göremeden (şeffaf yaparak) arka planda sessizce tespit eder ve kapatır.
; İşlemciyi yormaz, oyunlarda FPS düşürmez (%0 CPU kullanımı ile çalışır).
; ==============================================================================

#NoEnv
#Persistent
#SingleInstance, Force
SetTitleMatchMode, 2
DetectHiddenText, On
DetectHiddenWindows, Off 
SetBatchLines, -1 ; Hız Sınırını Kaldır: Betiğin maksimum hızda, bekleme yapmadan çalışmasını sağlar.

; ------------------------------------------------------------------------------
; ZAMANLAYICI (MOTOR) KISMI
; ------------------------------------------------------------------------------
; 50 milisaniyede bir (saniyede 20 defa) arka planda sessizce etrafı kolaçan eder.
; İşlemcinizi (CPU) kesinlikle yormaz, arka planda çalıştığını hissetmezsiniz bile.
SetTimer, Kapatici, 50
return

; ------------------------------------------------------------------------------
; KAPATICI SİSTEMİN ANA MERKEZİ
; ------------------------------------------------------------------------------
Kapatici:
; Sistemdeki tüm IDM (IDMan.exe) pencerelerinin listesini al
WinGet, Pencereler, List, ahk_exe IDMan.exe

Loop, %Pencereler%
{
    PencereID := Pencereler%A_Index%
    
    WinGetClass, Sinif, ahk_id %PencereID%
    
    ; GÜVENLİK KALKANI: Sadece küçük uyarı kutularına (diyaloglara) odaklan.
    ; IDM'nin ana penceresini veya indirme ekranlarını yanlışlıkla kapatmamak için atla.
    if (Sinif = "TMainForm" or Sinif != "#32770")
    {
        continue
    }
    
    ; Pencerenin başlığını ve içindeki yazıları oku
    WinGetTitle, Baslik, ahk_id %PencereID%
    WinGetText, PencereMetni, ahk_id %PencereID%
    
    HedefMi := false
    FormPenceresiMi := false
    
    ; HEDEF TESPİT SİSTEMİ
    ; Aşağıdaki 4 durumdan biri eşleşirse, o pencere yok edilmesi gereken hedefimizdir.

    ; DURUM 1: Sahte Kayıt Penceresi (Sürekli veri girmemizi isteyen inatçı form)
    if InStr(Baslik, "Kay") or InStr(PencereMetni, "Seri numara") or InStr(Baslik, "Registration") or InStr(PencereMetni, "Serial number")
    {
        HedefMi := true
        FormPenceresiMi := true
    }
    ; DURUM 2: "Deneme süresi bitti" diyen İngilizce uyarı ekranı
    else if InStr(PencereMetni, "Trial period is over")
    {
        HedefMi := true
    }
    ; DURUM 3: "Kullanmak için şu kadar gününüz kaldı" diyen gizli metinli uyarı
    else if InStr(Baslik, "Internet Download Manager") and InStr(PencereMetni, "&Evet")
    {
        HedefMi := true
        FormPenceresiMi := true ; Bu pencere inatçı olduğu için sert kapatma listesine eklendi
    }
    ; DURUM 4: Başlığı ve metni tamamen boş olan, aniden çıkan satın alma HTML ekranı
    else if (Baslik = "" and PencereMetni = "")
    {
        HedefMi := true
    }
    
    ; İMHA PROTOKOLÜ: HEDEF BULUNDU!
    if (HedefMi)
    {
        ; HAYALET MODU AKTİF
        ; Pencereyi yakaladığımız o ilk salisede tamamen görünmez (%100 şeffaf) yapıyoruz.
        ; Pencere arka planda kapanma savaşı verirken siz ekranda hiçbir parlama görmezsiniz.
        WinSet, Transparent, 0, ahk_id %PencereID%
        
        ; İnatçı pencereler (Kayıt formları vb.) için kademeli ve kesin kapatma vuruşları
        if (FormPenceresiMi)
        {
            PostMessage, 0x0112, 0xF060, 0, , ahk_id %PencereID% ; Sistemsel Alt+F4 vuruşu
            WinClose, ahk_id %PencereID% ; Standart kapatma komutu
            WinKill, ahk_id %PencereID%  ; Hiçbiri işe yaramazsa pencereyi zorla yok etme komutu
        }
        ; Standart uyarı pencereleri için normal kapatma sinyali
        else
        {
            PostMessage, 0x0010, 0, 0, , ahk_id %PencereID% 
        }
    }
}
return