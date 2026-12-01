import 'package:blog_app/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:blog_app/core/utils/go_router_refresh_stream.dart';
import 'package:blog_app/features/auth/presntation/pages/login_page.dart';
import 'package:blog_app/features/auth/presntation/pages/signup_page.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:blog_app/features/blog/presentation/pages/add_new_blog_page.dart';
import 'package:blog_app/features/blog/presentation/pages/blog_page.dart';
import 'package:blog_app/features/blog/presentation/pages/blog_viewer_page.dart';
import 'package:blog_app/init_dependencies.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final AppUserCubit _appUserCubit = serviceLocator<AppUserCubit>();

  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(_appUserCubit.stream),
    redirect: (context, state) {
      final isLoggedIn = _appUserCubit.state is AppUserLoggedIn;
      final isGoingToAuth =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup';

      // إذا لم يكن مسجلاً ويحاول دخول الصفحة الرئيسية -> وجهه لصفحة تسجيل الدخول
      if (!isLoggedIn && !isGoingToAuth) {
        return '/login';
      }

      // إذا سجل الدخول بنجاح وهو في صفحة تسجيل الدخول أو إنشاء حساب -> وجهه للرئيسية
      if (isLoggedIn && isGoingToAuth) {
        return '/blog';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const BlogPage(),
      ),

      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: '/blog',
        name: 'blog',
        builder: (context, state) => const BlogPage(),
      ),
      GoRoute(
        path: '/add-new-blog',
        name: 'addNewBlog',
        builder: (context, state) => const AddNewBlogPage(),
      ),
      GoRoute(
        path: '/blog-viewer',
        builder: (context, state) {
          final blog = state.extra as Blog;
          return BlogViewerPage(blog: blog);
        },
      ),
    ],
  );
}
