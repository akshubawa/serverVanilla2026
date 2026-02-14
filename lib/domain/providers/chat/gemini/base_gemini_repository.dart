import 'package:servervanilla2026/domain/models/chats/candidates/candidates_model.dart';
import 'package:servervanilla2026/domain/models/chats/content/content_model.dart';

abstract class BaseGeminiRepository {
  Stream<Candidates> streamContent({required Content content});

  Future<String> promptForEmbedding({
    required String userPrompt,
    required Map<String, List<num>>? embeddings,
  });

  Future<Map<String, List<num>>> batchEmbedChunks({
    required List<String> textChunks,
  });

  double calculateEuclideanDistance({
    required List<num> vectorA,
    required List<num> vectorB,
  });
}
