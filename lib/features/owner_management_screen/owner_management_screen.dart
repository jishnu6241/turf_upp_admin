import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:turfupp_admin/features/owner_management_screen/bloc/owner_management_bloc.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

// ── Main Screen ─────────────────────────────────────────────

class OwnerManagementScreen extends StatefulWidget {
  const OwnerManagementScreen({super.key});

  @override
  State<OwnerManagementScreen> createState() => _OwnerManagementScreenState();
}

class _OwnerManagementScreenState extends State<OwnerManagementScreen> {
  final OwnerManagementBloc _ownerManagementBloc = OwnerManagementBloc();
  List owners = [];

  @override
  void initState() {
    _ownerManagementBloc.add(GetOwnerManagementEvent(searchQuery: ''));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _ownerManagementBloc,
      child: BlocConsumer<OwnerManagementBloc, OwnerManagementState>(
        listener: (context, state) {
          if (state is OwnerManagementGetSuccessState) {
            owners = state.ownerList;
          }
        },
        builder: (context, state) {
          return Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.95,
              ),
              itemCount: owners.length,
              itemBuilder: (context, index) {
                return OwnerCard(owner: owners[index]);
              },
            ),
          );
        },
      ),
    );
  }
}

// ── Owner Card ──────────────────────────────────────────────

class OwnerCard extends StatelessWidget {
  final Map<String, dynamic> owner;

  const OwnerCard({super.key, required this.owner});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: secondaryColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Header
          _OwnerStatusHeader(),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Owner Information
                  _OwnerInfoRow(),

                  const SizedBox(height: 18),

                  _InfoRow(label: 'Email', value: owner['email']),

                  const SizedBox(height: 10),

                  _InfoRow(label: 'Phone', value: owner['phone']),

                  const SizedBox(height: 10),

                  _InfoRow(label: 'Joined', value: owner['joined']),

                  const SizedBox(height: 16),

                  // Turf Information
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.03),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.sports_soccer_rounded,
                          color: Color(0xFF06B6D4),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Total Turfs',
                            style: TextStyle(
                              color: Colors.white.withOpacity(.85),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const Text(
                          '03',
                          style: TextStyle(
                            color: Color(0xFF06B6D4),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),

          const Divider(height: 1, color: Colors.white10),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: _CardButton(
                    label: 'Owner Details',
                    icon: Icons.person_search_rounded,
                    onTap: () {},
                  ),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: _CardButton(
                    label: 'Deactivate',
                    icon: Icons.block_rounded,
                    isDanger: true,
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Status Header ───────────────────────────────────────────

class _OwnerStatusHeader extends StatelessWidget {
  const _OwnerStatusHeader();

  @override
  Widget build(BuildContext context) {
    const color = Color(0xFF059669);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.07)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),

          const Text(
            'Active',
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          Text(
            'OWN001',
            style: TextStyle(
              color: Colors.white.withOpacity(0.35),
              fontSize: 9,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Owner Information Row ───────────────────────────────────

class _OwnerInfoRow extends StatelessWidget {
  const _OwnerInfoRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF06B6D4).withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'J',
              style: TextStyle(
                color: Color(0xFF06B6D4),
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'John Doe',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Turf Owner',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Info Row ────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.45), fontSize: 10),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Action Buttons ──────────────────────────────────────────

class _CardButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDanger;
  final VoidCallback onTap;

  const _CardButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: isDanger
              ? secondaryColor.withOpacity(0.06)
              : Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: isDanger
                ? const Color(0xFFDC2626)
                : Colors.white.withOpacity(0.12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isDanger ? const Color(0xFFDC2626) : Colors.white,
              size: 11,
            ),
            const SizedBox(width: 3),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isDanger ? const Color(0xFFDC2626) : Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
