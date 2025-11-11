#!/bin/bash
# === 1. Struktur Direktori ===
mkdir -p ~/project/{documents,images,archives,logs}

# Buat 20 file sample dengan berbagai ekstensi
for i in {1..10}; do
  echo "Ini adalah file dokumen ke-$i" > ~/project/documents/doc_$i.txt
done

for i in {1..5}; do
  echo "Gambar ke-$i" > ~/project/images/img_$i.jpg
done

for i in {1..5}; do
  echo "Log ke-$i" > ~/project/logs/log_$i.log
done

# === 2. Organisasi File ===
# Pindahkan file sesuai ekstensi
find ~/project -type f -name "*.txt" -exec mv {} ~/project/documents/ \;
find ~/project -type f -name "*.jpg" -exec mv {} ~/project/images/ \;
find ~/project -type f -name "*.log" -exec mv {} ~/project/logs/ \;

# === 3. Fungsi Pencarian ===

search_file() {
  echo "Mencari berdasarkan nama: $1"
  find ~/project -type f -name "*$1*"

  echo -e "\nMencari berdasarkan ukuran > 1KB:"
  find ~/project -type f -size +1k

  echo -e "\nMencari berdasarkan konten (kata kunci '$1'):"
  grep -rl "$1" ~/project
}

# Contoh penggunaan:
# search_file "doc"

# === 4. Generate Laporan ===
REPORT=~/project/report.txt

{
  echo "=== LAPORAN FILE SYSTEM ==="
  echo "Tanggal: $(date)"
  echo ""
  echo "Jumlah total file:"
  find ~/project -type f | wc -l
  echo ""
  echo "Ukuran total direktori (dalam KB):"
  du -sk ~/project | awk '{print $1 " KB"}'
  echo ""
  echo "Rincian setiap folder:"
  du -sh ~/project/* 2>/dev/null
} > "$REPORT"

echo "Laporan telah dibuat: $REPORT"

# === 5. Sistem Backup ===
BACKUP_DIR=~/project/archives
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE=$BACKUP_DIR/backup_$TIMESTAMP.tar.gz

# Buat backup dari semua folder kecuali archives itu sendiri
tar -czf "$BACKUP_FILE" -C ~/project documents images logs report.txt

echo "Backup selesai: $BACKUP_FILE"
