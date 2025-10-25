import 'package:country_list/models/country.dart';
import 'package:flutter/material.dart';

class CountryListItem extends StatelessWidget {
  const CountryListItem({super.key, required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Image.network(
          country.flag,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(country.name),
        subtitle: Text('Capital: ${country.capital}\n${country.shortDescription}'),
        isThreeLine: true,
      ),
    );
  }
}