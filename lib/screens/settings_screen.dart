import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/diary_provider.dart';
import '../services/database_service.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Map<String, int> _statistics = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    final provider = context.read<DiaryProvider>();
    final stats = await provider.getStatistics();
    setState(() {
      _statistics = stats;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          // Statistics Section
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text(
                  '数据统计',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (_isLoading)
                  const CircularProgressIndicator()
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('日记', _statistics['entries'] ?? 0),
                      _buildStatItem('文件夹', _statistics['folders'] ?? 0),
                      _buildStatItem('标签', _statistics['tags'] ?? 0),
                      _buildStatItem('任务', _statistics['tasks'] ?? 0),
                    ],
                  ),
              ],
            ),
          ),

          const Divider(),

          // Data Management Section
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '数据管理',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('导出数据'),
            subtitle: const Text('将所有日记导出为JSON文件'),
            onTap: () => _exportData(),
          ),
          ListTile(
            leading: const Icon(Icons.upload),
            title: const Text('导入数据'),
            subtitle: const Text('从JSON文件导入日记'),
            onTap: () => _importData(),
          ),
          ListTile(
            leading: const Icon(Icons.share),
            title: const Text('分享应用'),
            onTap: () => _shareApp(),
          ),

          const Divider(),

          // About Section
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '关于',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info),
            title: Text('版本'),
            subtitle: Text('1.0.0'),
          ),
          const ListTile(
            leading: Icon(Icons.book),
            title: Text('Myself Dairy'),
            subtitle: Text('记录生活的点点滴滴'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int count) {
    return Column(
      children: [
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Future<void> _exportData() async {
    try {
      final db = DatabaseService();
      final entries = await db.getDiaryEntries();
      final folders = await db.getFolders();
      final tags = await db.getTags();
      final tasks = await db.getTasks();

      final exportData = {
        'exportDate': DateTime.now().toIso8601String(),
        'version': '1.0.0',
        'entries': entries.map((e) => e.toMap()).toList(),
        'folders': folders.map((f) => f.toMap()).toList(),
        'tags': tags.map((t) => t.toMap()).toList(),
        'tasks': tasks.map((t) => t.toMap()).toList(),
      };

      final jsonString = jsonEncode(exportData);
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'myself_diary_backup_${DateTime.now().millisecondsSinceEpoch}.json';
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(jsonString);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('数据已导出到: ${file.path}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导出失败: $e')),
        );
      }
    }
  }

  Future<void> _importData() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final jsonString = await file.readAsString();
        final importData = jsonDecode(jsonString);

        // TODO: Implement import logic
        // This would involve inserting the imported data into the database
        // while handling potential conflicts

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('数据导入功能开发中...')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导入失败: $e')),
        );
      }
    }
  }

  void _shareApp() {
    Share.share(
      '我正在使用 Myself Dairy 记录生活，推荐给你！',
      subject: 'Myself Dairy - 个人日记应用',
    );
  }
}
