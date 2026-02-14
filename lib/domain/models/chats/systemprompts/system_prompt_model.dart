class SystemPrompt {
  final String backStory;
  final String knowledgeBase;
  final String persona;

  SystemPrompt({
    required this.backStory,
    required this.knowledgeBase,
    required this.persona,
  });

  factory SystemPrompt.fromMap(Map<String, dynamic> data) {
    return SystemPrompt(
      backStory: data['type'] == 'backStory' ? data['prompt'] : '',
      knowledgeBase: data['type'] == 'knowledgeBase' ? data['prompt'] : '',
      persona: data['type'] == 'persona' ? data['prompt'] : '',
    );
  }
}

enum SystemPromptType {
   backStory,
  knowledgeBase,
  persona,
}
