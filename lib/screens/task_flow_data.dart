class TaskFlowItem {
  TaskFlowItem({
    required this.title,
    required this.description,
    required this.assignee,
    required this.deadline,
    this.status = 'Belum dimulai',
    this.progress = 0,
    this.resultFile = '',
    this.fileSize = '',
    this.memberNote = '',
    this.coordinatorFeedback = '',
    this.isDemoTask = false,
  });

  final String title;
  final String description;
  final String assignee;
  DateTime deadline;
  String status;
  double progress;
  String resultFile;
  String fileSize;
  String memberNote;
  String coordinatorFeedback;
  final bool isDemoTask;

  static const _months = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
  static const _shortMonths = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
  String get shortDeadline => '${deadline.day} ${_shortMonths[deadline.month - 1]}';
  String get fullDeadline => '${deadline.day} ${_months[deadline.month - 1]} ${deadline.year}';
}

abstract final class TaskFlowDemo {
  static final List<TaskFlowItem> tasks = [
    TaskFlowItem(
      title: 'Desain poster utama',
      description: 'Desain feed dan story untuk Festival Kampus 2026.',
      assignee: 'Nadia Putri',
      deadline: DateTime(2026, 11, 18),
      status: 'Menunggu revisi',
      progress: .75,
      resultFile: 'poster_revisi_v2.png',
      fileSize: 'PNG · 2,4 MB',
      memberNote: 'Versi terbaru sudah mengikuti warna identitas event.',
      isDemoTask: true,
    ),
    TaskFlowItem(
      title: 'Susun rundown acara',
      description: 'Susun urutan acara dari pembukaan hingga penutupan Festival Kampus 2026.',
      assignee: 'Karina Putri',
      deadline: DateTime(2026, 11, 20),
      status: 'Dikerjakan',
      progress: .55,
      isDemoTask: true,
    ),
    TaskFlowItem(
      title: 'Caption teaser acara',
      description: 'Tulis caption teaser untuk kanal media sosial event.',
      assignee: 'Karina Putri',
      deadline: DateTime(2026, 11, 20),
      status: 'Dikerjakan',
      progress: .55,
      isDemoTask: true,
    ),
    TaskFlowItem(
      title: 'Brief talent panggung',
      description: 'Siapkan brief untuk pengisi acara dan talent panggung.',
      assignee: 'Raka Aditya',
      deadline: DateTime(2026, 11, 22),
      status: 'Belum dimulai',
      progress: .1,
      isDemoTask: true,
    ),
    TaskFlowItem(
      title: 'Jadwal publikasi',
      description: 'Susun dan publikasikan jadwal konten event.',
      assignee: 'Jeno Pratama',
      deadline: DateTime(2026, 11, 14),
      status: 'Selesai',
      progress: 1,
      isDemoTask: true,
    ),
  ];

  static TaskFlowItem activeTask = tasks[0];

  static List<TaskFlowItem> get memberTasks => tasks
      .where((task) => task.title == 'Desain poster utama' || task.title == 'Susun rundown acara')
      .toList();

  static List<TaskFlowItem> get recentCoordinatorTasks {
    final created = tasks.where((task) => !task.isDemoTask);
    final demo = tasks.where((task) => task.isDemoTask &&
        (task.title == 'Desain poster utama' || task.title == 'Susun rundown acara'));
    return [...created, ...demo].take(2).toList();
  }

  static List<TaskFlowItem> get kanbanTasks {
    final result = tasks.toList();
    int rank(TaskFlowItem task) => switch (task.title) {
      'Desain poster utama' => 0,
      'Caption teaser acara' => 1,
      'Brief talent panggung' => 2,
      'Jadwal publikasi' => 3,
      'Susun rundown acara' => 4,
      _ => 5,
    };
    result.sort((a, b) => rank(a).compareTo(rank(b)));
    return result;
  }
}
