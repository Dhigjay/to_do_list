import 'package:flutter/material.dart';

void main() {
  runApp(const DayFlowApp());
}

class DayFlowApp extends StatelessWidget {
  const DayFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DayFlow UI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'sans-serif', // Gunakan font bawaan yang bersih
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil ukuran layar untuk responsivitas
    final size = MediaQuery.of(context).size;
    final double paddingHorizontal = size.width * 0.06;

    return Scaffold(
      // Background utama sesuai permintaan (#E491C9 atau pastel ungu yang serasi)
      backgroundColor: const Color(0xFFD7BCE8), // Ungu pastel yang lebih lembut agar mata nyaman
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              
              // --- BAGIAN ATAS: TANGGAL + HARI ---
              Container(
                width: size.width * 0.6,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.black12),
                ),
                child: const Text(
                  "Senin, 15 April 2026", // Placeholder Tanggal + Hari
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- DROPDOWN SCHEDULE ---
              _buildDropdownHeader("Schedule (5)", true),

              const SizedBox(height: 10),

              // --- DAFTAR SCHEDULE (5 ITEM) ---
              // Menggunakan ListView.builder atau manual untuk kontrol desain
              Column(
                children: List.generate(5, (index) => _buildTaskCard(isComplete: false)),
              ),

              const SizedBox(height: 20),

              // --- DROPDOWN COMPLETE ---
              _buildDropdownHeader("Complete (2)", false),

              const SizedBox(height: 10),

              // --- DAFTAR COMPLETE (2 ITEM) ---
              Column(
                children: List.generate(2, (index) => _buildTaskCard(isComplete: true)),
              ),
              
              const SizedBox(height: 100), // Spacer agar tidak tertutup Bottom Nav
            ],
          ),
        ),
      ),

      // --- BOTTOM NAVIGATION BAR CUSTOM ---
      bottomNavigationBar: _buildBottomNav(size),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, size: 30, color: Colors.black),
      ),
    );
  }

  // Widget Header Dropdown
  Widget _buildDropdownHeader(String title, bool isOpen) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.05),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const Icon(Icons.keyboard_arrow_down, size: 20),
            ],
          ),
        ),
      ],
    );
  }

  // Widget Card Tugas (Task Card)
  Widget _buildTaskCard({required bool isComplete}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black, width: 1.2), // Border hitam tipis tegas
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bulatan hitam kecil di kiri
          Container(
            height: 10,
            width: 10,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          
          // Placeholder teks tengah (opsional agar tidak terlalu kosong)
          const Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(), // Kosong sesuai wireframe
            ),
          ),

          // Sisi kanan: Bulatan abu atau Ikon Centang
          isComplete
              ? const Icon(Icons.check_circle, color: Colors.black54, size: 24)
              : Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                ),
        ],
      ),
    );
  }

  // Widget Bottom Navigation
  Widget _buildBottomNav(Size size) {
    return BottomAppBar(
      color: Colors.white,
      notchMargin: 8,
      shape: const CircularNotchedRectangle(),
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Icon Home dengan indikator garis di atas
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 30,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 4),
                const Icon(Icons.home_filled, color: Colors.black),
              ],
            ),
            
            const SizedBox(width: 40), // Space untuk Floating Action Button

            // Icon Profile / Settings
            const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 7), // Penyeimbang agar sejajar
                Icon(Icons.person_outline, color: Colors.black45),
              ],
            ),
          ],
        ),
      ),
    );
  }
}