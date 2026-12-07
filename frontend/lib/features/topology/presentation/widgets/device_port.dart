import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:robnett_labs/core/themes/app_design_constants.dart';
import 'package:robnett_labs/core/themes/app_theme_extension.dart';
import 'package:robnett_labs/features/topology/domain/models/network_port.dart';

class DevicePortWidget extends StatelessWidget {
  final NetworkPort port;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback? onTap;

  const DevicePortWidget({
    super.key,
    required this.port,
    required this.accentColor,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Tooltip(
      message: port.name,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                width: 52,
                height: 60,
                decoration: BoxDecoration(
                  color: isSelected ? colors.mutedAccent : colors.canvas,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? colors.secondary : accentColor,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/devices/ethernet_port.svg',
                      width: 40,
                      height: 40,
                      colorFilter: ColorFilter.mode(
                        accentColor,
                        BlendMode.srcIn,
                      ),
                    ),

                    // Connection indicator
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: port.isConnected
                              ? colors.online
                              : colors.offline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppDesignConstants.sizedBox,

              // Port name
              Text(
                port.shortName,
                style: context.textTheme.bodySmall?.copyWith(
                  fontSize: 9,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
