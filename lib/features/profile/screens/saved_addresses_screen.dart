import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:bookingyard/core/widgets/top_banner.dart';
import '../data/models/address_model.dart';
import '../providers/address_provider.dart';
import '../../../../core/theme/app_colors.dart';

class SavedAddressesScreen extends ConsumerStatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  ConsumerState<SavedAddressesScreen> createState() =>
      _SavedAddressesScreenState();
}

class _SavedAddressesScreenState
    extends ConsumerState<SavedAddressesScreen> {

  bool showForm = false;
  String type = "home";
  String? editingId;

  final labelCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(addressListProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    final card = isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard;

    final addresses = ref.watch(addressListProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF0B1F3A)   // dark blue card
            : null,
        elevation: 0,
        title: const Text("Saved Addresses"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // USE CURRENT LOCATION
          CustomPaint(
            painter: DashedBorderPainter(theme.colorScheme.primary.withValues(alpha: 0.35)),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.near_me_outlined,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Use Current Location",
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "Dadri",
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ADD ADDRESS BUTTON
          Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.35),
                width: 1.4,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                setState(() => showForm = true);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: theme.iconTheme.color),
                  const SizedBox(width: 8),
                  Text(
                    "Add New Address",
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          if (showForm) _buildForm(card),

          if (addresses.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 120),
              child: Column(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 50,
                    color: theme.iconTheme.color,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "No saved addresses yet",
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),

          ...addresses.map((e) => _addressTile(e, card))
        ],
      ),
    );
  }


  Widget _buildForm(Color card) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isLight
              ? Colors.black.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // TITLE
          Text(
            "Add New Address",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 16),

          // ADDRESS TYPE BUTTONS
          Row(
            children: [
              _typeButton("home", Icons.home_outlined, "Home"),
              _typeButton("work", Icons.work_outline, "Work"),
              _typeButton("other", Icons.location_on_outlined, "Other"),
            ],
          ),

          const SizedBox(height: 16),

          // LABEL INPUT
          TextField(
            controller: labelCtrl,
            decoration: InputDecoration(
              hintText: "Label (e.g., Mom's House)",
              hintStyle: TextStyle(
                color: Colors.grey.shade500,
              ),
              filled: true,
              fillColor: isLight
                  ? const Color(0xFFF9FAFB)
                  : const Color(0xFF020617),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ADDRESS INPUT
          TextField(
            controller: addressCtrl,
            decoration: InputDecoration(
              hintText: "Full Address",
              hintStyle: TextStyle(
                color: Colors.grey.shade500,
              ),
              filled: true,
              fillColor: isLight
                  ? const Color(0xFFF9FAFB)
                  : const Color(0xFF020617),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [

              // CANCEL
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: theme.colorScheme.primary.withValues(alpha: 0.35),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  onPressed: () {
                    setState(() => showForm = false);
                  },
                  child: const Text("Cancel"),
                ),
              ),

              const SizedBox(width: 12),

              // SAVE
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  onPressed: _save,
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _typeButton(String t, IconData icon, String label) {

    final theme = Theme.of(context);
    final selected = type == t;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right:10),
        child: GestureDetector(
          onTap: () {
            setState(() => type = t);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: selected
                      ? Colors.white
                      : Colors.grey.shade500,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: selected
                        ? Colors.white
                        : Colors.grey.shade500,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _addressTile(AddressModel address, Color card) {

    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              address.type == "home"
                  ? Icons.home_outlined
                  : address.type == "work"
                  ? Icons.work_outline
                  : Icons.location_on_outlined,
              color: theme.colorScheme.primary,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      address.label,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    if (address.isDefault) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary
                              .withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Default",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      )
                    ]
                  ],
                ),
                Text(
                  address.address,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),

          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert,
              color: theme.iconTheme.color,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: theme.colorScheme.primary.withValues(alpha: 0.4),
              ),
            ),
            color: theme.brightness == Brightness.light
                ? const Color(0xFFF7F8FA)
                : const Color(0xFF1A1A1A),


            elevation: 4,
            onSelected: (value) {

              if (value == "default") {
                ref.read(addressListProvider.notifier)
                    .setDefault(address.id);
              }

              if (value == "edit") {
                _editAddress(address);
              }

              if (value == "delete") {
                ref.read(addressListProvider.notifier)
                    .delete(address.id);
              }

            },
            itemBuilder: (context) => [

              PopupMenuItem(
                value: "default",
                child: Row(
                  children: [
                    Icon(
                      Icons.check,
                      size: 18,
                      color: theme.iconTheme.color,
                    ),
                    const SizedBox(width: 10),
                    const Text("Set Default"),
                  ],
                ),
              ),

              PopupMenuItem(
                value: "edit",
                child: Row(
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: theme.iconTheme.color,
                    ),
                    const SizedBox(width: 10),
                    const Text("Edit"),
                  ],
                ),
              ),

              PopupMenuItem(
                value: "delete",
                child: Row(
                  children: const [
                    Icon(
                      Icons.delete_outline,
                      size: 18,
                      color: Colors.red,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Delete",
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),

            ],
          )
        ],
      ),
    );
  }

  void _save() {

    if (labelCtrl.text.isEmpty ||
        addressCtrl.text.isEmpty) {

      TopBanner.warning(
        context,
        message: 'Please fill all fields',
      );
      return;
    }

    if (editingId != null) {

      ref.read(addressListProvider.notifier)
          .delete(editingId!);
    }

    final address = AddressModel(
      id: const Uuid().v4(),
      label: labelCtrl.text,
      address: addressCtrl.text,
      type: type,
    );

    ref.read(addressListProvider.notifier).add(address);

    setState(() {
      editingId = null;
      showForm = false;
      labelCtrl.clear();
      addressCtrl.clear();
    });
  }

  void _editAddress(AddressModel address) {

    setState(() {

      editingId = address.id;

      showForm = true;

      labelCtrl.text = address.label;
      addressCtrl.text = address.address;

      type = address.type;

    });
  }

}


class DashedBorderPainter extends CustomPainter {

  final Color color;

  DashedBorderPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 6;
    const dashSpace = 4;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(18),
    );

    final path = Path()..addRRect(rect);

    final metrics = path.computeMetrics().first;

    double distance = 0;

    while (distance < metrics.length) {
      final next = distance + dashWidth;
      canvas.drawPath(
        metrics.extractPath(distance, next),
        paint,
      );
      distance = next + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}