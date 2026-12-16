import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class CitySearchResult {
  const new({
    required this.cityName,
    required this.latitude,
    required this.longitude,
  });

  final String cityName;
  final double latitude;
  final double longitude;
}

class CitySearchDropdown extends StatefulWidget {
  const new({
    required this.value,
    required this.onChanged,
    required this.onSelected,
    this.label = 'City',
    this.hintText = 'Search sample cities',
    super.key,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final ValueChanged<CitySearchResult> onSelected;
  final String label;
  final String hintText;

  @override
  State<CitySearchDropdown> createState() => _CitySearchDropdownState();
}

class _CitySearchDropdownState extends State<CitySearchDropdown> {
  static const _debounceDuration = Duration(milliseconds: 300);
  static const _sampleCities = <CitySearchResult>[
    CitySearchResult(
      cityName: 'Ahmedabad',
      latitude: 23.0225,
      longitude: 72.5714,
    ),
    CitySearchResult(
      cityName: 'Bengaluru',
      latitude: 12.9716,
      longitude: 77.5946,
    ),
    CitySearchResult(cityName: 'Bhopal', latitude: 23.2599, longitude: 77.4126),
    CitySearchResult(
      cityName: 'Chandigarh',
      latitude: 30.7333,
      longitude: 76.7794,
    ),
    CitySearchResult(
      cityName: 'Chennai',
      latitude: 13.0827,
      longitude: 80.2707,
    ),
    CitySearchResult(cityName: 'Delhi', latitude: 28.6139, longitude: 77.2090),
    CitySearchResult(
      cityName: 'Hyderabad',
      latitude: 17.3850,
      longitude: 78.4867,
    ),
    CitySearchResult(cityName: 'Indore', latitude: 22.7196, longitude: 75.8577),
    CitySearchResult(cityName: 'Jaipur', latitude: 26.9124, longitude: 75.7873),
    CitySearchResult(cityName: 'Kochi', latitude: 9.9312, longitude: 76.2673),
    CitySearchResult(
      cityName: 'Kolkata',
      latitude: 22.5726,
      longitude: 88.3639,
    ),
    CitySearchResult(
      cityName: 'Lucknow',
      latitude: 26.8467,
      longitude: 80.9462,
    ),
    CitySearchResult(cityName: 'Mumbai', latitude: 19.0760, longitude: 72.8777),
    CitySearchResult(cityName: 'Nagpur', latitude: 21.1458, longitude: 79.0882),
    CitySearchResult(cityName: 'Pune', latitude: 18.5204, longitude: 73.8567),
    CitySearchResult(cityName: 'Surat', latitude: 21.1702, longitude: 72.8311),
  ];

  late final TextEditingController _textController;
  late final FocusNode _focusNode;
  late final OverlayPortalController _overlayController;
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _fieldKey = GlobalKey();
  final Object _tapRegionGroup = Object();
  Timer? _debounceTimer;
  bool _suggestionsVisible = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.value);
    _focusNode = FocusNode()..addListener(_handleFocusChange);
    _overlayController = OverlayPortalController();
  }

  @override
  void didUpdateWidget(covariant CitySearchDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _textController.text) {
      _textController.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
      _dismissSuggestions();
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _textController.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) _dismissSuggestions();
  }

  void _handleQueryChanged(String query) {
    widget.onChanged(query);
    _debounceTimer?.cancel();
    if (query.trim().isEmpty) {
      _dismissSuggestions();
      return;
    }

    _debounceTimer = Timer(_debounceDuration, () {
      if (!mounted || !_focusNode.hasFocus) return;
      setState(() => _suggestionsVisible = true);
      _overlayController.show();
    });
  }

  void _dismissSuggestions() {
    _debounceTimer?.cancel();
    if (!_suggestionsVisible) return;
    setState(() => _suggestionsVisible = false);
    _overlayController.hide();
  }

  void _selectCity(CitySearchResult result) {
    _debounceTimer?.cancel();
    _textController.value = TextEditingValue(
      text: result.cityName,
      selection: TextSelection.collapsed(offset: result.cityName.length),
    );
    widget.onChanged(result.cityName);
    _dismissSuggestions();
    widget.onSelected(result);
  }

  List<CitySearchResult> _matchingCities() {
    final query = _textController.text.trim().toLowerCase();
    return _sampleCities
        .where((city) => city.cityName.toLowerCase().contains(query))
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = NaariTypography.body(
      size: 17,
      color: NaariColors.ink1,
      height: 1.25,
    );
    final theme = Theme.of(context);

    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: (context) {
        final renderObject = _fieldKey.currentContext?.findRenderObject();
        if (renderObject is! RenderBox || !renderObject.hasSize) {
          return const SizedBox.shrink();
        }
        final cities = _matchingCities();
        return Align(
          alignment: Alignment.topLeft,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomLeft,
            offset: const Offset(0, NaariSpacing.s8),
            child: TapRegion(
              groupId: _tapRegionGroup,
              onTapOutside: (_) => _dismissSuggestions(),
              child: Material(
                color: theme.colorScheme.surface,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: NaariRadii.fieldRadius,
                  side: BorderSide(color: theme.colorScheme.outline),
                ),
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: renderObject.size.width,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 240),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                          child: Text(
                            'Offline demo · sample cities',
                            style: NaariTypography.eyebrow(
                              size: 10,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        if (cities.isEmpty)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                            child: Text(
                              'No sample cities found',
                              style: NaariTypography.body(
                                size: 14,
                                color: NaariColors.ink3,
                              ),
                            ),
                          )
                        else
                          ...cities.map(
                            (city) => Semantics(
                              button: true,
                              child: ListTile(
                                dense: true,
                                title: Text(
                                  city.cityName,
                                  style: NaariTypography.uiLabel(size: 15),
                                ),
                                onTap: () => _selectCity(city),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: CompositedTransformTarget(
        key: _fieldKey,
        link: _layerLink,
        child: TapRegion(
          groupId: _tapRegionGroup,
          onTapOutside: (_) => _dismissSuggestions(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: NaariTypography.uiLabel(
                  size: 13,
                  color: NaariColors.ink2,
                ),
              ),
              const SizedBox(height: NaariSpacing.s8),
              AnimatedContainer(
                duration: NaariMotion.fast,
                curve: NaariMotion.ease,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: NaariColors.paper,
                  borderRadius: NaariRadii.fieldRadius,
                  border: Border.all(
                    color: _focusNode.hasFocus
                        ? theme.colorScheme.secondary
                        : NaariColors.line1,
                  ),
                  boxShadow: _focusNode.hasFocus
                      ? NaariSpacing.focusRingShadow
                      : null,
                ),
                child: TextField(
                  controller: _textController,
                  focusNode: _focusNode,
                  onChanged: _handleQueryChanged,
                  style: textStyle,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    hintText: widget.hintText,
                    hintStyle: NaariTypography.body(
                      size: 17,
                      color: NaariColors.inkMuted,
                      height: 1.25,
                    ),
                    suffixIcon: _textController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear city search',
                            onPressed: () {
                              _textController.clear();
                              _handleQueryChanged('');
                            },
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
