import 'package:flutter_test/flutter_test.dart';
import 'package:myportofolio_mobile/models/project.dart';

void main() {
  group('Project Model Test', () {
    test('Project dapat dibuat dari JSON', () {
      final project = Project.fromJson({
        'id': '1',
        'title': 'My Portfolio',
        'description': 'Portfolio website',
        'tech_stack': 'Flutter, Django',
        'project_url': 'https://example.com',
      });

      expect(project.id, '1');
      expect(project.title, 'My Portfolio');
      expect(project.techStack, 'Flutter, Django');
      expect(project.projectImageUrl, '');
    });

    test('ID tidak disertakan saat mengubah Project ke JSON', () {
      const project = Project(
        id: '1',
        title: 'My Portfolio',
        description: 'Portfolio website',
        techStack: 'Flutter, Django',
        projectUrl: 'https://example.com',
      );

      final json = project.toJson();

      expect(json.containsKey('id'), false);
      expect(json['title'], 'My Portfolio');
      expect(json['tech_stack'], 'Flutter, Django');
    });
  });
}
