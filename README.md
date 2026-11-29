# Analisis Anomali Transaksi untuk Internal Audit

Proyek pribadi untuk mengidentifikasi indikasi anomali pada data transaksi
ritel menggunakan Python, SQL, Excel, dan Looker Studio.

Dashboard interaktif: https://datastudio.google.com/reporting/5b61075d-5a48-4f27-a641-85c41b894df1

![Dashboard](gambar/dashboard.png)

## Data
UCI Online Retail (CC BY 4.0), 541.909 baris transaksi, Des 2010 - Des 2011.
Chen, D. (2015). DOI: 10.24432/C5BW33
Data tidak diunggah ke repositori ini; unduh dari sumber aslinya.

## Metode: 6 uji audit
| Uji | Aturan | Jumlah baris |
|---|---|---|
| Indikasi duplikat | Baris identik dengan baris sebelumnya | 5.268 |
| Jumlah tidak wajar | Quantity <= 0 dan bukan pembatalan | 1.336 |
| Harga nol/negatif | UnitPrice <= 0 | 2.517 |
| Tanpa ID pelanggan | CustomerID kosong | 135.080 |
| Nilai ekstrem | Di atas persentil ke-99,9 | 530 |
| Entri manual | StockCode = M | 571 |

## Temuan dan rekomendasi
- **Transaksi tanpa ID pelanggan (135.080 baris, sekitar 25% dari data).**
  Transaksi ini sulit ditelusuri ke pelanggan tertentu. Rekomendasi:
  wajibkan ID pelanggan saat input, atau tetapkan prosedur khusus untuk
  penjualan tanpa identitas.
- **Pesanan sangat besar yang langsung dibatalkan.** Contohnya invoice 581483
  (80.995 unit) dan 541431 (74.215 unit), yang masing-masing dibatalkan oleh
  invoice berawalan C. Pola ini perlu dicek ke dokumen sumber: apakah salah
  input atau ada alasan bisnis. Rekomendasi: tetapkan batas kuantitas yang
  perlu persetujuan.
- **Entri manual (571 baris) dan harga nol/negatif (2.517 baris).** Keduanya
  melewati kontrol harga normal. Rekomendasi: batasi akses entri manual,
  wajibkan alasan dan persetujuan, lalu tinjau secara berkala.
- **Indikasi duplikat (5.268 baris).** Bisa berupa pencatatan ganda atau
  input berulang yang sah. Rekomendasi: verifikasi ke dokumen sumber
  sebelum disimpulkan.

## Isi repositori
- `audit_online_retail.ipynb` : analisis lengkap (pandas)
- `queries.sql` : 6 query SQL (SQLite)
- `ringkasan_temuan.xlsx` : tabel temuan dan rekomendasi
- `data_agregat/` : data ringkas untuk dashboard
- `gambar/` : grafik dan tangkapan layar dashboard

## Alat
Python (pandas, matplotlib), SQL (SQLite), Microsoft Excel, Looker Studio

## Catatan
Ini analisis data publik, bukan audit perusahaan nyata. Temuan berupa
indikasi yang perlu diverifikasi ke dokumen sumber.
