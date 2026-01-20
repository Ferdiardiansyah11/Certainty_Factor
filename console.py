# Sistem Pakar Diagnosa Penyakit Tanaman Cabai
# Metode Certainty Factor

penyakit = {
    "Layu Fusarium": {
        "Daun menguning": 0.7,
        "Batang layu": 0.8
    },
    "Busuk Akar": {
        "Batang layu": 0.6,
        "Akar membusuk": 0.9
    },
    "Antraknosa": {
        "Bercak hitam pada buah": 0.95
    }
}

print("=== Sistem Pakar Diagnosa Penyakit Cabai ===")
print("Masukkan tingkat keyakinan Anda (0 - 1)\n")

input_gejala = {}

for p in penyakit.values():
    for g in p:
        if g not in input_gejala:
            nilai = float(input(f"Apakah tanaman mengalami '{g}'? (0-1): "))
            input_gejala[g] = nilai

hasil = {}

for nama_penyakit, gejala in penyakit.items():
    cf_total = 0
    for g, cf_pakar in gejala.items():
        cf_user = input_gejala[g]
        cf = cf_pakar * cf_user

        # Kombinasi CF
        cf_total = cf_total + cf * (1 - cf_total)

    hasil[nama_penyakit] = cf_total

print("\n=== Hasil Diagnosa ===")
for p, nilai in hasil.items():
    print(f"{p} : {nilai:.2f}")

diagnosa = max(hasil, key=hasil.get)
print(f"\n>> Penyakit paling mungkin: {diagnosa}")
