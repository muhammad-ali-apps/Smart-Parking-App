import 'dart:async';

import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../models/place_suggestion_model.dart';
import '../../services/google_places_service.dart';
import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';

/// Reusable Google Places autocomplete text field
/// Matches the styling of [CustomTextField]
/// Usage:
/// ```dart
/// GooglePlacesTextField(
///   fieldName: 'Address:',
///   hintText: 'Enter address',
///   onPlaceSelected: (details) {
///     print('${details.latitude}, ${details.longitude}');
///   },
/// )
/// ```
class GooglePlacesTextField extends StatefulWidget {
  const GooglePlacesTextField({
    super.key,
    this.fieldName,
    this.hintText,
    this.onPlaceSelected,
    this.controller,
    this.borderRadius,
    this.fillColor,
    this.hintColor = AppColors.hintTextColor,
    this.textColor = AppColors.blackColor,
    this.cursorColor = AppColors.blackColor,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final String? fieldName;
  final String? hintText;
  final ValueChanged<PlaceDetails>? onPlaceSelected;
  final TextEditingController? controller;
  final double? borderRadius;
  final Color? fillColor;
  final Color hintColor;
  final Color textColor;
  final Color cursorColor;
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  State<GooglePlacesTextField> createState() => _GooglePlacesTextFieldState();
}

class _GooglePlacesTextFieldState extends State<GooglePlacesTextField> {
  late TextEditingController _controller;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  List<PlaceSuggestion> _suggestions = [];
  Timer? _debounce;
  bool _isSearching = false;
  bool _ignoreNextChange = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _removeOverlay();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged(String value) {
    if (_ignoreNextChange) {
      _ignoreNextChange = false;
      return;
    }

    _debounce?.cancel();

    if (value.trim().isEmpty) {
      _removeOverlay();
      setState(() => _suggestions = []);
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 300), () async {
      if (!mounted) return;

      setState(() => _isSearching = true);

      final results = await GooglePlacesService.searchPlaces(value);

      if (!mounted) return;

      setState(() {
        _suggestions = results;
        _isSearching = false;
      });

      if (_suggestions.isNotEmpty) {
        _showOverlay();
      } else {
        _removeOverlay();
      }
    });
  }

  Future<void> _onSuggestionTapped(PlaceSuggestion suggestion) async {
    _removeOverlay();

    // Set the text without triggering search
    _ignoreNextChange = true;
    _controller.text = suggestion.description;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );

    setState(() {
      _suggestions = [];
      _isSearching = true;
    });

    // Fetch place details (lat, lng)
    final details = await GooglePlacesService.getPlaceDetails(
      suggestion.placeId,
    );

    if (!mounted) return;

    setState(() => _isSearching = false);

    if (details != null) {
      widget.onPlaceSelected?.call(details);
    }
  }

  void _showOverlay() {
    _removeOverlay();

    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 4),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 250),
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _suggestions.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: Colors.grey.shade200),
                  itemBuilder: (context, index) {
                    final suggestion = _suggestions[index];
                    return InkWell(
                      onTap: () => _onSuggestionTapped(suggestion),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                suggestion.description,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'medium',
                                  color: Colors.black87,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? 35;

    return CompositedTransformTarget(
      link: _layerLink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.fieldName != null) ...[
            DelayedDisplay(
              child: SemiBoldText(text: widget.fieldName!, fontSize: 15),
            ),
            const SizedBox(height: 5),
          ],
          DelayedDisplay(
            child: SizedBox(
              child: TextFormField(
                controller: _controller,
                focusNode: widget.focusNode,
                textInputAction: widget.textInputAction,
                onFieldSubmitted: widget.onFieldSubmitted,
                cursorColor: widget.cursorColor,
                onChanged: _onTextChanged,
                validator: widget.validator,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                textCapitalization: TextCapitalization.sentences,
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'semi-bold',
                  color: widget.textColor,
                ),
                decoration: InputDecoration(
                  constraints: BoxConstraints(minHeight: 48, minWidth: 90.w),
                  fillColor: widget.fillColor ?? AppColors.whiteColor,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radius),
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radius),
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radius),
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.1),
                      width: 1.2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radius),
                    borderSide: const BorderSide(color: Colors.red, width: 1.3),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(radius),
                    borderSide: const BorderSide(color: Colors.red, width: 1.3),
                  ),
                  hintText: widget.hintText,
                  errorStyle: const TextStyle(
                    fontSize: 10,
                    color: Colors.red,
                    fontFamily: 'medium',
                  ),
                  errorMaxLines: 3,
                  hintStyle: TextStyle(
                    fontSize: 15,
                    fontFamily: 'medium',
                    color: widget.hintColor,
                  ),
                  suffixIcon: _isSearching
                      ? Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        )
                      : const Icon(
                          Icons.search,
                          color: AppColors.hintTextColor,
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
