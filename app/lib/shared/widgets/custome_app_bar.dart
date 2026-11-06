import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/designer_tokens.dart';

const double _kTitleWidthFactor = .56;

class CustomAppBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? imageAsset;
  final Widget? searchWidget;
  final List<Widget> slivers;
  final VoidCallback? onBack;

  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.imageAsset,
    this.searchWidget,
    this.slivers = const [],
    this.onBack,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasRichHeader =
        subtitle != null || imageAsset != null || searchWidget != null;

    return Scaffold(
      backgroundColor: scheme.surface,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          hasRichHeader
              ? SliverPersistentHeader(
            pinned: true,
            delegate: _SmartHeaderDelegate(
              title: title,
              subtitle: subtitle,
              imageAsset: imageAsset,
              searchWidget: searchWidget,
              scheme: scheme,
              onBack: onBack,
              topInset: MediaQuery.paddingOf(context).top,
              screenWidth: MediaQuery.sizeOf(context).width,
              textScaler: MediaQuery.textScalerOf(context),
            ),
          )
              : _SimpleHeader(title: title, scheme: scheme, onBack: onBack),
          ...slivers,
          SliverToBoxAdapter(
            child: SizedBox(
              height: bottomNavigationBar != null ? 120 : 30,
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleHeader extends StatelessWidget {
  final String title;
  final ColorScheme scheme;
  final VoidCallback? onBack;

  const _SimpleHeader({
    required this.title,
    required this.scheme,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 100,
      backgroundColor: scheme.surface,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: (context.canPop() || onBack != null)
          ? Padding(
        padding: const EdgeInsets.only(left: 16),
        child: GestureDetector(
          onTap: onBack ??
                  () {
                if (context.canPop()) context.pop();
              },
          child: _BackButton(scheme: scheme),
        ),
      )
          : null,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class _SmartHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String title;
  final String? subtitle;
  final String? imageAsset;
  final Widget? searchWidget;
  final ColorScheme scheme;
  final VoidCallback? onBack;
  final double topInset;
  final double screenWidth;
  final TextScaler textScaler;

  _SmartHeaderDelegate({
    required this.title,
    this.subtitle,
    this.imageAsset,
    this.searchWidget,
    required this.scheme,
    this.onBack,
    required this.topInset,
    required this.screenWidth,
    required this.textScaler,
  });

  double get _sidePad => 20;
  double get _backButtonSize => screenWidth * .11;
  double get _backButtonTop => topInset + 6;
  double get _searchHeight => 54;
  double get _searchBottomPad => 20;
  double get _searchTopGap => 16;

  double get _searchCollapsedTop =>
      _backButtonTop + _backButtonSize + 8;

  double get _searchExpandedLeft => _sidePad;
  double get _searchExpandedWidth => (screenWidth * .6) - _sidePad;

  double get _searchCollapsedLeft => _sidePad;
  double get _searchCollapsedWidth => screenWidth - _sidePad * 2;

  double get _titleFontSizeScaled => textScaler.scale(screenWidth * .075);
  double get _subFontSizeScaled => textScaler.scale(screenWidth * .034);

  double get _titleColumnWidth => imageAsset != null
      ? screenWidth * _kTitleWidthFactor - _sidePad
      : screenWidth - _sidePad * 2;

  double _measureHeight(
      String? text,
      double scaledFontSize,
      FontWeight weight,
      int maxLines,
      ) {
    if (text == null) return 0;
    final p = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontSize: scaledFontSize,
          fontWeight: weight,
          height: 1.05,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: maxLines,
    )..layout(maxWidth: _titleColumnWidth);
    final h = p.height;
    p.dispose();
    return h;
  }

  double get _titleHeight =>
      _measureHeight(title, _titleFontSizeScaled, FontWeight.w900, 2);
  double get _subHeight => subtitle == null
      ? 0
      : screenWidth * .012 +
      _measureHeight(subtitle!, _subFontSizeScaled, FontWeight.normal, 2);
  double get _textBlockHeight => _titleHeight + _subHeight;
  double get _mascotHeight =>
      imageAsset == null ? 0.0 : (_textBlockHeight * 1.15).clamp(120.0, 170.0);
  double get _contentRowHeight =>
      _textBlockHeight > _mascotHeight ? _textBlockHeight : _mascotHeight;

  double get _contentRowTop {
    return _backButtonTop + _backButtonSize + 12;
  }
  @override
  double get maxExtent {
    double h = _contentRowTop + _contentRowHeight;
    if (searchWidget != null) {
      h += _searchTopGap + _searchHeight + _searchBottomPad;
    } else {
      h += _searchBottomPad;
    }
    return h;
  }

  @override
  double get minExtent {
    if (searchWidget != null) {
      return _searchCollapsedTop + _searchHeight + 8;
    }
    return _backButtonTop + _backButtonSize + 8;
  }

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    final range = maxExtent - minExtent;
    final progress =
    range <= 0 ? 1.0 : (shrinkOffset / range).clamp(0.0, 1.0);
    final t = Curves.easeOutCubic.transform(progress);
    final contentOpacity = (1 - progress * 1.6).clamp(0.0, 1.0);

    final searchTop = lerpDouble(
      maxExtent - _searchBottomPad - _searchHeight,
      _searchCollapsedTop,
      t,
    )!;
    final searchLeft = lerpDouble(
      _searchExpandedLeft,
      _searchCollapsedLeft,
      t,
    )!;
    final searchWidth = lerpDouble(
      _searchExpandedWidth,
      _searchCollapsedWidth,
      t,
    )!;

    return ClipRect(
      child: ColoredBox(
        color: scheme.surface,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: _sidePad,
              right: _sidePad,
              top: _contentRowTop,
              child: Opacity(
                opacity: contentOpacity,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: screenWidth * .075,
                                fontWeight: FontWeight.w900,
                                color: scheme.onSurface,
                                height: 1.05,
                              ),
                            ),
                            if (subtitle != null) ...[
                              SizedBox(height: screenWidth * .012),
                              Text(
                                subtitle!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: screenWidth * .034,
                                  color: scheme.onSurfaceVariant,
                                  height: 1.25,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (imageAsset != null) ...[
                        const SizedBox(width: 12),
                        SizedBox(

                          height: _mascotHeight,
                          child: Image.asset(
                            imageAsset!,
                            fit: BoxFit.contain,
                            alignment: Alignment.bottomRight,
                            errorBuilder: (_, __, ___) =>
                            const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              top: _backButtonTop,
              left: 16,
              right: 16,
              child: SizedBox(
                height: _backButtonSize,
                child: Row(
                  children: [
                    if (onBack != null || Navigator.of(context).canPop())
                      GestureDetector(
                        onTap: onBack ??
                                () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              }
                            },
                        child: _BackButton(scheme: scheme),
                      )
                    else
                      SizedBox(width: _backButtonSize),
                    const Spacer(),
                    Flexible(
                      flex: 0,
                      child: AnimatedOpacity(
                        opacity: progress,
                        duration: const Duration(milliseconds: 120),
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: screenWidth * .045,
                            fontWeight: FontWeight.w800,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(width: _backButtonSize),
                  ],
                ),
              ),
            ),

            if (searchWidget != null)
              Positioned(
                top: searchTop,
                left: searchLeft,
                width: searchWidth,
                height: _searchHeight,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: searchWidget!,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SmartHeaderDelegate old) {
    return old.title != title ||
        old.subtitle != subtitle ||
        old.imageAsset != imageAsset ||
        old.searchWidget != searchWidget ||
        old.scheme != scheme ||
        old.topInset != topInset ||
        old.screenWidth != screenWidth ||
        old.textScaler != textScaler;
  }
}

class _BackButton extends StatelessWidget {
  final ColorScheme scheme;
  const _BackButton({required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: td(Colors.white, const Color(0xFF2A211B)),
        border: Border.all(color: Colors.white.withOpacity(.9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 3,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: scheme.onSurface,
        ),
      ),
    );
  }
}