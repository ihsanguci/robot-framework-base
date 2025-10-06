#!/bin/bash


# --- Variabel Konfigurasi Allure ---
ALLURE_RESULTS_DIR="./results/allure-raw-data"
ALLURE_REPORT_DIR="./results/allure-report"  

# Nama file log untuk menyimpan output terminal
LOG_FILE="robot_test_execution.log"

echo "================================================="
echo "Memulai Eksekusi Robot Framework API Testing"
echo "Waktu mulai: $(date)"
echo "================================================="



echo "🗑️ Membersihkan hasil sebelumnya: $ALLURE_RESULTS_DIR dan $ALLURE_REPORT_DIR"
rm -rf "$ALLURE_RESULTS_DIR" "$ALLURE_REPORT_DIR"


echo "🚀 Menjalankan suite tes API berdasarkan tag 'regression' dengan listener Allure..."
robot \
    --outputdir results/api_test_run \
    --listener "allure_robotframework:$ALLURE_RESULTS_DIR" \
    --include CREATE_USER \
    testcase/


ROBOT_EXIT_CODE=$?

if [ -d "$ALLURE_RESULTS_DIR" ] && [ "$(ls -A $ALLURE_RESULTS_DIR)" ]; then
    echo "📄 Membuat Allure Report HTML dari data mentah di $ALLURE_RESULTS_DIR..."
    # Perintah 'generate' akan mengonversi data JSON menjadi laporan HTML statis.
    allure generate "$ALLURE_RESULTS_DIR" --output "$ALLURE_REPORT_DIR" --clean

    if [ $? -eq 0 ]; then
        echo "✅ Allure Report berhasil dibuat di: $ALLURE_REPORT_DIR"
        echo "🌐 Membuka laporan secara lokal (allure serve)..."
        # Perintah 'serve' akan memulai web server dan membuka browser.
        # Catatan: Perintah ini akan tetap berjalan (blocking) hingga Anda menghentikannya (Ctrl+C).
        allure serve "$ALLURE_RESULTS_DIR"
    else
        echo "❌ GAGAL membuat Allure Report. Pastikan 'allure-commandline' terinstal dan ada di PATH."
    fi
else
    echo "⚠️ Direktori hasil Allure tidak ditemukan atau kosong. Tidak dapat membuat laporan."
fi


echo "================================================="
echo "Eksekusi Selesai."
echo "Waktu selesai: $(date)"

if [ $ROBOT_EXIT_CODE -eq 0 ]; then
    echo "STATUS: ✅ BERHASIL! Semua tes API yang dijalankan berhasil."
else
    echo "STATUS: ❌ GAGAL! Beberapa tes API yang dijalankan gagal. Periksa log."
fi

echo "Laporan dan log tersedia di direktori 'results/api_test_run' dan '$ALLURE_REPORT_DIR'."
echo "Output terminal tersimpan di '$LOG_FILE'."
echo "================================================="

exit $ROBOT_EXIT_CODE