class WorkshopQuestion {
  final String id;
  final String questionTextAr;

  WorkshopQuestion({required this.id, required this.questionTextAr});
}

class WorkshopModel {
  final String id;
  final String titleAr;
  final String characterName;
  final List<WorkshopQuestion> questions;

  WorkshopModel({
    required this.id, 
    required this.titleAr, 
    required this.characterName, 
    required this.questions,
  });
}