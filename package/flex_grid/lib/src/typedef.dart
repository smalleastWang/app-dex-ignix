import 'package:flutter/material.dart';

import 'style/style.dart';

typedef CellBuilder<T> = Widget Function(
  BuildContext context,
  T data,
  int row,
  int column,
);

typedef RowWrapper<T> = Widget Function(
  BuildContext context,
  T data,
  int row,
  Widget child,
);

typedef EmplyBuilder = Widget Function(
  BuildContext context,
);

typedef HeaderBuilder = Widget Function(
  BuildContext context,
  int index,
);

typedef FooterBuilder = Widget Function(
  BuildContext context,
  int index,
);

typedef HeadersBuilder = List<Widget> Function(
  BuildContext context,
  Widget? header,
);

/// must be return slivers
typedef SliverHeadersBuilder = List<Widget> Function(
  BuildContext context,
  Widget? sliverHeader,
);

typedef CellStyleBuilder<T> = CellStyle? Function(
  BuildContext context,
  T data,
  int row,
);

typedef RowBuilder<T> = Widget? Function(
  BuildContext context,
  T data,
  int row,
);
