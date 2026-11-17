import 'package:flutter/material.dart';
import 'package:turfupp_admin/custom_wigets/custom_button.dart';
import 'package:turfupp_admin/features/owner_turf_screen/add_turf.dart';
import 'package:turfupp_admin/features/turf_details/turf_details.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

class OwnerTurfScreen extends StatelessWidget {
  final List<Map<String, dynamic>> turfs;
  final String selectedFilter;
  final String searchQuery;

  const OwnerTurfScreen({
    super.key,
    required this.turfs,
    required this.selectedFilter,
    required this.searchQuery,
  });

  List<Map<String, dynamic>> get _filteredTurfs {
    List<Map<String, dynamic>> filtered = turfs;

    // Apply status filter
    if (selectedFilter == 'Active') {
      filtered = filtered.where((turf) => turf['isActive'] == true).toList();
    } else if (selectedFilter == 'Inactive') {
      filtered = filtered.where((turf) => turf['isActive'] == false).toList();
    }

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((turf) {
        final name = (turf['turfName'] ?? '').toString().toLowerCase();
        final owner = (turf['ownerName'] ?? '').toString().toLowerCase();
        final id = (turf['turfId'] ?? '').toString().toLowerCase();
        final query = searchQuery.toLowerCase();
        return name.contains(query) ||
            owner.contains(query) ||
            id.contains(query);
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return _filteredTurfs.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 64, color: Colors.grey[600]),
                const SizedBox(height: 16),
                Text(
                  'No turfs found',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Try adjusting your search or filters',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(
                    onPressed: () async {
                      final result = await showDialog<Map<String, dynamic>>(
                        context: context,
                        builder: (context) => const AddTurfDialog(),
                      );

                      if (result != null) {
                        debugPrint('New Turf: $result');
                      }
                    },

                    label: 'Add Turf',
                    icon: Icons.add,
                    inverse: true,
                    text: 'hghg',
                    color: primaryColor,
                  ),
                ],
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: _filteredTurfs.length,
                  itemBuilder: (context, index) =>
                      TurfCard(turf: _filteredTurfs[index]),
                ),
              ),
            ],
          );
  }
}

class TurfCard extends StatefulWidget {
  final Map<String, dynamic> turf;

  const TurfCard({super.key, required this.turf});

  @override
  State<TurfCard> createState() => _TurfCardState();
}

class _TurfCardState extends State<TurfCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // Data extraction with defaults
    final String name = widget.turf['turfName'] ?? 'Unnamed Turf';
    final String owner = widget.turf['ownerName'] ?? 'No Owner';
    final String id = widget.turf['turfId'] ?? 'ID-000';
    final int online = widget.turf['onlineBookings'] ?? 0;
    final int offline = widget.turf['offlineBookings'] ?? 0;
    final bool isActive = widget.turf['isActive'] ?? true;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: _isHovered
            ? Matrix4.translationValues(0, -8, 0)
            : Matrix4.identity(),

        //padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: secondaryColor.withOpacity(0.4),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered ? primaryColor : Colors.white.withOpacity(0.08),
            width: 1.5,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TurfDetailsScreen(turf: widget.turf),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TOP SECTION: ID & STATUS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '#$id',
                      style: TextStyle(
                        color: primaryColor.withOpacity(0.8),
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    _StatusBadge(isActive: isActive),
                  ],
                ),
                const SizedBox(height: 20),

                // MIDDLE SECTION: NAME & OWNER
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.person, size: 14, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(
                      owner,
                      style: TextStyle(color: Colors.grey[500], fontSize: 13),
                    ),
                  ],
                ),
                Spacer(),
                // STATS SECTION
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                        label: 'Online',
                        value: online,
                        color: Colors.greenAccent,
                      ),
                      Container(width: 1, height: 20, color: Colors.white10),
                      _StatItem(
                        label: 'Offline',
                        value: offline,
                        color: Colors.orangeAccent,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // FOOTER
                Center(
                  child: Text(
                    'Tap to manage',
                    style: TextStyle(
                      color: _isHovered ? Colors.white : Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Glass-style Status Badge
class _StatusBadge extends StatelessWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: isActive
              ? Colors.greenAccent.withOpacity(0.5)
              : Colors.redAccent.withOpacity(0.5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isActive ? 'Active' : 'Inactive',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.green : Colors.red,
        ),
      ),
    );
  }
}

// Small Sub-helper component for Stats
class _StatItem extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.white54,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
