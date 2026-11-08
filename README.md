# Jarkom-Modul-2-2026-K-30

| Nama | NRP |
| --- | --- |
| Yuan Banny Albyan | 5027241027 |
| Akbar Reyhan Fabian Susanto | 5027251053 |

---

## Spreadsheets Link:

```c
https://docs.google.com/spreadsheets/d/1NO2DN4FA0V7PDab20z8hqhTlwKSyTAtd/edit?gid=804295383#gid=804295383
```
---

## VLSM - GNS3

Bagian ini menjelaskan "How to configure IP Address using VLSM method". 
Dari topologi yang diberikan
![Topologi CIDR](assets/topologi-cidr.png)
(abaikan lingkaran penggabungannya CIDR)

kita bisa melakukan step by step:
1. list semua kebutuhan IP di jaringan
![](assets/rute.png)
2. urutkan listed IP dari yang terbesar hingga terkecil
![](assets/ip_vlsm.png)
3. petakan ip untuk Broadcast, NID, dan range IP nya
4. masukkan ip ke tiap node, dan untuk leaf node kita representasikan biggest ip nya
- `script/vlsm/konektivitas.sh`
- beserta nameserver 8.8.8.8 agar bisa terhubung ke NAT
- iptables, dll
5. cek ip tiap node dengan ip -br a -> catat dan muat ke script bash
6. cek konektivitas dengan menjalankan ping.sh ke tiap node, dan cek jangan ada yang failed 

## CIDR - Cisco Packet Tracer

### Pendahuluan

Bagian ini mendokumentasikan perancangan alamat dan penggabungan subnet menggunakan metode **Classless Inter-Domain Routing (CIDR)** pada topologi jaringan K-30. Perencanaan mengacu pada daftar kebutuhan jaringan dan rute pada dokumen praktikum, sedangkan implementasi divisualisasikan pada topologi Cisco Packet Tracer.

### Metode dan Hasil Pembagian Alamat

Kebutuhan alamat tiap segmen dipetakan ke subnet dengan prefix yang sesuai. Tautan point-to-point menggunakan subnet kecil, sedangkan segmen LAN memperoleh kapasitas sesuai jumlah host yang tercantum pada tabel rute. Tabel berikut merangkum Network ID, prefix, alamat broadcast, dan rentang alamat host yang dapat digunakan.

| Subnet | Network ID / Prefix | Broadcast | Rentang IP host |
| --- | --- | --- | --- |
| A1 | 192.226.28.0/22 | 192.226.31.255 | 192.226.28.1–192.226.31.254 |
| A2 | 192.226.20.8/29 | 192.226.20.15 | 192.226.20.9–192.226.20.14 |
| A3 | 192.226.26.0/26 | 192.226.26.63 | 192.226.26.1–192.226.26.62 |
| A4 | 192.226.24.0/23 | 192.226.25.255 | 192.226.24.1–192.226.25.254 |
| A5 | 192.226.12.0/29 | 192.226.12.7 | 192.226.12.1–192.226.12.6 |
| A6 | 192.226.12.8/30 | 192.226.12.11 | 192.226.12.9–192.226.12.10 |
| A7 | 192.226.8.0/22 | 192.226.11.255 | 192.226.8.1–192.226.11.254 |
| A8 | 192.226.32.128/30 | 192.226.32.131 | 192.226.32.129–192.226.32.130 |
| A9 | 192.226.32.0/25 | 192.226.32.127 | 192.226.32.1–192.226.32.126 |
| A10 | 192.226.20.0/30 | 192.226.20.3 | 192.226.20.1–192.226.20.2 |
| A11 | 192.226.16.0/24 | 192.226.16.255 | 192.226.16.1–192.226.16.254 |
| A12 | 192.226.17.0/26 | 192.226.17.63 | 192.226.17.1–192.226.17.62 |
| A13 | 192.226.18.0/24 | 192.226.18.255 | 192.226.18.1–192.226.18.254 |
| A14 | 192.226.20.4/30 | 192.226.20.7 | 192.226.20.5–192.226.20.6 |
| A15 | 192.226.4.0/23 | 192.226.5.255 | 192.226.4.1–192.226.5.254 |
| A16 | 192.226.6.0/30 | 192.226.6.3 | 192.226.6.1–192.226.6.2 |
| A17 | 192.226.2.0/25 | 192.226.2.127 | 192.226.2.1–192.226.2.126 |
| A18 | 192.226.2.128/30 | 192.226.2.131 | 192.226.2.129–192.226.2.130 |
| A19 | 192.226.1.0/26 | 192.226.1.63 | 192.226.1.1–192.226.1.62 |
| A20 | 192.226.1.64/30 | 192.226.1.67 | 192.226.1.65–192.226.1.66 |
| A21 | 192.226.0.128/29 | 192.226.0.135 | 192.226.0.129–192.226.0.134 |
| A22 | 192.226.0.136/30 | 192.226.0.139 | 192.226.0.137–192.226.0.138 |
| A23 | 192.226.0.32/30 | 192.226.0.35 | 192.226.0.33–192.226.0.34 |
| A24 | 192.226.0.0/27 | 192.226.0.31 | 192.226.0.1–192.226.0.30 |
| A25 | 192.226.0.64/26 | 192.226.0.127 | 192.226.0.65–192.226.0.126 |

Alokasi alamat mengikuti lembar **Pembagian IP - CIDR**. Kebutuhan host dan jalur setiap subnet dirujuk dari lembar **Rute1**. Total kebutuhan pada dokumen rute adalah 4.138 alamat IP.

### Proses Penggabungan CIDR

Subnet-subnet yang berdekatan dan memiliki pola bit jaringan yang dapat diringkas digabungkan secara bertahap. Hasil penggabungan pada lembar kerja adalah sebagai berikut.

| Tahap | Hasil agregasi | Prefix hasil |
| --- | --- | --- |
| 1 | B1–B10 | B1 `/26`, B2 `/28`, B3 `/25`, B4 `/24`, B5 `/28`, B6 `/22`, B7 `/22`, B8 `/23`, B9 `/29`, B10 `/24` |
| 2 | C1–C5 | C1 `/25`, C2 `/21`, C3 `/22`, C4 `/28`, C5 `/21` |
| 3 | D1–D2 | D1 `/24`, D2 `/21` |
| 4 | E1–E2 | E1 `/23`, E2 `/20` |
| 5 | F1 | `/22` |
| 6 | G1 | `/21` |
| 7 | H1 | `/20` |
| 8 | I1 | `/19` |
| 9 | J1 | `/18` |

Ringkasan akhirnya adalah agregat **J1 dengan prefix `/18`**. Prefix ini merupakan hasil hierarki penggabungan dalam dokumen perhitungan; tabel alokasi tetap mencantumkan subnet A1–A25 secara terpisah untuk kebutuhan konfigurasi setiap segmen.

![Pohon pembagian IP CIDR](assets/pohon-pembagian-ip-cidr.png)

### Topologi Implementasi

Rancangan jaringan menghubungkan segmen LAN dan tautan antarperangkat melalui jalur pada tabel rute. Diagram berikut menunjukkan topologi CIDR yang digunakan sebagai acuan implementasi.

![Topologi CIDR](assets/topologi-cidr.png)

### Routing dan Jalur Antarsegmen

Tabel berikut merangkum jalur forwarding yang direncanakan untuk mencapai setiap segmen. Nama subnet dan jalur mengikuti dokumen **Rute1**; prefix mengacu pada tabel alokasi CIDR di atas. Switch dicantumkan sebagai perangkat perantara pada topologi, sementara routing antarsubnet dilakukan oleh router.

| Subnet | Jalur dari Cyberia | Prefix |
| --- | --- | --- |
| A1 | Cyberia → Wired → Switch2 → Psyche → Switch3 → Karl & Lin | /22 |
| A2 | Cyberia → Wired → Switch2 | /29 |
| A3 | Cyberia → Wired → Switch2 → Copland → Juri | /26 |
| A4 | Cyberia → Wired → Switch2 → Copland → Switch4 | /23 |
| A5 | Cyberia → Wired → Switch2 → Schumann → Akashic | /29 |
| A6 | Cyberia → Wired → Switch2 → Schumann → Accela | /30 |
| A7 | Cyberia → Wired → Switch2 → Schumann → Accela → Switch5 | /22 |
| A8 | Cyberia → Wired | /30 |
| A9 | Cyberia → Switch1 → JJ & MyuMyu | /25 |
| A10 | Cyberia → Wired → Navi | /30 |
| A11 | Cyberia → Wired → Navi → Switch6 | /24 |
| A12 | Cyberia → Wired → Navi → Switch7 → Taro | /26 |
| A13 | Cyberia → Wired → Navi → Switch8 → Yasuo, Miho & Kuma | /24 |
| A14 | Cyberia → Wired → Tachibana | /30 |
| A15 | Cyberia → Wired → Tachibana → Switch9 → Collective & Ghost | /23 |
| A16 | Cyberia → Wired → Tachibana → Deus | /30 |
| A17 | Cyberia → Wired → Tachibana → Deus → Switch10 → Lilith & Specter | /25 |
| A18 | Cyberia → Wired → Tachibana → Deus → Protocol7 | /30 |
| A19 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Switch11 → Chisa & Hodgeson | /26 |
| A20 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights | /30 |
| A21 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights → Eiri | /29 |
| A22 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights → Phantoma | /30 |
| A23 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights → Phantoma → Shibuya | /30 |
| A24 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights → Phantoma → Switch12 → Semi | /27 |
| A25 | Cyberia → Wired → Tachibana → Deus → Protocol7 → Knights → Phantoma → Shibuya → Switch13 → Lain & Mika | /26 |

### Bukti Konektivitas

Bukti ping dikelompokkan berdasarkan jenis perangkat pada ujung koneksi. Pengujian akses Internet dicatat tersendiri karena tangkapan tersebut tidak dengan sendirinya membuktikan konfigurasi NAT.

#### PC ke PC

| Pasangan yang diuji | Bukti |
| --- | --- |
| Lilith ke Specter | ![Ping Lilith ke Specter](assets/ping-cidr/lilith-specter.png) |
| Omnipresence ke Taro | ![Ping Omnipresence ke Taro](assets/ping-cidr/omnipresence-taro.png) |
| Psyche ke Karl | ![Ping Psyche ke Karl](assets/ping-cidr/psyche-karl.png) |

#### PC ke router / gateway

| Pasangan yang diuji | Bukti |
| --- | --- |
| Alice ke gateway Navi | ![Ping Alice ke gateway Navi](assets/ping-cidr/alice-gateway-navi.png) |
| Lain ke gateway Shibuya | ![Ping Lain ke gateway Shibuya](assets/ping-cidr/lain-gateway-shibuya.png) |
| Collective ke Tachibana | ![Ping Collective ke Tachibana](assets/ping-cidr/tachibana-collective.png) |

#### Router ke router

| Pasangan yang diuji | Bukti |
| --- | --- |
| Cyberia ke Shibuya | ![Ping Cyberia ke Shibuya](assets/ping-cidr/cyberia-shibuya.png) |
| Cyberia ke Wired | ![Ping Cyberia ke Wired](assets/ping-cidr/cyberia-wired.png) |

#### PC / router ke Internet

| Pasangan yang diuji | Bukti |
| --- | --- |
| Masayuki ke Internet | ![Ping Masayuki ke Internet](assets/ping-cidr/masayuki-internet.png) |
| Mika ke Internet | ![Ping Mika ke Internet](assets/ping-cidr/mika-internet.png) |
| Navi ke Internet | ![Ping Navi ke Internet](assets/ping-cidr/navi-internet.png) |


### Referensi Berkas

- `documents/K30_Modul 4 Komdat Jarkom 2026.xlsx - Pembagian IP - CIDR.csv` — hasil alokasi subnet.
- `documents/K30_Modul 4 Komdat Jarkom 2026.xlsx - Penggabungan - CIDR.csv` — urutan agregasi CIDR.
- `documents/K30_Modul 4 Komdat Jarkom 2026.xlsx - Rute1.csv` — kebutuhan alamat dan jalur subnet.
- `documents/cidr.pkt` — berkas simulasi Cisco Packet Tracer.
- `assets/visual-cidr/` — tangkapan visual konfigurasi dan simulasi.
