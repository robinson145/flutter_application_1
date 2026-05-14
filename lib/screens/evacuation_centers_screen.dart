import 'package:flutter/material.dart';

class EvacuationCentersScreen extends StatelessWidget {
  const EvacuationCentersScreen({super.key});

  final List<Map<String, dynamic>> evacuationCenters = const [
    {
      'barangay': 'Centro Poblacion',
      'centers': [
        {'name': 'Oas Central School', 'type': 'School', 'capacity': '200+', 'status': 'Active'},
        {'name': 'Oas Municipal Gymnasium', 'type': 'Gym', 'capacity': '300+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Jose',
      'centers': [
        {'name': 'San Jose Elementary School', 'type': 'School', 'capacity': '150+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Juan',
      'centers': [
        {'name': 'San Juan National High School', 'type': 'School', 'capacity': '180+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Miguel',
      'centers': [
        {'name': 'San Miguel Barangay Hall', 'type': 'Barangay Hall', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Ramon',
      'centers': [
        {'name': 'San Ramon Elementary School', 'type': 'School', 'capacity': '120+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Vicente',
      'centers': [
        {'name': 'San Vicente Multi-Purpose Hall', 'type': 'Hall', 'capacity': '100+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Agustin',
      'centers': [
        {'name': 'San Agustin Elementary School', 'type': 'School', 'capacity': '140+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Antonio',
      'centers': [
        {'name': 'San Antonio Barangay Hall', 'type': 'Barangay Hall', 'capacity': '90+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Isidro',
      'centers': [
        {'name': 'San Isidro Elementary School', 'type': 'School', 'capacity': '130+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'San Pascual',
      'centers': [
        {'name': 'San Pascual Elementary School', 'type': 'School', 'capacity': '110+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Rizal',
      'centers': [
        {'name': 'Rizal Elementary School', 'type': 'School', 'capacity': '100+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Badbad',
      'centers': [
        {'name': 'Badbad Elementary School', 'type': 'School', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Badian',
      'centers': [
        {'name': 'Badian Elementary School', 'type': 'School', 'capacity': '90+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Bagsa',
      'centers': [
        {'name': 'Bagsa Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Bagumbayan',
      'centers': [
        {'name': 'Bagumbayan Elementary School', 'type': 'School', 'capacity': '85+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Balogo',
      'centers': [
        {'name': 'Balogo Elementary School', 'type': 'School', 'capacity': '75+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Banao',
      'centers': [
        {'name': 'Banao Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Bangiawon',
      'centers': [
        {'name': 'Bangiawon Elementary School', 'type': 'School', 'capacity': '65+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Bogtong',
      'centers': [
        {'name': 'Bogtong Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Bongoran',
      'centers': [
        {'name': 'Bongoran Elementary School', 'type': 'School', 'capacity': '55+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Busac',
      'centers': [
        {'name': 'Busac Elementary School', 'type': 'School', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Cadawag',
      'centers': [
        {'name': 'Cadawag Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Cagmanaba',
      'centers': [
        {'name': 'Cagmanaba Elementary School', 'type': 'School', 'capacity': '90+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Calaguimit',
      'centers': [
        {'name': 'Calaguimit Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Calpi',
      'centers': [
        {'name': 'Calpi Elementary School', 'type': 'School', 'capacity': '65+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Calzada',
      'centers': [
        {'name': 'Calzada Elementary School', 'type': 'School', 'capacity': '75+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Camagong',
      'centers': [
        {'name': 'Camagong Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Casinagan',
      'centers': [
        {'name': 'Casinagan Elementary School', 'type': 'School', 'capacity': '85+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Coliat',
      'centers': [
        {'name': 'Coliat Elementary School', 'type': 'School', 'capacity': '50+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Del Rosario',
      'centers': [
        {'name': 'Del Rosario Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Gumabao',
      'centers': [
        {'name': 'Gumabao Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Ilaor Norte',
      'centers': [
        {'name': 'Ilaor Norte Elementary School', 'type': 'School', 'capacity': '100+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Ilaor Sur',
      'centers': [
        {'name': 'Ilaor Sur Elementary School', 'type': 'School', 'capacity': '90+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Iraya Norte',
      'centers': [
        {'name': 'Iraya Norte Elementary School', 'type': 'School', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Iraya Sur',
      'centers': [
        {'name': 'Iraya Sur Elementary School', 'type': 'School', 'capacity': '75+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Manga',
      'centers': [
        {'name': 'Manga Elementary School', 'type': 'School', 'capacity': '65+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Maporong',
      'centers': [
        {'name': 'Maporong Elementary School', 'type': 'School', 'capacity': '55+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Maramba',
      'centers': [
        {'name': 'Maramba Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Matambo',
      'centers': [
        {'name': 'Matambo Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Mayag',
      'centers': [
        {'name': 'Mayag Elementary School', 'type': 'School', 'capacity': '50+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Mayao',
      'centers': [
        {'name': 'Mayao Elementary School', 'type': 'School', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Moroponros',
      'centers': [
        {'name': 'Moroponros Elementary School', 'type': 'School', 'capacity': '45+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Nagas',
      'centers': [
        {'name': 'Nagas Elementary School', 'type': 'School', 'capacity': '65+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Obaliw-Rinas',
      'centers': [
        {'name': 'Obaliw-Rinas Elementary School', 'type': 'School', 'capacity': '55+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Pistola',
      'centers': [
        {'name': 'Pistola Elementary School', 'type': 'School', 'capacity': '50+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Ramay',
      'centers': [
        {'name': 'Ramay Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Saban',
      'centers': [
        {'name': 'Saban Elementary School', 'type': 'School', 'capacity': '70+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Tablon',
      'centers': [
        {'name': 'Tablon Elementary School', 'type': 'School', 'capacity': '80+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Talisay',
      'centers': [
        {'name': 'Talisay Elementary School', 'type': 'School', 'capacity': '75+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Talongog',
      'centers': [
        {'name': 'Talongog Elementary School', 'type': 'School', 'capacity': '60+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Tapel',
      'centers': [
        {'name': 'Tapel Elementary School', 'type': 'School', 'capacity': '55+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Tobgon',
      'centers': [
        {'name': 'Tobgon Elementary School', 'type': 'School', 'capacity': '50+', 'status': 'Active'},
      ],
    },
    {
      'barangay': 'Tobog',
      'centers': [
        {'name': 'Tobog Elementary School', 'type': 'School', 'capacity': '45+', 'status': 'Active'},
      ],
    },
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Full':
        return Colors.orange;
      case 'Closed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evacuation Centers'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: evacuationCenters.length,
        itemBuilder: (context, index) {
          final barangayData = evacuationCenters[index];
          final barangayName = barangayData['barangay'] as String;
          final centers = barangayData['centers'] as List<Map<String, dynamic>>;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: Colors.red.withOpacity(0.1),
                child: const Icon(Icons.location_on, color: Colors.red, size: 20),
              ),
              title: Text(
                barangayName,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                '${centers.length} center${centers.length > 1 ? 's' : ''}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
              children: centers.map((center) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: ListTile(
                      leading: Icon(
                        center['type'] == 'School'
                            ? Icons.school
                            : center['type'] == 'Gym'
                                ? Icons.sports_gymnastics
                                : center['type'] == 'Hall'
                                    ? Icons.meeting_room
                                    : Icons.account_balance,
                        color: Colors.red[300],
                      ),
                      title: Text(
                        center['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(Icons.people, size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Text(
                            'Capacity: ${center['capacity']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(center['status'])
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              center['status'],
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: _getStatusColor(center['status']),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}