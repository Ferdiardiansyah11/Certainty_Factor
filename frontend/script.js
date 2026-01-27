const API_BASE_URL = 'http://localhost:8080/api';

let gejalaData = [];
let penyakitData = [];
let selectedCount = 0;

// Disease recommendations database
const diseaseRecommendations = {
    "Layu Fusarium": "Segera cabut dan musnahkan tanaman yang terinfeksi. Lakukan rotasi tanaman dan perbaiki drainase tanah. Gunakan fungisida berbahan aktif benomyl atau mankozeb.",
    "Busuk Akar": "Perbaiki sistem drainase untuk mencegah genangan air. Gunakan fungisida sistemik dan kurangi frekuensi penyiraman. Aplikasikan Trichoderma sp. pada media tanam.",
    "Antraknosa": "Buang dan musnahkan buah yang terinfeksi. Semprot dengan fungisida berbahan aktif mankozeb atau klorotalonil setiap 7-10 hari. Jaga kebersihan lahan.",
    "Bercak Daun Cercospora": "Lakukan sanitasi lahan dengan membuang daun yang terinfeksi. Aplikasikan fungisida berbahan aktif mankozeb. Hindari penyiraman dari atas yang membasahi daun.",
    "Virus Kuning Keriting": "Kendalikan vektor (kutu kebul) dengan insektisida. Cabut dan musnahkan tanaman terinfeksi. Gunakan varietas tahan dan mulsa plastik perak.",
    "Layu Bakteri": "Cabut dan musnahkan tanaman sakit. Rotasi tanaman dengan tanaman non-solanaceae. Sterilisasi alat pertanian dan hindari luka pada tanaman.",
    "Busuk Buah Phytophthora": "Perbaiki drainase dan hindari genangan air. Gunakan fungisida sistemik berbahan aktif metalaksil. Buang buah terinfeksi dari lahan.",
    "Embun Tepung": "Semprot dengan fungisida berbahan aktif sulfur atau triazol. Atur jarak tanam untuk sirkulasi udara yang baik. Kurangi kelembaban di sekitar tanaman.",
    "Serangan Lalat Buah": "Pasang perangkap feromon atau atraktan. Bungkus buah muda dengan plastik/kertas. Aplikasikan insektisida berbahan aktif abamektin.",
    "Serangan Thrips": "Gunakan perangkap kuning dan insektisida berbahan aktif imidakloprid. Jaga kebersihan lahan dari gulma. Gunakan mulsa plastik perak sebagai reflektan."
};

// Load initial data
async function loadData() {
    try {
        // Show loading state
        const gejalaContainer = document.getElementById('gejala-container');
        gejalaContainer.innerHTML = '<div class="text-center"><div class="loading"></div> Memuat data...</div>';

        // Load gejala
        const gejalaResponse = await fetch(`${API_BASE_URL}/gejala`);
        gejalaData = await gejalaResponse.json();

        // Load penyakit
        const penyakitResponse = await fetch(`${API_BASE_URL}/penyakit`);
        penyakitData = await penyakitResponse.json();

        // Update stats
        document.getElementById('stat-penyakit').textContent = penyakitData.length;
        document.getElementById('stat-gejala').textContent = gejalaData.length;

        renderGejalaInputs();
        renderPenyakitInfo();
    } catch (error) {
        console.error('Error loading data:', error);
        const gejalaContainer = document.getElementById('gejala-container');
        gejalaContainer.innerHTML = `
            <div style="text-align: center; padding: 20px; background: #fee; border-radius: 10px; color: #c33;">
                <h3>Gagal Memuat Data</h3>
                <p>Pastikan backend server sudah berjalan di http://localhost:8080</p>
                <button onclick="location.reload()" class="btn-primary" style="margin-top: 15px;">Coba Lagi</button>
            </div>
        `;
    }
}

// Render gejala input form
function renderGejalaInputs() {
    const container = document.getElementById('gejala-container');
    container.innerHTML = '';

    gejalaData.forEach((gejala) => {
        const gejalaItem = document.createElement('div');
        gejalaItem.className = 'gejala-item';
        gejalaItem.innerHTML = `
            <div class="gejala-label">${gejala.nama}</div>
            <div class="gejala-options">
                <label class="option-label">
                    <input type="radio" name="gejala-${gejala.id}" value="0" data-nama="${gejala.nama}" checked>
                    <span class="option-text">
                        <span class="option-icon">X</span>
                        <span class="option-title">Tidak Ada</span>
                        <span class="option-desc">Gejala tidak terlihat</span>
                    </span>
                </label>
                <label class="option-label">
                    <input type="radio" name="gejala-${gejala.id}" value="0.5" data-nama="${gejala.nama}">
                    <span class="option-text">
                        <span class="option-icon">~</span>
                        <span class="option-title">Sedikit</span>
                        <span class="option-desc">Gejala terlihat sedikit</span>
                    </span>
                </label>
                <label class="option-label">
                    <input type="radio" name="gejala-${gejala.id}" value="1" data-nama="${gejala.nama}">
                    <span class="option-text">
                        <span class="option-icon">✓</span>
                        <span class="option-title">Jelas</span>
                        <span class="option-desc">Gejala sangat jelas</span>
                    </span>
                </label>
            </div>
        `;
        container.appendChild(gejalaItem);

        // Add event listener for radio buttons
        const radioInputs = gejalaItem.querySelectorAll('input[type="radio"]');
        radioInputs.forEach(radio => {
            radio.addEventListener('change', (e) => {
                const value = parseFloat(e.target.value);
                
                // Update item state
                if (value > 0) {
                    gejalaItem.classList.add('active');
                } else {
                    gejalaItem.classList.remove('active');
                }
                
                updateSelectedCount();
            });
        });
    });
}

// Update selected gejala count
function updateSelectedCount() {
    selectedCount = 0;
    gejalaData.forEach((gejala) => {
        const checkedInput = document.querySelector(`input[name="gejala-${gejala.id}"]:checked`);
        if (checkedInput && parseFloat(checkedInput.value) > 0) {
            selectedCount++;
        }
    });
    
    document.getElementById('gejala-selected').textContent = selectedCount;
    
    // Enable/disable diagnosa button
    const diagnosaBtn = document.getElementById('diagnosa-btn');
    diagnosaBtn.disabled = selectedCount === 0;
}

// Render penyakit information
function renderPenyakitInfo() {
    const container = document.getElementById('penyakit-info');
    container.innerHTML = '';

    penyakitData.forEach((penyakit, index) => {
        const card = document.createElement('div');
        card.className = 'penyakit-card';
        card.style.animationDelay = `${index * 0.1}s`;
        
        const gejalaList = penyakit.gejala.map(g => 
            `<li>${g.nama} <strong>(CF: ${g.cf.toFixed(2)})</strong></li>`
        ).join('');

        card.innerHTML = `
            <h4>${penyakit.nama}</h4>
            <ul>${gejalaList}</ul>
        `;
        container.appendChild(card);
    });
}

// Perform diagnosis
async function performDiagnosis() {
    const inputGejala = {};
    
    // Collect input values
    gejalaData.forEach((gejala) => {
        const checkedInput = document.querySelector(`input[name="gejala-${gejala.id}"]:checked`);
        if (checkedInput) {
            const value = parseFloat(checkedInput.value);
            if (value > 0) {
                inputGejala[gejala.nama] = value;
            }
        }
    });

    // Check if any gejala is selected
    if (Object.keys(inputGejala).length === 0) {
        alert('Silakan pilih minimal satu gejala dengan nilai > 0');
        return;
    }

    // Show loading state
    const diagnosaBtn = document.getElementById('diagnosa-btn');
    const originalText = diagnosaBtn.textContent;
    diagnosaBtn.innerHTML = '<span class="loading"></span> Menganalisa...';
    diagnosaBtn.disabled = true;

    try {
        const response = await fetch(`${API_BASE_URL}/diagnosa`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({ input_gejala: inputGejala }),
        });

        const result = await response.json();
        displayResults(result);
    } catch (error) {
        console.error('Error performing diagnosis:', error);
        alert('Gagal melakukan diagnosa. Pastikan backend server berjalan.');
        diagnosaBtn.textContent = originalText;
        diagnosaBtn.disabled = false;
    }
}

// Display diagnosis results
function displayResults(result) {
    // Hide input section, show result section
    document.getElementById('main-content').style.display = 'block';
    document.querySelector('.input-section').style.display = 'none';
    document.getElementById('result-section').style.display = 'block';

    // Display main diagnosis
    const diagnosaUtama = document.getElementById('diagnosa-utama');
    const percentage = (result.cf * 100).toFixed(1);
    diagnosaUtama.innerHTML = `
        <h3>Diagnosa Penyakit:</h3>
        <div class="penyakit-nama">${result.diagnosa}</div>
        <div class="cf-value">Tingkat Keyakinan: ${percentage}%</div>
    `;

    // Display recommendation
    const recommendationDiv = document.getElementById('recommendation');
    const recommendation = diseaseRecommendations[result.diagnosa] || 'Konsultasikan dengan ahli pertanian untuk penanganan lebih lanjut.';
    recommendationDiv.innerHTML = `
        <h4>Rekomendasi Penanganan</h4>
        <p>${recommendation}</p>
    `;

    // Scroll to results
    document.getElementById('result-section').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

// Reset form
function resetForm() {
    // Reset all inputs
    gejalaData.forEach((gejala) => {
        const defaultRadio = document.querySelector(`input[name="gejala-${gejala.id}"][value="0"]`);
        if (defaultRadio) {
            defaultRadio.checked = true;
            const gejalaItem = defaultRadio.closest('.gejala-item');
            gejalaItem.classList.remove('active');
        }
    });

    updateSelectedCount();

    // Show input section, hide result section
    document.querySelector('.input-section').style.display = 'block';
    document.getElementById('result-section').style.display = 'none';

    // Scroll to top
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Reset only inputs (not changing view)
function resetInputs() {
    gejalaData.forEach((gejala) => {
        const defaultRadio = document.querySelector(`input[name="gejala-${gejala.id}"][value="0"]`);
        if (defaultRadio) {
            defaultRadio.checked = true;
            const gejalaItem = defaultRadio.closest('.gejala-item');
            gejalaItem.classList.remove('active');
        }
    });
    updateSelectedCount();
}

// Start diagnosis from hero section
function startDiagnosis() {
    document.getElementById('hero-section').style.display = 'none';
    document.getElementById('main-content').style.display = 'block';
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Print results
function printResults() {
    window.print();
}

// Event listeners
document.addEventListener('DOMContentLoaded', () => {
    loadData();

    document.getElementById('btn-start').addEventListener('click', startDiagnosis);
    document.getElementById('diagnosa-btn').addEventListener('click', performDiagnosis);
    document.getElementById('reset-btn').addEventListener('click', resetForm);
    document.getElementById('reset-input-btn').addEventListener('click', resetInputs);
    document.getElementById('print-btn').addEventListener('click', printResults);
});
