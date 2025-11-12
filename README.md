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
