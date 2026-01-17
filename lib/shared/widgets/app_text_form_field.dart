import "dart:ui" as ui;

import "package:flutter/gestures.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";

class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    this.controller,
    this.focusNode,
    this.decoration,
    this.prefixIconConstraints,
    this.suffixIconConstraints,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.style,
    this.strutStyle,
    this.textDirection,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.autofocus = false,
    this.readOnly = false,
    this.showCursor,
    this.obscuringCharacter = "•",
    this.obscureText = false,
    this.autocorrect = true,
    this.smartDashesType,
    this.smartQuotesType,
    this.enableSuggestions = true,
    this.maxLengthEnforcement,
    this.maxLines = 1,
    this.minLines,
    this.expands = false,
    this.maxLength,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.onSaved,
    this.validator,
    this.inputFormatters,
    this.enabled,
    this.cursorWidth = 2.0,
    this.cursorHeight,
    this.cursorRadius,
    this.cursorColor,
    this.keyboardAppearance,
    this.scrollPadding = const EdgeInsets.all(20.0),
    this.enableInteractiveSelection,
    this.selectionControls,
    this.buildCounter,
    this.scrollPhysics,
    this.autofillHints,
    this.autovalidateMode,
    this.scrollController,
    this.restorationId,
    this.enableIMEPersonalizedLearning = true,
    this.mouseCursor,
    this.contextMenuBuilder,
    this.spellCheckConfiguration,
    this.magnifierConfiguration,
    this.undoController,
    this.onTapOutside,
    this.onTapAlwaysCalled = false,
    this.clipBehavior = Clip.hardEdge,
    this.scribbleEnabled = true,
    this.canRequestFocus = true,
    this.contentInsertionConfiguration,
    this.dragStartBehavior = DragStartBehavior.start,
    this.statesController,
    this.selectionHeightStyle = ui.BoxHeightStyle.tight,
    this.selectionWidthStyle = ui.BoxWidthStyle.tight,
    // Custom properties for easier styling
    this.hintText,
    this.labelText,
    this.label, // New parameter for separate label text
    this.labelStyle, // New parameter for custom label styling
    this.labelSpacing, // New parameter for spacing between label and field
    this.prefixIcon,
    this.suffixIcon,
    this.errorText,
    this.helperText,
  });

  // TextFormField properties
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final InputDecoration? decoration;
  final BoxConstraints? prefixIconConstraints;
  final BoxConstraints? suffixIconConstraints;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextDirection? textDirection;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final bool autofocus;
  final bool readOnly;
  final bool? showCursor;
  final String obscuringCharacter;
  final bool obscureText;
  final bool autocorrect;
  final SmartDashesType? smartDashesType;
  final SmartQuotesType? smartQuotesType;
  final bool enableSuggestions;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final int? maxLines;
  final int? minLines;
  final bool expands;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final GestureTapCallback? onTap;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldSetter<String>? onSaved;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final double cursorWidth;
  final double? cursorHeight;
  final Radius? cursorRadius;
  final Color? cursorColor;
  final Brightness? keyboardAppearance;
  final EdgeInsets scrollPadding;
  final bool? enableInteractiveSelection;
  final TextSelectionControls? selectionControls;
  final InputCounterWidgetBuilder? buildCounter;
  final ScrollPhysics? scrollPhysics;
  final Iterable<String>? autofillHints;
  final AutovalidateMode? autovalidateMode;
  final ScrollController? scrollController;
  final String? restorationId;
  final bool enableIMEPersonalizedLearning;
  final MouseCursor? mouseCursor;
  final EditableTextContextMenuBuilder? contextMenuBuilder;
  final SpellCheckConfiguration? spellCheckConfiguration;
  final TextMagnifierConfiguration? magnifierConfiguration;
  final UndoHistoryController? undoController;
  final TapRegionCallback? onTapOutside;
  final bool onTapAlwaysCalled;
  final Clip clipBehavior;
  final bool scribbleEnabled;
  final bool canRequestFocus;
  final ContentInsertionConfiguration? contentInsertionConfiguration;
  final DragStartBehavior dragStartBehavior;
  final WidgetStatesController? statesController;
  final ui.BoxHeightStyle selectionHeightStyle;
  final ui.BoxWidthStyle selectionWidthStyle;

  // Custom properties for easier styling
  final String? hintText;
  final String? labelText;
  final String? label; // Separate label text (displayed above field)
  final TextStyle? labelStyle; // Custom styling for separate label
  final double? labelSpacing; // Spacing between label and field
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? errorText;
  final String? helperText;

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  late FocusNode _focusNode;
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);

    // Initialize error state from widget.errorText
    _errorText = widget.errorText;
  }

  @override
  void didUpdateWidget(covariant AppTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update error state when widget.errorText changes
    if (widget.errorText != oldWidget.errorText) {
      setState(() {
        _errorText = widget.errorText;
      });
    }
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    } else {
      _focusNode.removeListener(_onFocusChange);
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _handleTapOutside(PointerDownEvent event) {
    FocusManager.instance.primaryFocus?.unfocus();
    widget.onTapOutside?.call(event);
  }

  // Helper method to get icon color based on state (focus + validation)
  Color _getIconColor(Color? customColor, {bool isSuffix = false}) {
    if (customColor != null) return customColor;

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

  // Helper method to apply color to icons based on state
  Widget? _applyIconColor(Widget? icon, {bool isSuffix = false}) {
    if (icon == null) return null;

    if (icon is Icon) {
      return Icon(
        icon.icon,
        color: _getIconColor(icon.color, isSuffix: isSuffix),
        size: icon.size,
        semanticLabel: icon.semanticLabel,
        textDirection: icon.textDirection,
      );
    }

    // Handle GestureDetector wrapped icons
    if (icon is GestureDetector && icon.child is Icon) {
      final iconChild = icon.child! as Icon;
      return GestureDetector(
        onTap: icon.onTap,
        behavior: icon.behavior,
        child: Icon(
          iconChild.icon,
          color: _getIconColor(iconChild.color, isSuffix: isSuffix),
          size: iconChild.size,
          semanticLabel: iconChild.semanticLabel,
          textDirection: iconChild.textDirection,
        ),
      );
    }

    return icon;
  }

  // Helper method to wrap icons with default padding
  Widget? _wrapIconWithPadding(Widget? icon, {bool isSuffix = false}) {
    if (icon == null) return null;

    return Padding(
      padding: isSuffix
          ? EdgeInsets.only(left: 4.w, right: 12.w) // Suffix: less left, normal right
          : EdgeInsets.only(left: 12.w, right: 6.w), // Prefix: normal left, less right
      child: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    // If label is provided, wrap TextFormField with Column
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
          (widget.labelSpacing ?? 6).verticalSpaceFromWidth,
          _buildTextFormField(),
        ],
      );
    }

    return _buildTextFormField();
  }

  Widget _buildTextFormField() {
    final colors = Theme.of(context).colorScheme;
    return TextFormField(
      key: widget.key,
      controller: widget.controller,
      focusNode: _focusNode,
      keyboardType: widget.keyboardType,
      textCapitalization: widget.textCapitalization,
      textInputAction: widget.textInputAction,
      style: widget.style ?? AppFonts.montserratRegular14.copyWith(height: 1.2),
      strutStyle: widget.strutStyle,
      textDirection: widget.textDirection,
      textAlign: widget.textAlign,
      textAlignVertical: widget.textAlignVertical,
      autofocus: widget.autofocus,
      readOnly: widget.readOnly,
      showCursor: widget.showCursor,
      obscuringCharacter: widget.obscuringCharacter,
      obscureText: widget.obscureText,
      autocorrect: widget.autocorrect,
      smartDashesType: widget.smartDashesType,
      smartQuotesType: widget.smartQuotesType,
      enableSuggestions: widget.enableSuggestions,
      maxLengthEnforcement: widget.maxLengthEnforcement,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      expands: widget.expands,
      maxLength: widget.maxLength,
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      onEditingComplete: widget.onEditingComplete,
      onFieldSubmitted: widget.onFieldSubmitted,
      onSaved: widget.onSaved,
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
      inputFormatters: widget.inputFormatters,
      enabled: widget.enabled,
      cursorWidth: widget.cursorWidth,
      cursorHeight: widget.cursorHeight ?? 18.w,
      cursorRadius: widget.cursorRadius,
      cursorColor: widget.cursorColor,
      keyboardAppearance: widget.keyboardAppearance,
      scrollPadding: widget.scrollPadding,
      enableInteractiveSelection: widget.enableInteractiveSelection,
      selectionControls: widget.selectionControls,
      buildCounter: widget.buildCounter,
      scrollPhysics: widget.scrollPhysics,
      autofillHints: widget.autofillHints,
      autovalidateMode: widget.autovalidateMode,
      scrollController: widget.scrollController,
      restorationId: widget.restorationId,
      enableIMEPersonalizedLearning: widget.enableIMEPersonalizedLearning,
      mouseCursor: widget.mouseCursor,
      contextMenuBuilder: widget.contextMenuBuilder,
      spellCheckConfiguration: widget.spellCheckConfiguration,
      magnifierConfiguration: widget.magnifierConfiguration,
      undoController: widget.undoController,
      onTapOutside: _handleTapOutside,
      onTapAlwaysCalled: widget.onTapAlwaysCalled,
      clipBehavior: widget.clipBehavior,
      // scribbleEnabled: widget.scribbleEnabled, // Deprecated - using default
      canRequestFocus: widget.canRequestFocus,
      contentInsertionConfiguration: widget.contentInsertionConfiguration,
      dragStartBehavior: widget.dragStartBehavior,
      statesController: widget.statesController,
      selectionHeightStyle: widget.selectionHeightStyle,
      selectionWidthStyle: widget.selectionWidthStyle,
      decoration:
          widget.decoration ??
          InputDecoration(
            hintText: widget.hintText,
            labelText: widget.labelText,
            labelStyle: AppFonts.montserratMedium12.copyWith(color: colors.onSurfaceVariant),
            floatingLabelStyle: AppFonts.montserratMedium12.copyWith(
              color: (_errorText != null && _errorText!.isNotEmpty)
                  ? colors.error
                  : (_isFocused ? colors.primary : colors.onSurfaceVariant),
            ),
            hintStyle: AppFonts.montserratRegular14.copyWith(
              color: colors.onSurfaceVariant.withValues(alpha: 0.8),
            ),
            prefixIconConstraints: widget.prefixIconConstraints,
            suffixIconConstraints: widget.suffixIconConstraints,
            prefixIcon: _wrapIconWithPadding(_applyIconColor(widget.prefixIcon)),
            suffixIcon: _wrapIconWithPadding(
              _applyIconColor(widget.suffixIcon, isSuffix: true),
              isSuffix: true,
            ),
            errorText: widget.errorText,
            helperText: widget.helperText,
          ),
    );
  }
}
