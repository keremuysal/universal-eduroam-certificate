# universal-eduroam-certificate

**Evrensel eduroam Sertifikası / Profili** — **Universal eduroam Certificate / Wi-Fi Profile**

> **Türkçe** | [English](#english)

Üniversitenizin yayınladığı `eduroam` sertifikası/profili çalışmıyorsa, süresi dolduysa ya da farklı üniversite kampüslerinde kendi kurumsal e-posta adresinizle bağlanamıyorsanız kullanabileceğiniz **evrensel eduroam sertifikası (bağlantı profili)**.

---

## Neden Çalışır?

Birçok üniversitenin kendi sitesinde paylaştığı `.mobileconfig` veya kurulum profilleri ya:
- Süresi dolmuş / güncellenmemiş kök sertifika (CA) barındırır,
- Eski TLS (`1.0`) sürümüne kilitlidir,
- Ya da yalnızca o üniversitenin alan adına (`@xxx.edu.tr`) kısıtlıdır.

Bu repodaki evrensel Apple profili:
- **Çift protokol destekler (`EAP-TTLS/PAP` + `PEAP/MSCHAPv2`):** Hem FreeRADIUS/LDAP kullanan üniversitelerde (Türkiye ve Avrupa'nın büyük kısmı) hem de Microsoft AD/NPS kullanan üniversitelerde çalışır.
- **Modern TLS (`1.0` – `1.3`) aralığı kullanır:** Yeni nesil TLS 1.2/1.3 zorunlu sunucularda da, eski sunucularda da bağlanır.
- **Alan adı veya dış kimlik (`OuterIdentity`) kilidi içermez:** Hangi üniversitenin mailini girerseniz doğrudan o üniversitenin RADIUS sunucusuna yönlenir.

---

## Hızlı Kurulum

### iPhone / iPad (iOS / iPadOS) & macOS
1. Varsa eski `eduroam` profillerini silin:
   - **iOS:** *Ayarlar > Genel > VPN ve Aygıt Yönetimi*
   - **macOS:** *Sistem Ayarları > Gizlilik ve Güvenlik > Profiller*
2. **Safari** ile doğrudan indirin:
   - 👉 **[eduroam-universal.mobileconfig (Ana Profil — Önerilen)](https://raw.githubusercontent.com/keremuysal/universal-eduroam-certificate/main/profiles/apple/eduroam-universal.mobileconfig)**
   - *(Üniversiteniz TTLS içinde PAP yerine MSCHAPv2 kullanıyorsa: [eduroam-ttls-mschapv2.mobileconfig](https://raw.githubusercontent.com/keremuysal/universal-eduroam-certificate/main/profiles/apple/eduroam-ttls-mschapv2.mobileconfig))*
3. *Ayarlar > Profil İndirildi* bölümünden **Yükle** deyin.
4. Wi-Fi listesinden `eduroam` ağına dokunun, kendi üniversite e-postanızı ve şifrenizi girin. İlk bağlantıda çıkan sertifika ekranında **Güven (Trust)** deyin.

### Windows 10 / 11
1. `profiles/windows/` klasöründeki dosyaları indirin ve **`install-windows.bat`** dosyasını çalıştırın.
   - Ya da PowerShell / CMD ile doğrudan ekleyin:
     ```powershell
     # Türkiye ve Avrupa'daki çoğu üniversite (EAP-TTLS / PAP):
     netsh wlan add profile filename="eduroam-ttls-pap.xml"

     # Microsoft AD / PEAP kullanan üniversiteler (PEAP / MSCHAPv2):
     netsh wlan add profile filename="eduroam-peap.xml"
     ```
2. Wi-Fi listesinden `eduroam`'a tıklayıp üniversite e-postanız ve şifrenizle giriş yapın.

### Android (Profil Gerekmez)
Wi-Fi listesinden `eduroam` ağına dokunun ve aşağıdaki ayarları seçin:
- **EAP yöntemi:** `TTLS` *(bağlanmazsa `PEAP`)*
- **Aşama 2 kimlik doğrulaması:** `PAP` *(PEAP seçtiyseniz `MSCHAPV2`)*
- **CA sertifikası:** `Sistem sertifikalarını kullan` *(bağlanmazsa `Doğrulama` / `Do not validate`)*
- **Alan adı (Domain):** Kendi üniversitenizin alan adı (ör. `btu.edu.tr`, `ku.edu.tr`)
- **Kimlik:** Tam üniversite e-postanız | **Anonim kimlik:** Boş bırakın.

---

## Uyumluluk
- **Çalışır (~%90–95):** Kullanıcı adı + şifre ile giriş kabul eden tüm üniversitelerde (`EAP-TTLS/PAP`, `EAP-TTLS/MSCHAPv2`, `PEAP/MSCHAPv2`) ve **dünyadaki tüm eduroam kampüslerinde** (misafir olarak gidilen tüm ülkeler dahil).
- **İstisnalar (~%5–10):** Şifreyle girişi tamamen kapatıp yalnızca kişiye özel istemci sertifikası (`EAP-TLS` / `.p12`) isteyen veya sabit `anonymous@uni.edu` dış kimliği zorunlu tutan üniversitelerin *kendi hesapları* için üniversitenin kişisel sertifikası gerekir.

## Güvenlik Notu
Bu profiller tüm üniversitelerle çalışabilmesi için sabit bir sunucu alan adı kilidi (`TLSTrustedServerNames`) içermez. İlk bağlantıda karşınıza çıkan sertifika onay ekranında **sunucu adının kendi üniversitenizin alan adını içerdiğini** (ör. `radius.universite.edu.tr`) gözle doğrulayıp **Güven (Trust)** demeniz önerilir.

---

<a id="english"></a>

## English

Universal **eduroam** Wi-Fi configuration profiles for students and researchers whose university's official eduroam installer/profile is broken, outdated, or locked to a single domain.

### What's Inside
- **Apple (iOS / iPadOS / macOS):**
  - **[eduroam-universal.mobileconfig](https://raw.githubusercontent.com/keremuysal/universal-eduroam-certificate/main/profiles/apple/eduroam-universal.mobileconfig)** — Supports both **EAP-TTLS (PAP)** and **PEAP (MSCHAPv2)** over **TLS 1.0–1.3** with no domain/realm lock.
  - **[eduroam-ttls-mschapv2.mobileconfig](https://raw.githubusercontent.com/keremuysal/universal-eduroam-certificate/main/profiles/apple/eduroam-ttls-mschapv2.mobileconfig)** — Fallback for universities using EAP-TTLS with MSCHAPv2.
- **Windows 10 / 11:**
  - `profiles/windows/eduroam-ttls-pap.xml` & `profiles/windows/eduroam-peap.xml` + 1-click `install-windows.bat`.

### Compatibility
- **Works (~90–95%):** All universities using username/password authentication (`EAP-TTLS/PAP`, `EAP-TTLS/MSCHAPv2`, `PEAP/MSCHAPv2`) and **every eduroam campus worldwide** when roaming.
- **Exceptions (~5–10%):** Home accounts at institutions that disable password login and strictly require per-user client certificates (`EAP-TLS` / `.p12`) or enforce a fixed `anonymous@uni.edu` outer identity.

### Security Note
Because these profiles are universal and do not pin a specific `TLSTrustedServerNames` or Root CA, your OS will prompt you to trust your home university's RADIUS certificate on first connection. Visually verify that the server hostname belongs to your home institution before tapping **Trust**.
