import 'package:academia_app/core/utils/colors_app.dart';
import 'package:academia_app/core/utils/text_style_app.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_bloc.dart';
import 'package:academia_app/feature/auth/presentation/bloc/session/session_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionState>(
      builder: (context, state) {
        if (state is! SessionAuthenticated) {
          return const SizedBox.shrink();
        }

        final user = state.user;
        debugPrint('Photo URL: ${user.photoUrl}');
        return Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: ColorsApp.white,
              backgroundImage:
                  user.photoUrl != null && user.photoUrl!.isNotEmpty
                  ? NetworkImage(user.photoUrl!)
                  : null,

              child: user.photoUrl == null || user.photoUrl!.isEmpty
                  ? Text(
                      user.fullName.isNotEmpty
                          ? user.fullName[0].toUpperCase()
                          : '?',
                      style: TextStyleApp.bold16.copyWith(
                        color: ColorsApp.textPrimary,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'صباح الخير،',
                    style: TextStyleApp.regular12.copyWith(
                      color: ColorsApp.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.fullName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleApp.bold16.copyWith(
                      color: ColorsApp.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'هيا نواصل التعلم اليوم!',
                    style: TextStyleApp.regular12.copyWith(
                      fontSize: 11,
                      color: ColorsApp.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: ColorsApp.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Center(
                    child: Icon(
                      Icons.notifications_none_rounded,
                      size: 25,
                      color: ColorsApp.textPrimary,
                    ),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Container(
                      width: 17,
                      height: 17,
                      decoration: const BoxDecoration(
                        color: ColorsApp.error,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '3',
                          style: TextStyleApp.bold12.copyWith(
                            fontSize: 10,
                            color: ColorsApp.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
