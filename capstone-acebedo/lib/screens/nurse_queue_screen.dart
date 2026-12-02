
import 'package:flutter/material.dart';

import '../models/clinic_visit.dart';
import '../services/firestore_service.dart';
import '../widgets/visit_card.dart';

class NurseQueueScreen extends StatelessWidget {
  const NurseQueueScreen({super.key});

  static final FirestoreService firestoreService = FirestoreService();

  Future<void> markAsAttended(
    BuildContext context,
    ClinicVisit visit,
  ) async {
    if (visit.id == null) return;

    try {
      await firestoreService.markAsAttended(visit.id!);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit marked as attended.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to update visit: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> deleteVisit(
    BuildContext context,
    ClinicVisit visit,
  ) async {
    if (visit.id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Clinic Visit?'),
          content: const Text(
            'Are you sure you want to delete this clinic visit? '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await firestoreService.deleteVisit(visit.id!);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Clinic visit deleted successfully.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to delete visit: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Clinic Visit Log',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(
              Icons.local_hospital_rounded,
              color: Color(0xFF00897B),
              size: 26,
            ),
          ),
        ],
      ),
      body: StreamBuilder<List<ClinicVisit>>(
        stream: firestoreService.getVisits(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _buildMessage(
              icon: Icons.error_outline,
              message: 'Unable to load the clinic queue.',
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF00897B),
              ),
            );
          }

          final visits = snapshot.data ?? [];

          final waitingVisits =
              visits.where((visit) => !visit.attended).toList();

          final attendedVisits =
              visits.where((visit) => visit.attended).toList();

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Nurse Dashboard',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF263238),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Monitor student clinic visits and manage the queue.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Summary cards
                          LayoutBuilder(
                            builder: (context, cardConstraints) {
                              final isWide =
                                  cardConstraints.maxWidth >= 500;

                              if (isWide) {
                                return Row(
                                  children: [
                                    Expanded(
                                      child: _buildCountCard(
                                        title: 'Waiting',
                                        count: waitingVisits.length,
                                        icon: Icons.hourglass_top_rounded,
                                        color: const Color(0xFFE69A28),
                                        background:
                                            const Color(0xFFFFF4DF),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildCountCard(
                                        title: 'Attended',
                                        count: attendedVisits.length,
                                        icon: Icons.check_circle_outline,
                                        color: const Color(0xFF26966C),
                                        background:
                                            const Color(0xFFE4F5EC),
                                      ),
                                    ),
                                  ],
                                );
                              }

                              return Column(
                                children: [
                                  _buildCountCard(
                                    title: 'Waiting',
                                    count: waitingVisits.length,
                                    icon: Icons.hourglass_top_rounded,
                                    color: const Color(0xFFE69A28),
                                    background: const Color(0xFFFFF4DF),
                                  ),
                                  const SizedBox(height: 12),
                                  _buildCountCard(
                                    title: 'Attended',
                                    count: attendedVisits.length,
                                    icon: Icons.check_circle_outline,
                                    color: const Color(0xFF26966C),
                                    background: const Color(0xFFE4F5EC),
                                  ),
                                ],
                              );
                            },
                          ),

                          const SizedBox(height: 32),

                          // Waiting queue
                          _buildSectionHeading(
                            'Waiting Queue',
                            waitingVisits.length,
                            const Color(0xFFE69A28),
                          ),

                          const SizedBox(height: 14),

                          if (waitingVisits.isEmpty)
                            _buildMessage(
                              icon: Icons.inbox_outlined,
                              message: 'No students in the waiting queue.',
                            )
                          else
                            ...waitingVisits.map(
                              (visit) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: VisitCard(
                                  visit: visit,
                                  onAttended: () =>
                                      markAsAttended(context, visit),
                                  onDelete: () =>
                                      deleteVisit(context, visit),
                                ),
                              ),
                            ),

                          const SizedBox(height: 28),

                          // Attended visits
                          _buildSectionHeading(
                            'Attended Visits',
                            attendedVisits.length,
                            const Color(0xFF26966C),
                          ),

                          const SizedBox(height: 14),

                          if (attendedVisits.isEmpty)
                            _buildMessage(
                              icon: Icons.task_alt_rounded,
                              message: 'No attended visits yet.',
                            )
                          else
                            ...attendedVisits.map(
                              (visit) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: VisitCard(
                                  visit: visit,
                                  onDelete: () =>
                                      deleteVisit(context, visit),
                                ),
                              ),
                            ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildCountCard({
    required String title,
    required int count,
    required IconData icon,
    required Color color,
    required Color background,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE4ECE9),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 27,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading(
    String title,
    int count,
    Color color,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263238),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessage({
    required IconData icon,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE4ECE9),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 36,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
