function diagnosa() {
    const gejalaDipilih = [];
    document.querySelectorAll('input[type=checkbox]:checked')
        .forEach(cb => gejalaDipilih.push(cb.value));

    const aturan = {
        "Layu Fusarium": ["G1", "G2", "G5"],
        "Busuk Akar": ["G2", "G3", "G5"],
        "Antraknosa": ["G4", "G7"],
        "Virus Kuning": ["G1", "G5", "G6"],
        "Busuk Batang": ["G2", "G8"]
    };

    let hasil = {};
    for (let penyakit in aturan) {
        let cocok = 0;
        aturan[penyakit].forEach(g => {
            if (gejalaDipilih.includes(g)) {
                cocok++;
            }
        });
        hasil[penyakit] = cocok;
    }

    let diagnosa = Object.keys(hasil)
        .reduce((a, b) => hasil[a] > hasil[b] ? a : b);

    document.getElementById("hasil").innerHTML = `
        <h3>Hasil Diagnosa</h3>
        <p>Penyakit yang paling mungkin:</p>
        <strong>${diagnosa}</strong>
    `;
}
