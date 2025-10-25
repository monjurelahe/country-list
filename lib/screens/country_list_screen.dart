import 'package:country_list/bloc/country.bloc.dart';
import 'package:country_list/bloc/country_event.dart';
import 'package:country_list/repo/country_repo.dart';
import 'package:country_list/widgets/searchable_country_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryListScreen extends StatelessWidget {
  const CountryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return CountryBloc(
          countryRepository: CountryRepository(),
        )..add(FetchCountries());
      },
      child: Scaffold(
        backgroundColor: Colors.teal[50],
        appBar: AppBar(title: const Text('Country List'), backgroundColor: Colors.blueGrey,),
        body: SafeArea(child: SearchableCountryList())
      ),
    );
  }
}
