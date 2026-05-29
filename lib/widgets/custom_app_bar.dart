// lib/widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_constants.dart';
import '../providers/app_provider.dart';

class SamAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showBack;
  final String? title;

  const SamAppBar({super.key, this.showBack = false, this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          leading: showBack
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new,
                      size: 18, color: AppColors.textPrimary),
                  onPressed: () => Navigator.pop(context),
                )
              : Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
          title: title != null
              ? Text(
                  title!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                )
              : const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sam Fashion',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'Store',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite_border,
                  color: AppColors.textPrimary, size: 22),
              onPressed: () {},
            ),
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined,
                      color: AppColors.textPrimary, size: 22),
                  onPressed: () =>
                      Navigator.pushNamed(context, '/cart'),
                ),
                if (provider.cartCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${provider.cartCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (!provider.isLoggedIn)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, '/auth'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    provider.userName.isNotEmpty
                        ? provider.userName[0].toUpperCase()
                        : 'U',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: AppColors.textPrimary, size: 22),
              offset: const Offset(0, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onSelected: (value) {
                if (value == 'login') {
                  Navigator.pushNamed(context, '/auth');
                } else if (value == 'orders') {
                  Navigator.pushNamed(context, '/order-history');
                } else if (value == 'address') {
                  Navigator.pushNamed(context, '/saved-address');
                } else if (value == 'cards') {
                  Navigator.pushNamed(context, '/saved-card');
                } else if (value == 'logout') {
                  provider.logout();
                }
              },
              itemBuilder: (BuildContext context) {
                if (!provider.isLoggedIn) {
                  return [
                    const PopupMenuItem(
                      value: 'login',
                      child: Text('Create Account / Login'),
                    ),
                  ];
                }
                return [
                  const PopupMenuItem(
                    value: 'orders',
                    child: Text('Order History'),
                  ),
                  const PopupMenuItem(
                    value: 'address',
                    child: Text('Saved Address'),
                  ),
                  const PopupMenuItem(
                    value: 'cards',
                    child: Text('Saved Card Payment'),
                  ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'logout',
                    child: Text('Logout'),
                  ),
                ];
              },
            ),
          ],
        );
      },
    );
  }
}
