Nama : Muhamad Hakim Nizami

Kelas : E

NPM : 2406399485

# Tugas 7

### 1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.

**Widget tree** adalah struktur hierarki di Flutter yang mengorganisasi semua widget untuk membentuk interface pengguna aplikasi. Hubungan parent-child bekerja karena sebuah widget (parent) bisa menampung satu atau lebih widget lain (child) melalui properti suatu child selayaknya paradigma Object Oriented Programming. Widget child kemudian akan membentuk tata letak dan tampilan sesuai dengan konfigurasi yang ditentukan oleh widget parent-nya.

### 2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.

**Scaffold**: Ini adalah _framework_ utama dalam aplikasi. Widget ini menyediakan struktur dasar untuk elemen umum seperti appBar (di atas) dan body (konten utama).

**AppBar**: Bar yang muncul di bagian atas Scaffold, selayaknya navbar pada aplikasi umum. digunakan untuk menampilkan judul 'Adidaru'.

**Column**: Widget ini menyusun daftar widget anaknya (children) secara vertikal (dari atas ke bawah). digunakan beberapa kali untuk menyusun **Row info**, **SizedBox**, dan Center (di **MyHomePage**), atau untuk menyusun Text (di **InfoCard** dan **ItemCard**).

**Row**: Kebalikan dari **Column**. Widget ini menyusun widget anaknya secara horizontal (dari kiri ke kanan). digunakan untuk menampilkan tiga **InfoCard** (NPM, Nama, Kelas) secara berdampingan.

**Center**: Widget layout sederhana yang memposisikan widget childrennya tepat di tengah-tengah ruang yang tersedia.

**GridView**: Widget layout yang menyusun childrennya dalam bentuk grid 2D. **GridView.count** digunakan untuk secara spesifik menentukan bahwa grid harus memiliki 3 kolom (**crossAxisCount: 3**).

### 3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.

**MaterialApp** adalah widget fundamental dalam Flutter yang membungkus seluruh aplikasi untuk menyediakan fungsionalitas dan standar yang diperlukan untuk aplikasi **Material Design** (desain visual yang dibuat oleh Google).

### 4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?

**StatelessWidget**: _StatelessWidget_ adalah widget yang tidak memiliki "State" (keadaan) internal yang dapat berubah. Tampilannya ditentukan secara eksklusif oleh data (konfigurasi) yang diterimanya dari widget parent saat dibuat. Widget ini bersifat immutable (tidak dapat diubah) dan hanya akan di-render ulang (rebuild) jika data input dari parentnya berubah.

**StatefulWidget**: _StatefulWidget_ adalah widget yang memiliki "State" (keadaan) internal yang dapat berubah (mutable) selama runtime. Ia menggunakan objek _State_ terpisah untuk menyimpan data tersebut. Tampilannya dapat diperbarui secara dinamis kapan saja dengan memanggil metode **setState()**, yang memberi sinyal kepada framework untuk menggambar ulang (rebuild) widget dengan data yang baru.

### 5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?

**BuildContext** adalah sebuah handle (pegangan) ke lokasi spesifik sebuah widget di dalam widget tree. Setiap widget yang dibuat memiliki **BuildContext**-nya sendiri. **BuildContext** ini bukan widget itu sendiri, melainkan informasi tentang di mana widget itu berada.

Di dalam metode build, **context** adalah parameter yang diterima dari framework Flutter.

`@override Widget build(BuildContext context) { ... }`

**context** ini digunakan sebagai "kunci" atau "titik awal" untuk mencari data atau layanan menggunakan pola umum **[NamaLayanan].of(context)**. Berikut adalah contoh paling umum penggunaannya di dalam metode build:

### 6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".

**Hot Reload** adalah fitur yang meng-_inject_ file source code yang telah diperbarui ke dalam _Dart Virtual Machine (VM)_ yang sedang berjalan.

**Hot Restart** memuat ulang semua kode untuk aplikasi dan merestart _Dart VM_.

# Tugas 8

### 1. Jelaskan perbedaan antara `Navigator.push()` dan `Navigator.pushReplacement()` pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop (Adidaru) kamu?

- `Navigator.push(route)`: menumpuk halaman baru di atas stack. Tombol back akan kembali ke halaman sebelumnya.
- `Navigator.pushReplacement(route)`: mengganti halaman saat ini dengan halaman baru. Halaman lama dikeluarkan dari stack, tombol back tidak kembali ke halaman lama.

Contoh penggunaan yang sesuai untuk aplikasi Adidaru:

`push()`:

- Di `left_drawer.dart`, saat menekan menu "Home" atau "Tambah Produk", aplikasi menggunakan `Navigator.push()` untuk berpindah halaman. Ini adalah pilihan yang tepat karena pengguna mungkin ingin kembali ke halaman sebelumnya dengan mudah menggunakan tombol kembali.

`pushReplacement()`:

- Di `left_drawer.dart`, saat menekan menu "Lihat Produk", aplikasi menggunakan `Navigator.pushReplacement()`. Ini cocok jika halaman "Lihat Produk" dianggap sebagai salah satu halaman utama, sehingga tumpukan navigasi tetap bersih dan tidak menumpuk halaman yang sama berulang kali.
- Skenario lain adalah setelah **login berhasil**, pengguna diarahkan ke halaman utama, dan tidak seharusnya bisa kembali ke halaman login dengan menekan tombol kembali.

### 2. Bagaimana kamu memanfaatkan hierarchy widget seperti `Scaffold`, `AppBar`, dan `Drawer` untuk membangun struktur halaman yang konsisten di seluruh aplikasi?

- Buat widget layout dasar yang membungkus Scaffold agar AppBar dan Drawer konsisten.
- Tiap halaman tinggal menyuplai title dan body.

Contoh Scaffold yang reusable:

```dart
class AppScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  const AppScaffold({super.key, required this.title, required this.body, this.actions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: const LeftDrawer(), // menu global
      body: SafeArea(child: body),
    );
  }
}

// Pemakaian di halaman:
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Football Shop',
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: /* konten home */,
      ),
    );
  }
}
```

### 3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti `Padding`, `SingleChildScrollView`, dan `ListView` saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.

`Padding`

- Memberi ruang napas antar elemen serta keterbacaan & aksesibilitas lebih baik.
- Mencegah widget yang "nempel" ke tepi layar.

`SingleChildScrollView`

- Mengatasi overflow saat keyboard muncul atau di layar kecil.
- Cocok untuk form pendek-sedang yang tidak butuh item builder.

`ListView`

- Scroll efisien untuk list field yang bisa panjang/berdinamis.
- Mendukung separatorBuilder / ListView.separated untuk jarak konsisten

Contoh penggunaan pada `add_product.dart`:

```dart
    ...

body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Thumbnail ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "URL Thumbnail (opsional)",
                    labelText: "URL Thumbnail",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _thumbnail = value!;
                    });
                  },
                ),
              ),

              // === Name ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Nama Produk",
                    labelText: "Nama Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _name = value!;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Nama produk tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Price ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Harga Produk",
                    labelText: "Harga Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _price = int.tryParse(value!) ?? 0;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Harga produk tidak boleh kosong!";
                    }
                    final int? price = int.tryParse(value);
                    if (price == null) {
                      return "Masukkan angka yang valid!";
                    }
                    if (price < 0) {
                      return "Harga produk tidak boleh negatif!";
                    }
                    return null;
                  },
                ),
              ),

              // === Description ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Deskripsi Produk",
                    labelText: "Deskripsi Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _description = value!;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Deskripsi produk tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Category ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Kategori",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  value: _category,
                  items: _categories
                      .map(
                        (cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat[0].toUpperCase() + cat.substring(1)),
                        ),
                      )
                      .toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _category = newValue!;
                    });
                  },
                ),
              ),

    ...
```

.

### 4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop (Adidaru) memiliki identitas visual yang konsisten dengan brand toko?

- Tentukan palet brand: misal

  - Primary: #0B57D0 (biru Adidaru)
  - Secondary: #00A67E (aksen hijau)
  - Neutral/dark: #1B1B1F
  - Error: #BA1A1A

- Terapkan di `ThemeData` / `ColorScheme` aplikasi. Ini adalah contoh konkret dari `main.dart`:

```dart
// In main.dart
MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.green,
        ).copyWith(secondary: Colors.greenAccent[400]),
      ),
      home: MyHomePage(),
    );
```

- Konsistenkan komponen: `AppBarTheme`, `InputDecorationTheme`, `ButtonTheme`/`FilledButtonTheme`, `CardTheme`.
- Gunakan `Theme.of(context)` agar semua halaman otomatis mengikuti.

# Tugas 9

### 1. Jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan `Map<String, dynamic>` tanpa model (terkait validasi tipe, null-safety, maintainability)?

Membuat model Dart memberikan struktur dan keamanan tipe (_type-safety_) pada data JSON yang diterima. Tanpa model, kita hanya bekerja dengan `Map<String, dynamic>` yang rentan terhadap kesalahan.

- **Validasi Tipe**: Dengan model, Dart akan memastikan tipe data sesuai saat kompilasi (misalnya, `int` tidak akan tertukar dengan `String`). Jika hanya menggunakan `Map`, kesalahan tipe baru akan ketahuan saat _runtime_ dan bisa menyebabkan aplikasi _crash_.
- **Null-Safety**: Model memungkinkan kita mendefinisikan dengan jelas field mana yang boleh `null` dan mana yang tidak. Ini mencegah kesalahan `NullPointerException` yang sering terjadi jika kita lupa memeriksa apakah sebuah _key_ ada di dalam `Map`.
- **Maintainability**: Kode menjadi lebih mudah dibaca, dipelihara, dan di-refactor. Mengakses `product.name` jauh lebih jelas daripada `data['name']`. Jika ada perubahan pada struktur JSON, kita hanya perlu mengubah model, dan Dart akan menunjukkan semua bagian kode yang perlu disesuaikan.

### 2. Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.

- **`http` package**: Ini adalah pustaka dasar untuk melakukan komunikasi jaringan di Flutter, seperti mengirim permintaan `GET`, `POST`, dan lainnya ke server. `http` adalah fondasi untuk semua interaksi dengan API.
- **`CookieRequest`**: Ini adalah kelas _wrapper_ yang dibangun di atas `http` untuk mengelola _cookie_ secara otomatis. Peran utamanya adalah menyimpan _cookie_ sesi yang diterima dari server (misalnya, setelah login) dan melampirkannya kembali pada setiap permintaan berikutnya. Tanpa ini, setiap permintaan akan dianggap sebagai pengguna anonim karena server tidak dapat mengidentifikasi sesi login.

### 3. Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter.

_Instance_ `CookieRequest` harus dibagikan ke seluruh komponen aplikasi untuk menjaga konsistensi sesi autentikasi. Objek inilah yang menyimpan "kunci" (cookie) sesi setelah pengguna berhasil login. Jika setiap halaman membuat _instance_ `CookieRequest`-nya sendiri, maka hanya halaman login yang akan terautentikasi, sementara halaman lain tidak akan dikenali oleh server. Dengan membagikan satu _instance_ yang sama (misalnya, menggunakan `Provider`), semua bagian aplikasi dapat melakukan permintaan ke server sebagai pengguna yang sudah login.

### 4. Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?

- **`10.0.2.2` di `ALLOWED_HOSTS`**: Alamat IP `10.0.2.2` adalah alamat khusus yang digunakan oleh emulator Android untuk merujuk ke `localhost` (127.0.0.1) dari mesin _host_ (komputer kita). Ini diperlukan agar aplikasi Flutter yang berjalan di emulator dapat menemukan server Django yang berjalan di komputer.
- **CORS (`Cross-Origin Resource Sharing`)**: Pengaturan ini wajib diaktifkan di Django agar server mengizinkan permintaan yang datang dari "origin" (domain/alamat) yang berbeda, dalam hal ini dari aplikasi Flutter. Tanpa ini, _browser_ atau aplikasi akan memblokir permintaan karena alasan keamanan.
- **`SameSite` Cookie**: Atribut `SameSite='None'` pada _cookie_ diperlukan agar _cookie_ dapat dikirimkan dalam permintaan lintas-situs (seperti dari Flutter ke Django). Ini penting untuk menjaga sesi login tetap aktif.
- **Izin Internet di Android**: Aplikasi Android secara _default_ tidak diizinkan mengakses internet. Izin `android.permission.INTERNET` harus ditambahkan di `AndroidManifest.xml` agar aplikasi Flutter bisa melakukan panggilan jaringan ke server Django.

Jika salah satu konfigurasi ini tidak benar, aplikasi akan gagal berkomunikasi dengan server, yang menyebabkan fitur seperti login, register, dan pengambilan data tidak akan berfungsi sama sekali.

### 5. Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.

1.  **Input Pengguna**: Pengguna mengisi _form_ tambah produk di aplikasi Flutter. Data seperti nama, harga, dan deskripsi disimpan dalam _state_ halaman.
2.  **Validasi**: Saat tombol "Simpan" ditekan, Flutter memvalidasi input (misalnya, harga tidak boleh kosong dan harus angka).
3.  **Serialisasi Data**: Data dari _form_ diubah menjadi format JSON (sebuah `Map<String, String>`).
4.  **Permintaan HTTP POST**: Menggunakan `CookieRequest`, aplikasi mengirimkan data JSON tersebut ke _endpoint_ API Django (misalnya, `/create-flutter/`) melalui permintaan `POST`. _Cookie_ sesi ikut terkirim dalam _header_ untuk autentikasi.
5.  **Proses di Django**: Django menerima data, memvalidasinya, dan membuat objek produk baru untuk disimpan di _database_.
6.  **Respon dari Django**: Django mengirimkan respon JSON yang berisi status keberhasilan (misalnya, `{"status": "success"}`).
7.  **Tampilan di Flutter**: Flutter menerima respon, menampilkan notifikasi (_snackbar_) bahwa produk berhasil disimpan, lalu mengarahkan pengguna kembali ke halaman daftar produk. Data produk yang baru ditambahkan akan muncul setelah halaman tersebut me-_refresh_ datanya dari server.

### 6. Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.

1.  **Input Login/Register**: Pengguna memasukkan _username_ dan _password_ di halaman login atau register pada aplikasi Flutter.
2.  **Kirim ke Django**: Data dikirim sebagai JSON melalui permintaan `POST` ke _endpoint_ Django yang sesuai (`/login/` atau `/register/`).
3.  **Proses Autentikasi di Django**:
    - Untuk **login**, Django memeriksa apakah _username_ dan _password_ cocok dengan data di _database_. Jika cocok, Django akan membuat sesi baru untuk pengguna tersebut.
    - Untuk **register**, Django membuat akun pengguna baru jika _username_ belum ada dan _password_ valid.
4.  **Django Mengirim Cookie**: Setelah login atau register berhasil, Django mengirimkan respon JSON berisi status sukses dan menyertakan `Set-Cookie` di _header_ respon. _Cookie_ ini berisi `sessionid`.
5.  **Simpan Cookie di Flutter**: `CookieRequest` secara otomatis menangkap dan menyimpan `sessionid` dari respon tersebut.
6.  **Navigasi ke Menu**: Flutter memeriksa status sukses dari respon JSON. Jika berhasil, aplikasi akan mengarahkan pengguna ke halaman menu utama (`MyHomePage`).
7.  **Permintaan Terautentikasi**: Sejak saat itu, setiap permintaan yang dibuat menggunakan _instance_ `CookieRequest` yang sama akan secara otomatis menyertakan `sessionid`, sehingga Django mengenali pengguna sebagai yang sudah login.
8.  **Logout**: Saat pengguna menekan tombol logout, Flutter mengirim permintaan ke _endpoint_ `/logout/`. Django akan menghapus sesi pengguna dari _database_-nya, membuat `sessionid` yang disimpan di Flutter tidak valid lagi. Flutter kemudian mengarahkan pengguna kembali ke halaman login.

### 7. Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).

1.  **Struktur Proyek**: Pertama, saya merapikan struktur proyek dengan membuat direktori untuk `screens`, `widgets`, dan `models` agar kode lebih terorganisir.
2.  **Model Produk**: Saya membuat file `product.dart` yang berisi kelas `Product`. Kelas ini memiliki _factory constructor_ `fromJson` untuk mengubah data JSON dari Django menjadi objek Dart yang _type-safe_.
3.  **Konektivitas Awal**: Saya menambahkan _package_ `http` dan `provider` ke `pubspec.yaml`. Kemudian, saya membuat kelas `CookieRequest` untuk mengelola sesi dan menyediakannya ke seluruh aplikasi menggunakan `ChangeNotifierProvider` di `main.dart`.
4.  **Halaman Login & Register**: Saya membuat UI untuk halaman login dan register. Logika untuk mengirim data ke Django saya letakkan di dalam _event handler_ tombol (`onPressed`). Saya pastikan untuk menggunakan `CookieRequest` yang didapat dari `Provider` untuk melakukan permintaan `POST`.
5.  **Halaman Daftar Produk**: Saya membuat halaman `ProductListPage` yang melakukan permintaan `GET` ke Django untuk mengambil daftar produk. Data JSON yang diterima diubah menjadi `List<Product>` menggunakan model yang sudah dibuat, lalu ditampilkan menggunakan `FutureBuilder` dan `ListView.builder`.
6.  **Form Tambah Produk**: Saya membuat halaman `AddProductPage` dengan sebuah `Form` dan beberapa `TextFormField`. Saat tombol "Simpan" ditekan, data dari _form_ dikirim sebagai `POST` request ke _endpoint_ Django. Setelah berhasil, saya menampilkan `SnackBar` dan kembali ke halaman sebelumnya.
7.  **Drawer dan Navigasi**: Saya membuat `LeftDrawer` sebagai _widget_ terpisah yang berisi menu navigasi, termasuk tombol "Logout". Tombol logout ini memanggil fungsi yang mengirim permintaan ke _endpoint_ logout di Django dan kemudian mengarahkan pengguna kembali ke halaman login.
8.  **Detail Produk**: Terakhir, saya membuat halaman `ProductDetailPage` yang menerima objek `Product` dan menampilkannya secara detail. Ini memastikan data yang ditampilkan konsisten karena berasal dari model yang sama.
