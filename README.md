# Logo Mutabakat

<img width="800" height="408" alt="11" src="https://github.com/user-attachments/assets/9496b60b-9dc5-46ed-b5a4-ac3105eb7230" />


Logo ERP kullanan firmalar için cari hesap mutabakat uygulaması. Cari bakiyeleri Logo veritabanından okur, mutabakat PDF'i oluşturur ve müşterilere **e-posta** veya **WhatsApp** ile gönderir. Müşteri yanıtları (onay / ret) web servis üzerinden toplanır ve uygulamada raporlanır.

## Özellikler

- Logo ERP (MS SQL) cari kartlarından bakiye okuma
- Aylık veya tarih aralığına göre mutabakat, TL / döviz seçeneği
- Firma logolu mutabakat PDF'i (PdfSharp)
- E-posta (SMTP) ve WhatsApp (Twilio) ile toplu gönderim
- Onaylanan, reddedilen ve yanıtsız mutabakat listeleri, Excel / PDF dışa aktarım
- Müşteri telefon ve e-posta bilgilerini Excel'den Logo'ya aktarma
- Hata bildirimi için ayrı e-posta hesabı, yazılım log ekranı

## Gereksinimler

- Windows, .NET Framework 4.8
- Visual Studio 2019 veya üzeri
- DevExpress WinForms **v20.1** (lisanslı kurulum gerekir)
- Logo ERP veritabanına erişim (MS SQL Server)
- Web servis için MS SQL Server veritabanı

## Kurulum

1. Depoyu klonlayın ve `ConsensusProject.sln` dosyasını açın.
2. NuGet paketlerini geri yükleyin (Visual Studio derlemede otomatik yapar).
3. Derleyip çalıştırın.

### Yerel veritabanı (SQLite)

`Database\Settings.db` ilk çalıştırmada otomatik oluşturulur. Şema: [`ConsensusUI/Database/sqlite_schema.sql`](ConsensusUI/Database/sqlite_schema.sql)

Varsayılan kullanıcılar:

| Kullanıcı | Şifre | Yetki |
|---|---|---|
| `admin` | `admin` | Tüm ayarlar |
| `kullanici` | `1234` | Standart kullanım |

> İlk girişten sonra **Kullanıcı Ayarları** ekranından şifreleri değiştirin.

### Web servis veritabanı (MS SQL Server)

Mutabakat yanıtlarının tutulduğu tablolar için [`ConsensusUI/Database/mssql_web_schema.sql`](ConsensusUI/Database/mssql_web_schema.sql) dosyasını web servis veritabanında çalıştırın. Ardından uygulamada **Web Servis Ayarları** ekranından adres ve SQL bağlantı bilgilerini girin.

## İlk ayarlar

`admin` ile giriş yaptıktan sonra sırasıyla:

1. **SQL Bağlantısı**: Logo veritabanı sunucusu
2. **Şirket Ayarları**: Logo firma kodu ve dönem
3. **Web Servis Ayarları**
4. **E-posta Ayarları** ve **Hata Mail Ayarları**
5. **WhatsApp Ayarları** (Twilio Client ID, Token, Messaging Service ID, Template ID)
6. **PDF Ayarları**: firma bilgileri ve logo

## Güvenlik notu

Şifre, token ve bağlantı bilgileri `Settings.db` içinde AES ile şifreli saklanır. `Settings.db` dosyasını paylaşmayın ve depoya eklemeyin (`.gitignore` içinde hariç tutulur). Dağıtım öncesinde `Classes/EncryptionHelper.cs` içindeki anahtarı kendinize özel bir değerle değiştirmeniz önerilir.

## Geliştirici

**Doğukan Koşan** · [dogukankosan.com](https://www.dogukankosan.com)
