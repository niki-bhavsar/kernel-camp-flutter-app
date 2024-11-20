import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/project_list_entity.dart';
import 'package:kernel_camp/data/entity/task_list_entity.dart';
import 'package:kernel_camp/data/entity/time_card_list_entity.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/data/service/timecard_service.dart';

abstract interface class TimeCardRepository {
  Future<CallResult<TimeCardListEntity>> getTimeCardData(
    String startDate,
    String endDate,
    String projectId,
    String userId,
  );

  Future<CallResult<ProjectListEntity>> getProjects();

  Future<CallResult<TaskListEntity>> getProjectTask(String projectId);

  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(
    String trackerId,
    String projectId,
    String taskId,
    String taskTitle,
    String taskDesc,
    String taskDate,
    String taskHours,
  );

  Future<CallResult<BaseEntity>> deleteTimeCard(String taskTrackerId);
}

base class TimeCardRepositoryImpl implements TimeCardRepository {
  final TimeCardService timeCardService;

  TimeCardRepositoryImpl({
    required this.timeCardService,
  });

  @override
  Future<CallResult<TimeCardListEntity>> getTimeCardData(
    String startDate,
    String endDate,
    String projectId,
    String userId,
  ) {
    return timeCardService.getTimeCardData(startDate, endDate, projectId, userId);
  }

  @override
  Future<CallResult<ProjectListEntity>> getProjects() {
    return timeCardService.getProjects();
  }

  @override
  Future<CallResult<TaskListEntity>> getProjectTask(String projectId) {
    return timeCardService.getProjectTask(projectId);
  }

  @override
  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(
    String trackerId,
    String projectId,
    String taskId,
    String taskTitle,
    String taskDesc,
    String taskDate,
    String taskHours,
  ) {
    return timeCardService.manageTimeTrackerEntry(
      trackerId,
      projectId,
      taskId,
      taskTitle,
      taskDesc,
      taskDate,
      taskHours,
    );
  }

  @override
  Future<CallResult<BaseEntity>> deleteTimeCard(String taskTrackerId) {
    return timeCardService.deleteTimeCard(taskTrackerId);
  }
}
