import 'package:flutter/material.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  String? selectedCategory;
  String selectedPriority = "Normal";

  final List<Map<String, dynamic>> categories = [
    {"label": "Hardware", "icon": Icons.computer_rounded},
    {"label": "Software", "icon": Icons.code_rounded},
    {"label": "Jaringan", "icon": Icons.wifi_rounded},
    {"label": "Akun", "icon": Icons.manage_accounts_rounded},
    {"label": "Lainnya", "icon": Icons.more_horiz_rounded},
  ];

  final List<Map<String, dynamic>> priorities = [
    {"label": "Rendah", "color": Color(0xFF00C896)},
    {"label": "Normal", "color": Color(0xFF3D8EFF)},
    {"label": "Tinggi", "color": Color(0xFFFF9500)},
    {"label": "Kritis", "color": Color(0xFFFF4D6D)},
  ];

  bool get _isValid =>
      titleController.text.trim().isNotEmpty &&
      descController.text.trim().isNotEmpty &&
      selectedCategory != null;

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          backgroundColor: const Color(0xFF2A1520),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: const Row(
            children: [
              Icon(Icons.warning_rounded, color: Color(0xFFFF4D6D), size: 18),
              SizedBox(width: 10),
              Text(
                "Lengkapi semua field terlebih dahulu",
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        backgroundColor: const Color(0xFF1E2D3D),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded,
                color: Color(0xFF00C896), size: 18),
            SizedBox(width: 10),
            Text(
              "Tiket berhasil dibuat!",
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ],
        ),
        duration: const Duration(seconds: 1),
      ),
    );

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1621),
      body: SafeArea(
        child: Column(
          children: [
            // ── HEADER ──────────────────────────────────────────────────
            _buildHeader(context),

            // ── FORM ─────────────────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul
                    _sectionLabel("JUDUL TIKET"),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: titleController,
                      hint: "Contoh: Laptop tidak bisa menyala",
                      icon: Icons.title_rounded,
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 24),

                    // Kategori
                    _sectionLabel("KATEGORI"),
                    const SizedBox(height: 10),
                    _buildCategoryGrid(),

                    const SizedBox(height: 24),

                    // Prioritas
                    _sectionLabel("PRIORITAS"),
                    const SizedBox(height: 10),
                    _buildPriorityRow(),

                    const SizedBox(height: 24),

                    // Deskripsi
                    _sectionLabel("DESKRIPSI"),
                    const SizedBox(height: 10),
                    _buildTextArea(),

                    const SizedBox(height: 32),

                    // Submit button
                    _buildSubmitButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── HEADER ────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 16,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Buat Tiket",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                "Helpdesk Ticketing System",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF3D8EFF),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── SECTION LABEL ─────────────────────────────────────────────────────────
  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.5,
        color: Colors.white.withValues(alpha: 0.35),
      ),
    );
  }

  // ── TEXT FIELD ────────────────────────────────────────────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161F2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.25),
            fontSize: 14,
          ),
          prefixIcon: Icon(icon,
              size: 18, color: Colors.white.withValues(alpha: 0.3)),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ── CATEGORY GRID ─────────────────────────────────────────────────────────
  Widget _buildCategoryGrid() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: categories.map((cat) {
        final isSelected = selectedCategory == cat["label"];
        return GestureDetector(
          onTap: () => setState(() => selectedCategory = cat["label"]),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF3D8EFF).withValues(alpha: 0.15)
                  : const Color(0xFF161F2E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF3D8EFF).withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.07),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  cat["icon"] as IconData,
                  size: 15,
                  color: isSelected
                      ? const Color(0xFF3D8EFF)
                      : Colors.white.withValues(alpha: 0.35),
                ),
                const SizedBox(width: 7),
                Text(
                  cat["label"] as String,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF3D8EFF)
                        : Colors.white.withValues(alpha: 0.45),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── PRIORITY ROW ──────────────────────────────────────────────────────────
  Widget _buildPriorityRow() {
    return Row(
      children: priorities.map((p) {
        final isSelected = selectedPriority == p["label"];
        final color = p["color"] as Color;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedPriority = p["label"]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(
                  right: p["label"] != "Kritis" ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.15)
                    : const Color(0xFF161F2E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? color.withValues(alpha: 0.5)
                      : Colors.white.withValues(alpha: 0.07),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? color
                          : color.withValues(alpha: 0.3),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    p["label"] as String,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected
                          ? color
                          : Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── TEXT AREA ─────────────────────────────────────────────────────────────
  Widget _buildTextArea() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161F2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: TextField(
        controller: descController,
        maxLines: 5,
        onChanged: (_) => setState(() {}),
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText:
              "Jelaskan masalah yang kamu alami secara detail...",
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.25),
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  // ── SUBMIT BUTTON ─────────────────────────────────────────────────────────
  Widget _buildSubmitButton() {
    final ready = _isValid;
    return GestureDetector(
      onTap: _submit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: ready
              ? const LinearGradient(
                  colors: [Color(0xFF3D8EFF), Color(0xFF7B5EFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: ready ? null : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          boxShadow: ready
              ? [
                  BoxShadow(
                    color: const Color(0xFF3D8EFF).withValues(alpha: 0.35),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.send_rounded,
              size: 18,
              color: ready
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.2),
            ),
            const SizedBox(width: 10),
            Text(
              "Submit Tiket",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: ready
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}