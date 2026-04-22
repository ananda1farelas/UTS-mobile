import 'package:flutter/material.dart';
import '../../models/ticket_model.dart';

class TicketDetailScreen extends StatefulWidget {
  final Ticket ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late String status;
  int? selectedStepIndex;

  final List<String> steps = ["Open", "In Progress", "Closed"];
  final List<String> stepLabels = ["Tiket Dibuat", "Diproses", "Selesai"];

  static const _stepConfig = {
    0: (
      color: Color(0xFFFF4D6D),
      bg: Color(0xFF2A1520),
      icon: Icons.radio_button_unchecked_rounded,
    ),
    1: (
      color: Color(0xFFFF9500),
      bg: Color(0xFF241C0F),
      icon: Icons.autorenew_rounded,
    ),
    2: (
      color: Color(0xFF00C896),
      bg: Color(0xFF0E2420),
      icon: Icons.check_circle_outline_rounded,
    ),
  };

  @override
  void initState() {
    super.initState();
    status = widget.ticket.status;
  }

  int get currentStepIndex => steps.indexOf(status);

  Color get statusColor {
    if (status == "Closed") return const Color(0xFF00C896);
    if (status == "In Progress") return const Color(0xFFFF9500);
    return const Color(0xFFFF4D6D);
  }

  Color get statusBg {
    if (status == "Closed") return const Color(0xFF0E2420);
    if (status == "In Progress") return const Color(0xFF241C0F);
    return const Color(0xFF2A1520);
  }

  void _updateStatus(int index) {
    setState(() {
      status = steps[index];
      selectedStepIndex = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        backgroundColor: const Color(0xFF1E2D3D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Color(0xFF00C896), size: 18),
            const SizedBox(width: 10),
            Text(
              "Status diperbarui ke: ${steps[index]}",
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ],
        ),
        duration: const Duration(seconds: 1),
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) Navigator.pop(context, steps[index]);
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

            // ── SCROLLABLE BODY ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title card
                    _buildTitleCard(),

                    const SizedBox(height: 24),

                    // Description
                    _buildDescriptionCard(),

                    const SizedBox(height: 28),

                    // Tracking label
                    Text(
                      "TRACKING STATUS",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.5,
                        color: Colors.white.withValues(alpha: 0.35),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Timeline
                    _buildTimeline(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context, status),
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
                "Detail Tiket",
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

  Widget _buildTitleCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161F2E),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  Icons.confirmation_number_rounded,
                  color: statusColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.ticket.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Status badge
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: statusColor,
                  ),
                ),
                const SizedBox(width: 7),
                Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161F2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "DESKRIPSI",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.ticket.description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161F2E),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        children: List.generate(steps.length, (index) {
          return _buildTimelineStep(index);
        }),
      ),
    );
  }

  Widget _buildTimelineStep(int index) {
    final isDone = index <= currentStepIndex;
    final isCurrent = index == currentStepIndex;
    final isSelected = selectedStepIndex == index;
    final cfg = _stepConfig[index]!;
    final isLast = index == steps.length - 1;

    return GestureDetector(
      onTap: () => setState(() {
        selectedStepIndex = isSelected ? null : index;
      }),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── LEFT: dot + line ────────────────────────────────────────
          SizedBox(
            width: 36,
            child: Column(
              children: [
                // Dot
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isDone
                        ? cfg.color.withValues(alpha: 0.15)
                        : Colors.white.withValues(alpha: 0.04),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone
                          ? cfg.color.withValues(alpha: 0.5)
                          : Colors.white.withValues(alpha: 0.1),
                      width: isCurrent ? 2 : 1,
                    ),
                  ),
                  child: Icon(
                    isDone ? Icons.check_rounded : cfg.icon,
                    size: 16,
                    color: isDone
                        ? cfg.color
                        : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                // Connector line
                if (!isLast)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 2,
                    height: isSelected ? 80 : 36,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: isDone
                          ? cfg.color.withValues(alpha: 0.4)
                          : Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 14),

          // ── RIGHT: label + action ────────────────────────────────────
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : (isSelected ? 0 : 8),
                top: 6,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        stepLabels[index],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isDone
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isDone
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                      if (isCurrent) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: cfg.color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Aktif",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: cfg.color,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),

                  // Expanded content when selected
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: isSelected
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10, bottom: 8),
                            child: isDone
                                ? Row(
                                    children: [
                                      Icon(Icons.check_circle_rounded,
                                          size: 14, color: cfg.color),
                                      const SizedBox(width: 6),
                                      Text(
                                        isCurrent
                                            ? "Status saat ini"
                                            : "Sudah selesai",
                                        style: TextStyle(
                                          color: cfg.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                : GestureDetector(
                                    onTap: () => _updateStatus(index),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 10),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            cfg.color.withValues(alpha: 0.2),
                                            cfg.color.withValues(alpha: 0.08),
                                          ],
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12),
                                        border: Border.all(
                                          color:
                                              cfg.color.withValues(alpha: 0.4),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.update_rounded,
                                              size: 15, color: cfg.color),
                                          const SizedBox(width: 8),
                                          Text(
                                            "Update ke ${steps[index]}",
                                            style: TextStyle(
                                              color: cfg.color,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                          )
                        : const SizedBox.shrink(),
                  ),

                  // Spacing before line (non-last, non-selected)
                  if (!isLast && !isSelected) const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}