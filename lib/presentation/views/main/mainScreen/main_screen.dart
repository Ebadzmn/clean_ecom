// import 'package:clean_e_commarce/core/constants/nav_bar_items.dart';
// import 'package:clean_e_commarce/presentation/blocs/navbar/nav_bar_bloc.dart';
// import 'package:clean_e_commarce/presentation/views/injection_container.dart';
// import 'package:clean_e_commarce/presentation/views/main/cart/cartList_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/category/categoryViews2.dart';
// import 'package:clean_e_commarce/presentation/views/main/home/home_page.dart';
// import 'package:clean_e_commarce/presentation/views/main/wishList/wishList_page.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';

// class MainScreen extends StatelessWidget {
//   MainScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => sl<NavBarBloc>(),
//       child: BlocBuilder<NavBarBloc, NavBarState>(builder: (context, state) {
//         // final List<Widget> pages = [
//         //   HomePage(),
//         //   CategoryScreen(),
//         //   CartlistPage(),
//         //   WishlistPage()
//         // ];

//          // Update routes
//               switch (index) {
//                 case 0:
//                   context.go('/homepage');
//                   break;
//                 case 1:
//                   context.go('/categoryPage');
//                   break;
//                 case 2:
//                   context.go('/cartListPage');
//                   break;
//                 case 3:
//                   context.go('/wishListPage');
//                   break;
//               }

//         return Scaffold(
//           body: pages[state.currentIndex],
//           bottomNavigationBar: BottomNavigationBar(
//             items: bottomNavBarItems,
//             currentIndex: state.currentIndex,
//             onTap: (index) {
//               context.read<NavBarBloc>().add(ChangeTabEvent(index));
//             },
//             selectedItemColor: Colors.blue,
//             unselectedItemColor: Colors.grey,
//             type: BottomNavigationBarType.fixed,
//           ),
//         );
//       }),
//     );
//   }
// }

import 'package:clean_e_commarce/core/constants/nav_bar_items.dart';
import 'package:clean_e_commarce/presentation/blocs/navbar/nav_bar_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainNavigationShell extends StatelessWidget {
  final Widget child;
  const MainNavigationShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavBarBloc, NavBarState>(
      builder: (context, state) {
        return Scaffold(
          body: child,
          bottomNavigationBar: BottomNavigationBar(
            items: bottomNavBarItems,
            currentIndex: state.currentIndex,
            onTap: (index) {
              context.read<NavBarBloc>().add(ChangeTabEvent(index));

              // Update routes
              switch (index) {
                case 0:
                  context.go('/homepage');
                  break;
                case 1:
                  context.go('/categoryPage');
                  break;
                case 2:
                  context.go('/cartListPage');
                  break;
                case 3:
                  context.go('/wishListPage');
                  break;
              }
            },
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
          ),
        );
      },
    );
  }
}
