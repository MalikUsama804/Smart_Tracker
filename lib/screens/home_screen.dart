import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';
import 'map_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = Provider.of<ActivityProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("SmartTracker"),
        actions: [
          IconButton(
            onPressed: () => p.fetchFromApi(),
            icon: Icon(Icons.cloud_download),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => p.addActivity(),
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: p.activities.length,
        itemBuilder: (c, i) {
          final a = p.activities[i];

          Widget leadingWidget;
          if (a.imagePath.startsWith('http')) {
            leadingWidget = Image.network(
              a.imagePath,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Icon(Icons.broken_image),
            );
          } else {
            // local file may not exist in emulator — handle safely
            try {
              leadingWidget = Image.file(
                File(a.imagePath),
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              );
            } catch (e) {
              leadingWidget = Icon(Icons.image);
            }
          }

          return ListTile(
            leading: leadingWidget,
            title: Text("Lat: ${a.latitude}, Lng: ${a.longitude}"),
            subtitle: Text(a.timestamp.toString()),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MapScreen(
                  lat: a.latitude,
                  lng: a.longitude,
                ),
              ),
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () => p.deleteActivity(a.id),
            ),
          );
        },
      ),
    );
  }
}
