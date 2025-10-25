import 'package:country_list/bloc/country.bloc.dart';
import 'package:country_list/bloc/country_event.dart';
import 'package:country_list/bloc/country_state.dart';
import 'package:country_list/models/country.dart';
import 'package:country_list/widgets/country_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchableCountryList extends StatelessWidget {
  const SearchableCountryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<CountryBloc, CountryState>(
            builder: (context, state) {
              if (state is CountryLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CountrySuccess) {
                return _buildCountryList(state.countries, context);
              } else if (state is CountryError) {
                return _buildErrorWidget(state.message, context);
              }
              return const Center(child: Text('Please wait...'));
            },
          ),
        ),
      ],
    );
  }
}

Widget _buildCountryList(List<Country> countries, BuildContext context) {
  return RefreshIndicator(
      onRefresh: () async {
         context.read<CountryBloc>().add(FetchCountries());
      },
    child: ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: countries.length,
      itemBuilder: (context, index) {
        final country = countries[index];
        return CountryListItem(country: country);
      },
    ),
  );
}


Widget _buildErrorWidget(String message, BuildContext context) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Error: $message'),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            context.read<CountryBloc>().add(FetchCountries());
          },
          child: const Text('Retry'),
        ),
      ],
    ),
  );
}


