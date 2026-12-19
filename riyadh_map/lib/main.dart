import 'package:flutter/material.dart';
import 'package:arcgis_maps/arcgis_maps.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapPage(),
    );
  }
}

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final _mapViewController = ArcGISMapView.createController();
  FeatureLayer? _featureLayer;

  Future<void> onMapViewReady() async {
    try {
      final tiledLayer = ArcGISTiledLayer.withUri(
        Uri.parse(
          'https://services.arcgisonline.com/arcgis/rest/services/World_Topo_Map/MapServer',
        ),
      );

      final basemap = Basemap.withBaseLayer(tiledLayer);
      final map = ArcGISMap.withBasemap(basemap);

      final usaPoint = ArcGISPoint(
        x: -98.5795,
        y: 39.8283,
        spatialReference: SpatialReference.wgs84,
      );

      map.initialViewpoint = Viewpoint.fromCenter(usaPoint, scale: 25000000);

      // Display the basemap first.
      _mapViewController.arcGISMap = map;

      await map.load();
      debugPrint('Map loaded successfully');

      // Create the feature table.
      final featureTable = ServiceFeatureTable.withUri(
        Uri.parse(
          'https://sampleserver6.arcgisonline.com/arcgis/rest/services/USA/MapServer/0',
        ),
      );

      final featureLayer = FeatureLayer.withFeatureTable(featureTable);

      await featureLayer.load();
      debugPrint('Feature layer loaded successfully');

      map.operationalLayers.add(featureLayer);
      _featureLayer = featureLayer;
    } catch (e) {
      debugPrint('GIS Error: $e');
    }
  }

  Future<void> onTap(Offset localPosition) async {
    final layer = _featureLayer;

    if (layer == null) return;

    try {
      layer.clearSelection();

      final result = await _mapViewController.identifyLayer(
        layer,
        screenPoint: localPosition,
        tolerance: 22,
        maximumResults: 1,
      );

      if (result.geoElements.isEmpty) return;

      final element = result.geoElements.first;

      if (element is! Feature) return;

      layer.selectFeature(element);

      final attributes = element.attributes;

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Feature Information'),
          content: SingleChildScrollView(child: Text(attributes.toString())),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (e) {
      debugPrint('Identify Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Esri Map Demo')),
      body: ArcGISMapView(
        controllerProvider: () => _mapViewController,
        onMapViewReady: onMapViewReady,
        onTap: onTap,
      ),
    );
  }
}
