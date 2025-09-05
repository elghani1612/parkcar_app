import 'package:flutter/material.dart';
import 'package:parkcar/theme/app_palette.dart';
import 'package:parkcar/widgets/container_widget.dart';

class NearbyParkingWidget extends StatelessWidget {
  const NearbyParkingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      title: "Nearby\nParking Spot",
      actionText: "View All",
      onActionTap: () {},
      child: NearbyParkingItem(),
    );
  }
}


class NearbyParkingItem extends StatelessWidget {
  const NearbyParkingItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppPallete.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Container(
                height: 100,
                width: 170,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Container(
                    child: Text("OFF 55%")
                ),
            ),
            Text("Nearby"),
          ],
        )
    );
  }
}
