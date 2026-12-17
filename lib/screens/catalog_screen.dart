import 'package:flutter/material.dart';

import '../models/catalog_item.dart';
import '../widgets/theme_toggle_button.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool _isGridView = false;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cafe Catalog'),
        actions: <Widget>[
          ThemeToggleButton(onToggleTheme: widget.onToggleTheme),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            // Header bar with item count and List/Grid view toggle.
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 8.0),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      '${sampleItems.length} Menu Items (${_isGridView ? 'Grid View' : 'List View'})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  ToggleButtons(
                    isSelected: <bool>[!_isGridView, _isGridView],
                    onPressed: (int index) {
                      setState(() {
                        _isGridView = index == 1;
                      });
                    },
                    borderRadius: BorderRadius.circular(10.0),
                    borderColor: colorScheme.outlineVariant,
                    selectedBorderColor: colorScheme.primary,
                    constraints: const BoxConstraints(
                      minHeight: 36.0,
                      minWidth: 44.0,
                    ),
                    selectedColor: colorScheme.onPrimary,
                    fillColor: colorScheme.primary,
                    color: colorScheme.primary,
                    children: const <Widget>[
                      Tooltip(
                        message: 'List View',
                        child: Icon(Icons.view_list_rounded, size: 20.0),
                      ),
                      Tooltip(
                        message: 'Grid View',
                        child: Icon(Icons.grid_view_rounded, size: 20.0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Expanded gives the scrollable list/grid bounded height inside the Column.
            Expanded(
              child:
                  _isGridView ? _buildGridView(context) : _buildListView(context),
            ),
          ],
        ),
      ),
    );
  }

  /// View 1: Scrollable list built with ListView.builder (Card + ListTile).
  Widget _buildListView(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 16.0),
      itemCount: sampleItems.length,
      itemBuilder: (BuildContext context, int index) {
        final CatalogItem item = sampleItems[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 10.0),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 6.0,
            ),
            leading: CircleAvatar(
              radius: 24.0,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(
                item.icon,
                color: colorScheme.onPrimaryContainer,
                size: 24.0,
              ),
            ),
            title: Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              '${item.subtitle} • ${item.category}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 6.0,
              ),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Text(
                '${item.price.toStringAsFixed(2)} SAR',
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// View 2: Same data displayed in a responsive GridView.extent.
  Widget _buildGridView(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return GridView.extent(
      padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 16.0),
      maxCrossAxisExtent: 200.0,
      crossAxisSpacing: 12.0,
      mainAxisSpacing: 12.0,
      childAspectRatio: 0.85,
      children: sampleItems.map((CatalogItem item) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                CircleAvatar(
                  radius: 24.0,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    item.icon,
                    color: colorScheme.onPrimaryContainer,
                    size: 26.0,
                  ),
                ),
                const SizedBox(height: 10.0),
                Flexible(
                  child: Text(
                    item.title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 4.0),
                Flexible(
                  child: Text(
                    item.subtitle,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    '${item.price.toStringAsFixed(2)} SAR',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}