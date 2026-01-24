import "package:flutter/material.dart";

/// A reusable expandable/collapsible widget with smooth animations.
/// Supports custom header, trailing icon, and various styling options.
class AppExpandable extends StatefulWidget {
  /// Header widget (always visible)
  final Widget header;

  /// Content widget (shown when expanded)
  final Widget content;

  /// Whether the widget starts expanded
  final bool initiallyExpanded;

  /// Callback when expansion state changes
  final ValueChanged<bool>? onExpansionChanged;

  /// Custom trailing widget (overrides default arrow icon)
  final Widget? trailing;

  /// Whether to show the trailing arrow icon
  final bool showTrailingIcon;

  /// Icon for collapsed state
  final IconData collapsedIcon;

  /// Icon for expanded state
  final IconData expandedIcon;

  /// Icon color
  final Color? iconColor;

  /// Icon size
  final double iconSize;

  /// Animation duration
  final Duration animationDuration;

  /// Animation curve
  final Curve animationCurve;

  /// Header padding
  final EdgeInsetsGeometry headerPadding;

  /// Content padding
  final EdgeInsetsGeometry contentPadding;

  /// Background color
  final Color? backgroundColor;

  /// Expanded background color
  final Color? expandedBackgroundColor;

  /// Border radius
  final BorderRadius? borderRadius;

  /// Border
  final BoxBorder? border;

  /// Header decoration
  final BoxDecoration? headerDecoration;

  /// Whether the header is tappable
  final bool enableTap;

  /// Maintain state when scrolled out of view
  final bool maintainState;

  /// Clip behavior for the content
  final Clip clipBehavior;

  /// Cross axis alignment for header row
  final CrossAxisAlignment headerCrossAxisAlignment;

  const AppExpandable({
    super.key,
    required this.header,
    required this.content,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
    this.trailing,
    this.showTrailingIcon = true,
    this.collapsedIcon = Icons.keyboard_arrow_down_rounded,
    this.expandedIcon = Icons.keyboard_arrow_up_rounded,
    this.iconColor,
    this.iconSize = 24,
    this.animationDuration = const Duration(milliseconds: 200),
    this.animationCurve = Curves.easeInOut,
    this.headerPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.contentPadding = const EdgeInsets.fromLTRB(16, 0, 16, 16),
    this.backgroundColor,
    this.expandedBackgroundColor,
    this.borderRadius,
    this.border,
    this.headerDecoration,
    this.enableTap = true,
    this.maintainState = false,
    this.clipBehavior = Clip.antiAlias,
    this.headerCrossAxisAlignment = CrossAxisAlignment.center,
  });

  /// Creates an expandable tile style (like ExpansionTile)
  AppExpandable.tile({
    super.key,
    required Widget title,
    Widget? subtitle,
    Widget? leading,
    required this.content,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
    this.trailing,
    this.showTrailingIcon = true,
    this.collapsedIcon = Icons.keyboard_arrow_down_rounded,
    this.expandedIcon = Icons.keyboard_arrow_up_rounded,
    this.iconColor,
    this.iconSize = 24,
    this.animationDuration = const Duration(milliseconds: 200),
    this.animationCurve = Curves.easeInOut,
    this.headerPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.contentPadding = const EdgeInsets.fromLTRB(16, 0, 16, 16),
    this.backgroundColor,
    this.expandedBackgroundColor,
    this.borderRadius,
    this.border,
    this.headerDecoration,
    this.enableTap = true,
    this.maintainState = false,
    this.clipBehavior = Clip.antiAlias,
    this.headerCrossAxisAlignment = CrossAxisAlignment.center,
  }) : header = _TileHeader(title: title, subtitle: subtitle, leading: leading);

  @override
  State<AppExpandable> createState() => AppExpandableState();
}

class AppExpandableState extends State<AppExpandable> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightFactor;
  late Animation<double> _iconTurns;

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;

    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _heightFactor = _controller.drive(CurveTween(curve: widget.animationCurve));
    _iconTurns = _controller.drive(
      Tween<double>(begin: 0.0, end: 0.5).chain(CurveTween(curve: widget.animationCurve)),
    );

    if (_isExpanded) {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Toggles the expansion state
  void toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
      widget.onExpansionChanged?.call(_isExpanded);
    });
  }

  /// Expands the widget
  void expand() {
    if (!_isExpanded) toggle();
  }

  /// Collapses the widget
  void collapse() {
    if (_isExpanded) toggle();
  }

  /// Returns whether the widget is currently expanded
  bool get isExpanded => _isExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final effectiveBgColor = _isExpanded
        ? (widget.expandedBackgroundColor ?? widget.backgroundColor)
        : widget.backgroundColor;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            color: effectiveBgColor,
            borderRadius: widget.borderRadius,
            border: widget.border,
          ),
          clipBehavior: widget.clipBehavior,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              _buildHeader(colors),
              // Content
              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: _heightFactor.value,
                  child: child,
                ),
              ),
            ],
          ),
        );
      },
      child: widget.maintainState
          ? Padding(padding: widget.contentPadding, child: widget.content)
          : (_isExpanded || _controller.isAnimating
              ? Padding(padding: widget.contentPadding, child: widget.content)
              : const SizedBox.shrink()),
    );
  }

  Widget _buildHeader(ColorScheme colors) {
    Widget header = Container(
      decoration: widget.headerDecoration,
      padding: widget.headerPadding,
      child: Row(
        crossAxisAlignment: widget.headerCrossAxisAlignment,
        children: [
          Expanded(child: widget.header),
          if (widget.showTrailingIcon || widget.trailing != null) ...[
            const SizedBox(width: 8),
            widget.trailing ?? _buildTrailingIcon(colors),
          ],
        ],
      ),
    );

    if (widget.enableTap) {
      return InkWell(
        onTap: toggle,
        borderRadius: widget.borderRadius,
        child: header,
      );
    }

    return header;
  }

  Widget _buildTrailingIcon(ColorScheme colors) {
    return RotationTransition(
      turns: _iconTurns,
      child: Icon(
        widget.collapsedIcon,
        size: widget.iconSize,
        color: widget.iconColor ?? colors.onSurfaceVariant,
      ),
    );
  }
}

/// Internal tile header widget
class _TileHeader extends StatelessWidget {
  final Widget title;
  final Widget? subtitle;
  final Widget? leading;

  const _TileHeader({
    required this.title,
    this.subtitle,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: 16),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              title,
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                subtitle!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Group of expandable widgets where only one can be expanded at a time (accordion)
class AppExpandableGroup extends StatefulWidget {
  /// List of expandable data
  final List<AppExpandableData> items;

  /// Whether multiple items can be expanded at once
  final bool allowMultiple;

  /// Initial expanded index (-1 for none)
  final int initialExpandedIndex;

  /// Spacing between items
  final double spacing;

  /// Shared styling properties
  final EdgeInsetsGeometry? headerPadding;
  final EdgeInsetsGeometry? contentPadding;
  final Color? backgroundColor;
  final Color? expandedBackgroundColor;
  final BorderRadius? borderRadius;
  final BoxBorder? border;
  final Duration? animationDuration;

  const AppExpandableGroup({
    super.key,
    required this.items,
    this.allowMultiple = false,
    this.initialExpandedIndex = -1,
    this.spacing = 8,
    this.headerPadding,
    this.contentPadding,
    this.backgroundColor,
    this.expandedBackgroundColor,
    this.borderRadius,
    this.border,
    this.animationDuration,
  });

  @override
  State<AppExpandableGroup> createState() => _AppExpandableGroupState();
}

class _AppExpandableGroupState extends State<AppExpandableGroup> {
  late Set<int> _expandedIndices;

  @override
  void initState() {
    super.initState();
    _expandedIndices = widget.initialExpandedIndex >= 0 ? {widget.initialExpandedIndex} : {};
  }

  void _handleExpansion(int index, bool isExpanded) {
    setState(() {
      if (isExpanded) {
        if (!widget.allowMultiple) {
          _expandedIndices.clear();
        }
        _expandedIndices.add(index);
      } else {
        _expandedIndices.remove(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < widget.items.length; i++) ...[
          AppExpandable(
            header: widget.items[i].header,
            content: widget.items[i].content,
            initiallyExpanded: _expandedIndices.contains(i),
            onExpansionChanged: (expanded) => _handleExpansion(i, expanded),
            headerPadding: widget.headerPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            contentPadding: widget.contentPadding ?? const EdgeInsets.fromLTRB(16, 0, 16, 16),
            backgroundColor: widget.backgroundColor,
            expandedBackgroundColor: widget.expandedBackgroundColor,
            borderRadius: widget.borderRadius,
            border: widget.border,
            animationDuration: widget.animationDuration ?? const Duration(milliseconds: 200),
          ),
          if (i < widget.items.length - 1) SizedBox(height: widget.spacing),
        ],
      ],
    );
  }
}

/// Data class for expandable items in a group
class AppExpandableData {
  final Widget header;
  final Widget content;

  const AppExpandableData({
    required this.header,
    required this.content,
  });

  /// Creates from title and content strings
  factory AppExpandableData.text({
    required String title,
    required String content,
    TextStyle? titleStyle,
    TextStyle? contentStyle,
  }) {
    return AppExpandableData(
      header: Text(title, style: titleStyle),
      content: Text(content, style: contentStyle),
    );
  }
}
