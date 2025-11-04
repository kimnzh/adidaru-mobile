## Tugas 7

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
