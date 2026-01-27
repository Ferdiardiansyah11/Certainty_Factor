package main

import (
	"database/sql"
	"encoding/json"
	"fmt"
	"log"
	"net/http"

	_ "github.com/go-sql-driver/mysql"
)

var db *sql.DB

type Gejala struct {
	ID   int     `json:"id"`
	Nama string  `json:"nama"`
	CF   float64 `json:"cf"`
}

type Penyakit struct {
	ID     int      `json:"id"`
	Nama   string   `json:"nama"`
	Gejala []Gejala `json:"gejala"`
}

type DiagnosaRequest struct {
	InputGejala map[string]float64 `json:"input_gejala"`
}

type DiagnosaResponse struct {
	Hasil    map[string]float64 `json:"hasil"`
	Diagnosa string             `json:"diagnosa"`
	CF       float64            `json:"cf"`
}

func initDB() {
	var err error
	// Format: username:password@tcp(host:port)/dbname
	dsn := "root:@tcp(127.0.0.1:3306)/certainty_factor?parseTime=true"
	db, err = sql.Open("mysql", dsn)
	if err != nil {
		log.Fatal(err)
	}

	// Test connection
	err = db.Ping()
	if err != nil {
		log.Fatal("Cannot connect to database:", err)
	}

	// Create tables
	createTables := []string{
		`CREATE TABLE IF NOT EXISTS penyakit (
			id INT AUTO_INCREMENT PRIMARY KEY,
			nama VARCHAR(255) NOT NULL UNIQUE
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4`,

		`CREATE TABLE IF NOT EXISTS gejala (
			id INT AUTO_INCREMENT PRIMARY KEY,
			nama VARCHAR(255) NOT NULL UNIQUE
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4`,

		`CREATE TABLE IF NOT EXISTS penyakit_gejala (
			id INT AUTO_INCREMENT PRIMARY KEY,
			penyakit_id INT NOT NULL,
			gejala_id INT NOT NULL,
			cf_pakar DECIMAL(3,2) NOT NULL,
			FOREIGN KEY (penyakit_id) REFERENCES penyakit(id) ON DELETE CASCADE,
			FOREIGN KEY (gejala_id) REFERENCES gejala(id) ON DELETE CASCADE
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4`,
	}

	for _, query := range createTables {
		_, err = db.Exec(query)
		if err != nil {
			log.Fatal("Error creating tables:", err)
		}
	}

	// Seed data
	seedData()
}

func seedData() {
	// Check if data already exists
	var count int
	db.QueryRow("SELECT COUNT(*) FROM penyakit").Scan(&count)
	if count > 0 {
		return // Data already seeded
	}

	// Insert penyakit
	penyakitData := []string{
		"Layu Fusarium",
		"Busuk Akar",
		"Antraknosa",
		"Bercak Daun Cercospora",
		"Virus Kuning Keriting",
		"Layu Bakteri",
		"Busuk Buah Phytophthora",
		"Embun Tepung",
		"Serangan Lalat Buah",
		"Serangan Thrips",
	}

	for _, p := range penyakitData {
		db.Exec("INSERT INTO penyakit (nama) VALUES (?)", p)
	}

	// Insert gejala
	gejalaData := []string{
		"Daun menguning",
		"Batang layu",
		"Akar membusuk",
		"Bercak hitam pada buah",
		"Bercak coklat pada daun",
		"Daun mengkerut dan keriting",
		"Pertumbuhan tanaman terhambat",
		"Batang menghitam",
		"Buah membusuk",
		"Daun rontok",
		"Bercak putih seperti tepung pada daun",
		"Buah berlubang",
		"Daun berbintik perak",
		"Bunga rontok",
		"Akar berwarna coklat kehitaman",
		"Batang kering dan patah",
		"Buah keriput",
		"Daun menebal",
		"Tanaman kerdil",
		"Pembuluh batang berwarna coklat",
	}

	for _, g := range gejalaData {
		db.Exec("INSERT INTO gejala (nama) VALUES (?)", g)
	}

	// Insert penyakit_gejala relationships
	relationships := []struct {
		penyakit string
		gejala   string
		cf       float64
	}{
		// Layu Fusarium
		{"Layu Fusarium", "Daun menguning", 0.8},
		{"Layu Fusarium", "Batang layu", 0.9},
		{"Layu Fusarium", "Pembuluh batang berwarna coklat", 0.95},
		{"Layu Fusarium", "Daun rontok", 0.7},
		{"Layu Fusarium", "Pertumbuhan tanaman terhambat", 0.6},

		// Busuk Akar
		{"Busuk Akar", "Batang layu", 0.7},
		{"Busuk Akar", "Akar membusuk", 0.95},
		{"Busuk Akar", "Akar berwarna coklat kehitaman", 0.9},
		{"Busuk Akar", "Daun menguning", 0.6},
		{"Busuk Akar", "Pertumbuhan tanaman terhambat", 0.7},

		// Antraknosa
		{"Antraknosa", "Bercak hitam pada buah", 0.95},
		{"Antraknosa", "Buah membusuk", 0.85},
		{"Antraknosa", "Bercak coklat pada daun", 0.7},
		{"Antraknosa", "Buah keriput", 0.8},

		// Bercak Daun Cercospora
		{"Bercak Daun Cercospora", "Bercak coklat pada daun", 0.95},
		{"Bercak Daun Cercospora", "Daun menguning", 0.7},
		{"Bercak Daun Cercospora", "Daun rontok", 0.85},
		{"Bercak Daun Cercospora", "Pertumbuhan tanaman terhambat", 0.6},

		// Virus Kuning Keriting
		{"Virus Kuning Keriting", "Daun mengkerut dan keriting", 0.95},
		{"Virus Kuning Keriting", "Daun menguning", 0.9},
		{"Virus Kuning Keriting", "Pertumbuhan tanaman terhambat", 0.85},
		{"Virus Kuning Keriting", "Tanaman kerdil", 0.8},
		{"Virus Kuning Keriting", "Daun menebal", 0.75},
		{"Virus Kuning Keriting", "Bunga rontok", 0.7},

		// Layu Bakteri
		{"Layu Bakteri", "Batang layu", 0.9},
		{"Layu Bakteri", "Daun menguning", 0.8},
		{"Layu Bakteri", "Batang menghitam", 0.85},
		{"Layu Bakteri", "Pembuluh batang berwarna coklat", 0.9},
		{"Layu Bakteri", "Batang kering dan patah", 0.75},

		// Busuk Buah Phytophthora
		{"Busuk Buah Phytophthora", "Buah membusuk", 0.95},
		{"Busuk Buah Phytophthora", "Bercak hitam pada buah", 0.85},
		{"Busuk Buah Phytophthora", "Batang menghitam", 0.7},
		{"Busuk Buah Phytophthora", "Buah keriput", 0.8},

		// Embun Tepung
		{"Embun Tepung", "Bercak putih seperti tepung pada daun", 0.95},
		{"Embun Tepung", "Daun menguning", 0.7},
		{"Embun Tepung", "Pertumbuhan tanaman terhambat", 0.65},
		{"Embun Tepung", "Daun rontok", 0.6},

		// Serangan Lalat Buah
		{"Serangan Lalat Buah", "Buah berlubang", 0.95},
		{"Serangan Lalat Buah", "Buah membusuk", 0.85},
		{"Serangan Lalat Buah", "Buah keriput", 0.75},

		// Serangan Thrips
		{"Serangan Thrips", "Daun berbintik perak", 0.9},
		{"Serangan Thrips", "Daun mengkerut dan keriting", 0.85},
		{"Serangan Thrips", "Pertumbuhan tanaman terhambat", 0.7},
		{"Serangan Thrips", "Bunga rontok", 0.75},
	}

	for _, r := range relationships {
		var penyakitID, gejalaID int
		db.QueryRow("SELECT id FROM penyakit WHERE nama = ?", r.penyakit).Scan(&penyakitID)
		db.QueryRow("SELECT id FROM gejala WHERE nama = ?", r.gejala).Scan(&gejalaID)
		db.Exec("INSERT INTO penyakit_gejala (penyakit_id, gejala_id, cf_pakar) VALUES (?, ?, ?)",
			penyakitID, gejalaID, r.cf)
	}

	log.Println("Database seeded successfully")
}

func enableCORS(w http.ResponseWriter) {
	w.Header().Set("Access-Control-Allow-Origin", "*")
	w.Header().Set("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
	w.Header().Set("Access-Control-Allow-Headers", "Content-Type")
}

func getPenyakitHandler(w http.ResponseWriter, r *http.Request) {
	enableCORS(w)
	if r.Method == "OPTIONS" {
		return
	}

	rows, err := db.Query(`
		SELECT p.id, p.nama, g.id, g.nama, pg.cf_pakar
		FROM penyakit p
		LEFT JOIN penyakit_gejala pg ON p.id = pg.penyakit_id
		LEFT JOIN gejala g ON pg.gejala_id = g.id
		ORDER BY p.id
	`)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer rows.Close()

	penyakitMap := make(map[int]*Penyakit)

	for rows.Next() {
		var pID int
		var pNama string
		var gID sql.NullInt64
		var gNama sql.NullString
		var cf sql.NullFloat64

		rows.Scan(&pID, &pNama, &gID, &gNama, &cf)

		if _, exists := penyakitMap[pID]; !exists {
			penyakitMap[pID] = &Penyakit{
				ID:     pID,
				Nama:   pNama,
				Gejala: []Gejala{},
			}
		}

		if gID.Valid {
			penyakitMap[pID].Gejala = append(penyakitMap[pID].Gejala, Gejala{
				ID:   int(gID.Int64),
				Nama: gNama.String,
				CF:   cf.Float64,
			})
		}
	}

	// Convert map to slice
	penyakitList := []Penyakit{}
	for _, p := range penyakitMap {
		penyakitList = append(penyakitList, *p)
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(penyakitList)
}

func getGejalaHandler(w http.ResponseWriter, r *http.Request) {
	enableCORS(w)
	if r.Method == "OPTIONS" {
		return
	}

	rows, err := db.Query("SELECT id, nama FROM gejala ORDER BY id")
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer rows.Close()

	gejalaList := []Gejala{}
	for rows.Next() {
		var g Gejala
		rows.Scan(&g.ID, &g.Nama)
		gejalaList = append(gejalaList, g)
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(gejalaList)
}

func diagnosaHandler(w http.ResponseWriter, r *http.Request) {
	enableCORS(w)
	if r.Method == "OPTIONS" {
		return
	}

	if r.Method != "POST" {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	var req DiagnosaRequest
	err := json.NewDecoder(r.Body).Decode(&req)
	if err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}

	// Get all penyakit with their gejala
	rows, err := db.Query(`
		SELECT p.nama, g.nama, pg.cf_pakar
		FROM penyakit p
		JOIN penyakit_gejala pg ON p.id = pg.penyakit_id
		JOIN gejala g ON pg.gejala_id = g.id
	`)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	defer rows.Close()

	// Calculate CF for each penyakit
	hasil := make(map[string]float64)

	for rows.Next() {
		var penyakitNama, gejalaNama string
		var cfPakar float64

		rows.Scan(&penyakitNama, &gejalaNama, &cfPakar)

		// Get user's CF for this gejala
		cfUser, exists := req.InputGejala[gejalaNama]
		if !exists {
			cfUser = 0
		}

		// Calculate combined CF
		cf := cfPakar * cfUser

		// Combine with existing CF for this penyakit
		if existingCF, ok := hasil[penyakitNama]; ok {
			hasil[penyakitNama] = existingCF + cf*(1-existingCF)
		} else {
			hasil[penyakitNama] = cf
		}
	}

	// Find max CF
	var diagnosa string
	var maxCF float64
	for penyakit, cf := range hasil {
		if cf > maxCF {
			maxCF = cf
			diagnosa = penyakit
		}
	}

	response := DiagnosaResponse{
		Hasil:    hasil,
		Diagnosa: diagnosa,
		CF:       maxCF,
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(response)
}

func main() {
	initDB()
	defer db.Close()

	http.HandleFunc("/api/penyakit", getPenyakitHandler)
	http.HandleFunc("/api/gejala", getGejalaHandler)
	http.HandleFunc("/api/diagnosa", diagnosaHandler)

	fmt.Println("Server running on http://localhost:8080")
	log.Fatal(http.ListenAndServe(":8080", nil))
}
