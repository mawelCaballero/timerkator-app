import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class EstadisticasScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userId;
  final String accessToken;

  const EstadisticasScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userId,
    required this.accessToken,
  });

  @override
  State<EstadisticasScreen> createState() => _EstadisticasScreenState();
}

class _EstadisticasScreenState extends State<EstadisticasScreen> {
  final _authService = AuthService();
  int _totalHolidays = 0;
  int _consumedHolidayDays = 0;
  int _publicHolidays = 0;
  int _sickLeaves = 0;
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    // Obtener settings
    final settingsResult = await _authService.getUserSettings(
      widget.userId,
      widget.accessToken,
    );

    // Obtener calendario del año actual
    final currentYear = DateTime.now().year;
    final calendarResult = await _authService.getUserCalendar(
      widget.userId,
      currentYear,
      widget.accessToken,
    );

    if (mounted) {
      setState(() {
        _isLoading = false;
        if (settingsResult['success']) {
          _totalHolidays = settingsResult['settings']['totalHolidays'] ?? 0;
        }
        if (calendarResult['success']) {
          final yearEvents = calendarResult['yearEvents'];
          _consumedHolidayDays = _extractConsumedHolidayDays(yearEvents);

          // Obtener public holidays y sick leaves
          if (yearEvents != null) {
            // añadir log aquí para depuración
            print('yearEvents: $yearEvents');
            _publicHolidays = _countUniqueDays(yearEvents, 'public_holiday');
            _sickLeaves = _countUniqueDays(yearEvents, 'sick_leave');
          }
        }
        
        if (!settingsResult['success'] && !calendarResult['success']) {
          _errorMessage = settingsResult['error'] ?? 'Error desconocido';
        }
      });
    }
  }

  int _countUniqueDays(dynamic yearEvents, String eventType) {
    final uniqueDays = <String>{};

    if (yearEvents is List) {
      // Si yearEvents es un array
      for (var eventData in yearEvents) {
        if (eventData[eventType] is List) {
          for (var day in eventData[eventType]) {
            uniqueDays.add(day.toString());
          }
        }
      }
    } else if (yearEvents is Map) {
      // Si yearEvents es un objeto con meses como claves
      yearEvents.forEach((month, monthData) {
        if (monthData is Map && monthData[eventType] is List) {
          for (var day in monthData[eventType]) {
            uniqueDays.add(day.toString());
          }
        }
      });
    }
    print('Unique $eventType days: $uniqueDays'); 
    return uniqueDays.length;
  }

  int _extractConsumedHolidayDays(dynamic yearEvents) {
    final uniqueDaysSet = <String>{};

    if (yearEvents is List) {
      // Si yearEvents es un array
      for (var eventData in yearEvents) {
        final monthNumber = int.tryParse(eventData['month']?.toString() ?? '0') ?? 0;

        if (eventData['holiday'] is List && (eventData['holiday'] as List).isNotEmpty) {
          for (var day in eventData['holiday']) {
            final dayNumber = int.tryParse(day.toString()) ?? 0;
            if (dayNumber > 0 && monthNumber > 0) {
              final uniqueKey = '$monthNumber-$dayNumber';
              uniqueDaysSet.add(uniqueKey);
            }
          }
        }
      }
    } else if (yearEvents is Map) {
      // Si yearEvents es un objeto con meses como claves
      yearEvents.forEach((month, monthData) {
        final monthNumber = int.tryParse(month.toString()) ?? 0;

        if (monthData is Map && monthData['holiday'] is List && (monthData['holiday'] as List).isNotEmpty) {
          for (var day in monthData['holiday']) {
            final dayNumber = int.tryParse(day.toString()) ?? 0;
            if (dayNumber > 0 && monthNumber > 0) {
              final uniqueKey = '$monthNumber-$dayNumber';
              uniqueDaysSet.add(uniqueKey);
            }
          }
        }
      });
    }

    return uniqueDaysSet.length;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '¡Hola, ${widget.userName}!',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.userEmail,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Estadísticas',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          if (_isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else if (_errorMessage.isNotEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(_errorMessage),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _loadUserData,
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildStatCard(
                    icon: Icons.beach_access,
                    title: 'Días de Vacaciones',
                    value: '$_totalHolidays',
                    color: Colors.blue,
                  ),
                  _buildStatCard(
                    icon: Icons.wb_sunny,
                    title: 'Días Disfrutados',
                    value: '$_consumedHolidayDays',
                    color: Colors.green,
                  ),
                  _buildStatCard(
                    icon: Icons.public,
                    title: 'Public Holidays',
                    value: '$_publicHolidays',
                    color: Colors.orange,
                  ),
                  _buildStatCard(
                    icon: Icons.local_hospital,
                    title: 'Sick Leaves',
                    value: '$_sickLeaves',
                    color: Colors.purple,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
