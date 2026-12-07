import 'package:flutter/widgets.dart';

/// Tells pages when another full page is pushed over them or popped back
/// to them. Dialogs and sheets are not page routes, so they do not count.
final RouteObserver<PageRoute<dynamic>> appRouteObserver =
    RouteObserver<PageRoute<dynamic>>();
