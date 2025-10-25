import 'package:country_list/bloc/country_event.dart';
import 'package:country_list/bloc/country_state.dart';
import 'package:country_list/repo/country_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository _countryRepository;

  CountryBloc({required CountryRepository countryRepository})
      : _countryRepository = countryRepository,
        super(CountryInitial()) {
    on<FetchCountries>(_onFetchCountries);
  }

  Future<void> _onFetchCountries(
      FetchCountries event, 
      Emitter<CountryState> emit) async {
    emit(CountryLoading());
    try {
      final countries = await _countryRepository.getCountries();
      emit(CountrySuccess(countries));
    } catch (e) {
      emit(CountryError(e.toString()));
    }
  }
}