import '../../domain/entities/job_application_entity.dart';
import '../../../../core/utils/json_serialization_helper.dart';

class JobApplicationModel extends JobApplicationEntity {
  const JobApplicationModel({
    required super.id,
    required super.company,
    required super.position,
    required super.status,
    required super.applicationDate,
    super.interviewDate,
    super.notes,
  });

  /// Create JobApplicationModel from JobApplicationEntity
  factory JobApplicationModel.fromEntity(JobApplicationEntity entity) {
    return JobApplicationModel(
      id: entity.id,
      company: entity.company,
      position: entity.position,
      status: entity.status,
      applicationDate: entity.applicationDate,
      interviewDate: entity.interviewDate,
      notes: entity.notes,
    );
  }

  /// Create JobApplicationModel from JSON map
  factory JobApplicationModel.fromJson(Map<String, dynamic> json) {
    return JobApplicationModel(
      id: JsonSerializationHelper.safeGet<String>(json, 'id') ?? '',
      company: JsonSerializationHelper.safeGet<String>(json, 'company') ?? '',
      position: JsonSerializationHelper.safeGet<String>(json, 'position') ?? '',
      status: JsonSerializationHelper.safeGet<String>(json, 'status') ?? '',
      applicationDate: JsonSerializationHelper.safeGet<String>(json, 'applicationDate') ?? '',
      interviewDate: JsonSerializationHelper.safeGet<String?>(json, 'interviewDate'),
      notes: JsonSerializationHelper.safeGet<String?>(json, 'notes'),
    );
  }

  /// Convert JobApplicationModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company': company,
      'position': position,
      'status': status,
      'applicationDate': applicationDate,
      'interviewDate': interviewDate,
      'notes': notes,
    };
  }

  /// Convert to domain entity
  JobApplicationEntity toEntity() {
    return JobApplicationEntity(
      id: id,
      company: company,
      position: position,
      status: status,
      applicationDate: applicationDate,
      interviewDate: interviewDate,
      notes: notes,
    );
  }
}