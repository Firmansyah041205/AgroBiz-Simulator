<<<<<<< HEAD
# AgroBiz Simulator - Feasibility Calculator

**Developer**: Firmansyah  
**Case Study**: Penyulingan Minyak Atsiri (Essential Oil Distillery)  

![App Screenshot](assets/screenshot_mockup.png)
*(Note: Screenshot will appear here after running the app)*

## 1. Project Description
AgroBiz Simulator adalah aplikasi "Kalkulator Cerdas" berbasis Flutter yang dirancang untuk membantu calon pengusaha agroindustri melakukan simulasi kelayakan bisnis secara instan. 

Aplikasi ini berfokus pada studi kasus **Penyulingan Minyak Atsiri**, di mana pengguna dapat memasukkan estimasi biaya investasi (CAPEX), biaya operasional (OPEX), dan target penjualan untuk melihat apakah usaha tersebut layak dijalankan.

### Fitur Utama
- **Real-time Calculation**: Indikator finansial berubah seketika saat input diubah.
- **Multi-Platform**: Mendukung Android dan Web.
- **Stateless & Privacy Friendly**: Tidak ada data yang disimpan ke server. Data hilang saat aplikasi ditutup (RAM only).
- **Interactive UI**: Menggunakan Slider untuk simulasi cepat dan Pie Chart untuk visualisasi biaya.

## 2. Financial Formulas (Business Logic)
Aplikasi ini menggunakan rumus-rumus finansial standar untuk menghitung kelayakan:

### a. Total Variable Cost (Total OPEX)
Total biaya operasional bulanan:
$$ TVC = \text{Bahan Baku} + \text{Tenaga Kerja} + \text{Energi} + \text{Kemasan} + \text{Lain-lain} $$

### b. Break Even Point (BEP)
Titik di mana pendapatan sama dengan pengeluaran operasional bulanan (Cashflow Breakeven):
- **BEP (Rupiah/Omzet)**:
$$ BEP_{Rp} = TVC $$
*(Target omzet minimal agar tidak rugi operasional)*

- **BEP (Unit)**:
$$ BEP_{Unit} = \frac{TVC}{\text{Harga Jual per Unit}} $$

### c. Net Profit (Laba Bersih Bulanan)
$$ \text{Net Profit} = (\text{Kapasitas Produksi} \times \text{Harga Jual}) - TVC $$

### d. Return on Investment (ROI)
Persentase pengembalian modal investasi per tahun:
$$ ROI = \left( \frac{\text{Net Profit} \times 12}{\text{Total Investasi (CAPEX)}} \right) \times 100\% $$

## 3. Tech Stack
- **Framework**: Flutter (Dart)
- **State Management**: Provider
- **Visualization**: fl_chart
- **Fonts**: Google Fonts (Inter, Poppins)

## 4. Installation & Demo

### Live Web Demo
[Klik di sini untuk mencoba versi Web](https://agrobiz-simulator.vercel.app/) (Placeholder Link)

### Android APK
Download file `.apk` terbaru di menu [Releases](https://github.com/username/repo/releases).

### Development Setup
1. Clone repository ini.
2. Jalankan `flutter pub get`.
3. Run aplikasi:
   - Android: `flutter run`
   - Web: `flutter run -d chrome`

---
*Submitted for Digital Agro Systems Task - End of Semester Project.*
=======
# AgroBiz-Simulator-Factory-Feasibility-Calculator
>>>>>>> e9512603d52ecdc618daa511dd441eb4c9fee73f
