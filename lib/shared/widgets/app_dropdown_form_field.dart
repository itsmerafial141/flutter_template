import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/colors/app_color.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";

class AppDropdownFormField<T> extends StatefulWidget {
  const AppDropdownFormField({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.label,
    this.labelStyle,
    this.labelSpacing,
    this.hintText,
    this.prefixIcon,
    this.validator,
    this.isExpanded = true,
    this.decoration,
    this.isLoading = false,
    this.isDisabled = false,
    this.disabledHint,
    this.menuMaxHeight,
    this.itemHeight,
    this.dropdownBorderRadius,
    this.dropdownColor,
    this.dropdownPadding,
  });

  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final T? value;
  final String? label;
  final TextStyle? labelStyle;
  final double? labelSpacing;
  final String? hintText;
  final Widget? prefixIcon;
  final String? Function(T?)? validator;
  final bool isExpanded;
  final InputDecoration? decoration;
  final bool isLoading;
  final bool isDisabled;
  final String? disabledHint;
  final double? menuMaxHeight;
  final double? itemHeight;
  final BorderRadius? dropdownBorderRadius;
  final Color? dropdownColor;
  final EdgeInsets? dropdownPadding;

  @override
  State<AppDropdownFormField<T>> createState() => _AppDropdownFormFieldState<T>();
}

class _AppDropdownFormFieldState<T> extends State<AppDropdownFormField<T>> {
  late FocusNode _focusNode;
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  Color _getIconColor() {
    final colors = Theme.of(context).colorScheme;

    // Error state takes priority
    if (_errorText != null && _errorText!.isNotEmpty) {
      return colors.error;
    }

    // Focused state
    if (_isFocused) {
      return colors.primary;
    }

    // Unfocused state
    return colors.onSurfaceVariant;
  }

  Widget? _applyIconColor(Widget? icon) {
    if (icon == null) return null;

    if (icon is Icon) {
      return Icon(
        icon.icon,
        color: _getIconColor(),
        size: icon.size,
        semanticLabel: icon.semanticLabel,
        textDirection: icon.textDirection,
      );
    }

    return icon;
  }

  Widget? _wrapIconWithPadding(Widget? icon) {
    if (icon == null) return null;

    return Padding(
      padding: EdgeInsets.only(left: 12.w, right: 6.w),
      child: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    // If label is provided, wrap with Column
    if (widget.label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label!,
            style:
                widget.labelStyle ??
                AppFonts.montserratMedium12.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  letterSpacing: 0.1.sp,
                ),
          ),
          (widget.labelSpacing ?? 8).verticalSpaceFromWidth,
          _buildDropdownFormField(),
        ],
      );
    }

    return _buildDropdownFormField();
  }

  Widget _buildDropdownFormField() {
    final colors = Theme.of(context).colorScheme;

    // Normal dropdown
    return TapRegion(
      onTapOutside: (_) {
        _focusNode.unfocus();
      },
      child: DropdownButtonFormField<T>(
        focusNode: _focusNode,
        initialValue: widget.value,
        isExpanded: widget.isExpanded,
        items: widget.items,
        onChanged: widget.onChanged,
        style: AppFonts.montserratRegular14.copyWith(height: 1.2),
        menuMaxHeight: widget.menuMaxHeight ?? 300.h,
        itemHeight: widget.itemHeight,
        borderRadius: widget.dropdownBorderRadius ?? BorderRadius.circular(16.r),
        dropdownColor: widget.dropdownColor ?? colors.surfaceContainerHighest,
        padding: widget.dropdownPadding,
        validator: (value) {
          final validationResult = widget.validator?.call(value);
          // Update error state for icon coloring
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _errorText = validationResult;
              });
            }
          });
          return validationResult;
        },
        decoration:
            widget.decoration ??
            InputDecoration(
              enabled: !widget.isDisabled,
              hintText: widget.isDisabled ? widget.disabledHint : widget.hintText,
              fillColor: widget.isDisabled ? AppColor.disableLight.withValues(alpha: .3) : null,
              prefixIcon: _wrapIconWithPadding(
                _applyIconColor(
                  widget.isLoading
                      ? SizedBox.square(
                          dimension: 20.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.onSurfaceVariant,
                          ),
                        )
                      : widget.isDisabled
                      ? Icon(CupertinoIcons.lock, size: 20.w, color: colors.onSurfaceVariant)
                      : widget.prefixIcon,
                ),
              ),
              prefixIconConstraints: BoxConstraints(minWidth: 40.w),
              suffixIcon: _applyIconColor(const Icon(CupertinoIcons.chevron_down)),
            ),
      ),
    );
  }
}
