import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DevPortfolioApp());
}

// Константи профілю (винесено з UI-розмітки після Code Review)
const String kAuthorName = 'Тетяна Чміль';
const String kAuthorRole = 'Junior Software Engineer · Група КІ-31';
const String kAuthorSpecialty = '123 «Комп\'ютерна інженерія»';
const String kAvatarPath = 'assets/images/tetiana_chmil.jpg';

class Project {
  final String title;
  final String stack;
  final String description;

  const Project({
    required this.title,
    required this.stack,
    required this.description,
  });
}

class DevPortfolioApp extends StatefulWidget {
  const DevPortfolioApp({super.key});

  @override
  State<DevPortfolioApp> createState() => _DevPortfolioAppState();
}

class _DevPortfolioAppState extends State<DevPortfolioApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevPortfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(isDarkMode: _isDarkMode, onThemeChanged: _toggleTheme),
    );
  }
}

// ==================== ЕКРАН 1: ГОЛОВНИЙ ====================
class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final List<Project> _projects = const [
    Project(
      title: 'DevPortfolio Web (Landing Page)',
      stack: 'HTML5, CSS3, JavaScript',
      description: 'Адаптивний персональний сайт-візитка студента-розробника із перемикачем темної/світлої теми та збереженням у localStorage.',
    ),
    Project(
      title: 'DevPortfolio Docker Stack',
      stack: 'Docker, Nginx Alpine, Redis',
      description: 'Контейнеризований веб-додаток із використанням оптимізованого Dockerfile та мультиконтейнерного docker-compose.',
    ),
    Project(
      title: 'Scrum Backlog Tracker',
      stack: 'Agile, Scrum, Trello',
      description: 'Навчальний проєкт із формування Product Backlog (User Stories у форматі Given-When-Then) та специфікації SRS.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DevPortfolio'),
        actions: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.dark_mode, size: 20),
                  Switch(value: isDarkMode, onChanged: onThemeChanged),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Картка профілю
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage(kAvatarPath),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kAuthorName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(kAuthorRole),
                          Text(
                            kAuthorSpecialty,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Мої проєкти',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Список проєктів
            Expanded(
              child: ListView.builder(
                itemCount: _projects.length,
                itemBuilder: (context, index) {
                  final project = _projects[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(Icons.folder_open),
                      title: Text(project.title),
                      subtitle: Text(project.stack),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProjectDetailsScreen(project: project),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            // Кнопка переходу до контактів (3-й екран)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.mail_outline),
                label: const Text('Зворотний зв\'язок'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ContactScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== ЕКРАН 2: ДЕТАЛІ ПРОЄКТУ ====================
class ProjectDetailsScreen extends StatelessWidget {
  final Project project;

  const ProjectDetailsScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Деталі проєкту')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              project.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Chip(
              avatar: const Icon(Icons.code, size: 18),
              label: Text(project.stack),
            ),
            const SizedBox(height: 16),
            const Text(
              'Опис:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              project.description,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Назад'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ContactScreen(),
                        ),
                      );
                    },
                    child: const Text('Написати автору'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== ЕКРАН 3: ЗВОРОТНИЙ ЗВ'ЯЗОК ====================
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  String _statusText = '';
  bool _isError = false;

  void _sendMessage() {
    final name = _nameController.text.trim();
    final msg = _messageController.text.trim();

    setState(() {
      if (name.isEmpty || msg.isEmpty) {
        _statusText = 'Будь ласка, заповніть ім\'я та текст повідомлення.';
      } else if (msg.length < 5) {
        _isError = true;
        _statusText = 'Повідомлення має містити щонайменше 5 символів.';
      } else {
        _isError = false;
        _statusText = 'Дякуємо, $name! Повідомлення «$msg» збережено.';
        _nameController.clear();
        _messageController.clear();
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _isError ? Colors.red : Colors.blue;

    return Scaffold(
      appBar: AppBar(title: const Text('Зворотний зв\'язок')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              maxLength: 50,
              decoration: const InputDecoration(
                labelText: 'Ваше ім\'я',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _messageController,
              maxLength: 500,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Повідомлення',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _sendMessage,
                child: const Text('Надіслати'),
              ),
            ),
            if (_statusText.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: statusColor),
                ),
                child: Text(_statusText),
              ),
            ],
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('На головний екран'),
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
