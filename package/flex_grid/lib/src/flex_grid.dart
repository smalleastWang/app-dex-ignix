import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';

import 'style/style.dart';
import 'typedef.dart';

abstract class LoadingBase<T> {
  List<T> get rows;
}

class FlexGrid<T> extends StatefulWidget {
  const FlexGrid({
    this.widthColumns,
    this.rowDecoration,
    this.emplyBuilder,
    this.headerBuilder,
    required this.cellBuilder,
    required this.source,
    required this.columnsCount,
    this.horizontalController,
    this.controller,
    this.physics,
    this.headerStyle,
    this.cellStyle,
    Key? key,
    this.link = false,
    this.horizontalPhysics,
    this.maxWidth,
    this.cellStyleBuilder,
    this.rowBuilder,
  })  : assert(columnsCount != 0),
        super(key: key);

  final List<double>? widthColumns;

  final Decoration? rowDecoration;

  final EmplyBuilder? emplyBuilder;

  /// The count of columns, it should big than 0.
  final int columnsCount;

  /// The builder to create cell
  final CellBuilder<T> cellBuilder;

  /// The builder to create header
  final HeaderBuilder? headerBuilder;

  /// The data source of [FlexGrid]
  final LoadingBase<T> source;

  /// The [ScrollController] on vertical direction
  final ScrollController? controller;

  /// The controller for horizontal direction
  final LinkScrollController? horizontalController;

  /// The physics vertical direction
  final ScrollPhysics? physics;

  /// An immutable style describing how to create header
  /// Default is [CellStyle.header()]
  final CellStyle? headerStyle;

  /// An immutable style describing how to create cell
  /// Default is [CellStyle.cell()]
  final CellStyle? cellStyle;

  /// if link is true and current over scroll,
  /// it will check and scroll parent [ExtendedTabView].
  /// default is false
  final bool link;

  /// The physics on both horizontal direction
  final ScrollPhysics? horizontalPhysics;

  /// max width of [FlexGrid], it's max width of row.
  /// if it's null, we will use LayoutBuilder to get maxwidth.
  /// but if it's in NestedScrollView body or SliverFillRemaining,
  /// LayoutBuilder will rebuild everytime when scroll.(height is changed,but width is not).
  /// it will has performance problem.
  final double? maxWidth;

  final CellStyleBuilder<T>? cellStyleBuilder;

  final RowBuilder<T>? rowBuilder;

  @override
  _FlexGridState<T> createState() => _FlexGridState<T>();
}

class _FlexGridState<T> extends LinkScrollState<FlexGrid<T>> {
  late LinkScrollControllerMixin _horizontalController;
  late CellStyle _headerStyle;
  late CellStyle _cellStyle;

  @override
  ScrollPhysics? get physics => widget.horizontalPhysics;

  @override
  void initState() {
    super.initState();
    _horizontalController = widget.horizontalController ?? LinkScrollController();
    _headerStyle = widget.headerStyle ?? CellStyle.header();
    _cellStyle = widget.cellStyle ?? CellStyle.cell();
  }

  @override
  void didUpdateWidget(covariant FlexGrid<T> oldWidget) {
    if (oldWidget.horizontalController != widget.horizontalController) {
      _horizontalController = widget.horizontalController ?? LinkScrollController();
    }
    _headerStyle = widget.headerStyle ?? CellStyle.header();
    _cellStyle = widget.cellStyle ?? CellStyle.cell();
    if (widget.physics != oldWidget.physics) {
      updatePhysics();
      initGestureRecognizers();
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return buildGestureDetector(
      child: widget.maxWidth != null
          ? _buildFlexGrid(context, widget.maxWidth!)
          : LayoutBuilder(
              builder: (BuildContext b, BoxConstraints boxConstraints) {
                return _buildFlexGrid(context, boxConstraints.maxWidth);
              },
            ),
    );
  }

  Widget _buildFlexGrid(BuildContext context, double maxWidth) {
    return Column(
      children: <Widget>[
        if (widget.headerBuilder != null)
          _rowBuilder(
            -1,
            context,
            maxWidth,
            _headerStyle,
            CellStyleType.header,
          ),
        Expanded(
          child: ListView.builder(
            itemBuilder: (BuildContext context, int row) {
              if (widget.emplyBuilder != null && widget.source.rows.isEmpty) {
                return widget.emplyBuilder!.call(context);
              }

              CellStyle newCellStyle = _cellStyle;
              if (widget.cellStyleBuilder != null) {
                newCellStyle = widget.cellStyleBuilder?.call(
                      context,
                      widget.source.rows[row],
                      row,
                    ) ??
                    _cellStyle;
              }

              return widget.rowBuilder?.call(
                    context,
                    widget.source.rows[row],
                    row,
                  ) ??
                  _rowBuilder(
                    row,
                    context,
                    maxWidth,
                    newCellStyle,
                    CellStyleType.cell,
                  );
            },
            itemCount: (widget.emplyBuilder != null && widget.source.rows.isEmpty) ? 1 : widget.source.rows.length,
            scrollDirection: Axis.vertical,
            physics: widget.physics,
            controller: widget.controller,
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  Widget _rowBuilder(
    int row,
    BuildContext context,
    double maxWidth,
    CellStyle style,
    CellStyleType type,
  ) {
    Widget rowWidget = SingleChildScrollView(
      padding: EdgeInsets.zero,
      controller: _horizontalController,
      physics: _defaultHorizontalScrollPhysics.applyTo(widget.horizontalPhysics),
      scrollDirection: Axis.horizontal,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List<Widget>.generate(widget.columnsCount, (int column) {
            return SizedBox(
              width: widget.widthColumns?[column],
              child: _buildContent(
                style,
                type,
                context,
                row,
                column,
              ),
            );
          })),
    );

    rowWidget = Container(
      width: maxWidth,
      height: style.getHeight(row: row),
      child: rowWidget,
      decoration: row == -1 ? null : widget.rowDecoration,
    );

    return rowWidget;
  }

  Widget _buildContent(
    CellStyle style,
    CellStyleType type,
    BuildContext context,
    int row,
    int column,
  ) {
    Widget? content;
    switch (type) {
      case CellStyleType.cell:
        content = widget.cellBuilder(
          context,
          widget.source.rows[row],
          row,
          column,
        );
        break;
      case CellStyleType.header:
        content = widget.headerBuilder?.call(
          context,
          column,
        );
        break;
      default:
    }
    return style.apply(
      content ?? Container(),
      row,
      column,
      type: type,
    );
  }

  @override
  Axis get scrollDirection => Axis.horizontal;

  @override
  ScrollPhysics? getScrollPhysics() {
    final ScrollBehavior configuration = ScrollConfiguration.of(context);
    ScrollPhysics temp = configuration.getScrollPhysics(context);
    if (physics != null) {
      temp = physics!.applyTo(temp);
    }
    return temp.applyTo(_defaultHorizontalScrollPhysics);
  }

  @override
  LinkScrollControllerMixin get linkScrollController => _horizontalController;

  @override
  bool get link => widget.link;
}

NeverScrollableScrollPhysics _defaultHorizontalScrollPhysics = const NeverScrollableScrollPhysics();
