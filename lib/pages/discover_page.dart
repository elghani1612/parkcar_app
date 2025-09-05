import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:parkcar/theme/app_palette.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkcar/widgets/hero_widget.dart';
import 'package:parkcar/widgets/in_progress_widget.dart';
import 'package:parkcar/widgets/nearby_parking_widget.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      bottomNavigationBar: buildBottomNavigationBar(),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            HeroWidget(),
            Gap(20),
            InProgressWidget(),
            Gap(20),
            NearbyParkingWidget(),
          ],
        ),
      ),
    );
  }

  BottomNavigationBar buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppPallete.white,
      selectedItemColor: AppPallete.colorPrimary,
      unselectedItemColor: AppPallete.colorGray,
      showUnselectedLabels: true,
      selectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      items: [
        buildBottomNavigationBarItem(
            icon: 'assets/svgs/discover.svg',
            label:'Discover'
        ),
        buildBottomNavigationBarItem(
            icon: 'assets/svgs/order.svg',
            label:'Orders'
        ),
        buildBottomNavigationBarItem(
            icon: 'assets/svgs/wallet.svg',
            label:'Wallet'
        ),
        buildBottomNavigationBarItem(
            icon: 'assets/svgs/setting.svg',
            label:'Setting'
        ),

      ],
    );
  }

  BottomNavigationBarItem buildBottomNavigationBarItem(
  {required String label, required String icon,})
  {


    return BottomNavigationBarItem(
        icon: SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(
            AppPallete.colorGray,
            BlendMode.srcIn,
          ),
        ),
        activeIcon: SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(
            AppPallete.colorPrimary,
            BlendMode.srcIn,
          ),
        ),
        label: label,
      );
  }
}
