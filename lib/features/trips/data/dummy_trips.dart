import 'package:ride_app/features/trips/data/trips.dart';

final List<Trips> dummyTrips = [
  Trips(
    id: '1',
    name: 'Trip 1',
    description: 'Description 1',
    imageUrl: 'https://via.placeholder.com/150',
    startDate: '2021-01-01',
    endDate: '2021-01-02',
    status: 'active',
    createdAt: '2021-01-01',
    updatedAt: '2021-01-02',
    createdBy: '1',
    updatedBy: '1',
  ),
  ...List.generate(40, (index) => Trips(
    id: '${index + 1}',
    name: 'Trip ${index + 1}',
    description: 'Description ${index + 1}',
    imageUrl: 'https://via.placeholder.com/150',
    startDate: '2021-01-01',
    endDate: '2021-01-02',
    status: 'active',
    createdAt: '2021-01-01',
    updatedAt: '2021-01-02',
    createdBy: '1',
    updatedBy: '1',
  )),
];