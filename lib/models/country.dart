
class Country {
  final String name;
  final String? officialName;
  final String? capital;
  final String? region;
  final String? flag;
  final int? population;
  final String? cca3;
  final double? area;
  final String? currency;

  Country({
    required this.name,
    this.officialName,
    this.capital,
    this.region,
    this.flag,
    this.population,
    this.cca3,
    this.area,
    this.currency,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    final names = json['names'] as Map<String, dynamic>? ?? {};
    final codes = json['codes'] as Map<String, dynamic>? ?? {};
    final flagData = json['flag'] as Map<String, dynamic>? ?? {};

    final capitals = json['capitals'] as List? ?? [];

    // Superficie
    final areaData = json['area'];
    double? countryArea;

    if (areaData is Map) {
      countryArea = (areaData['kilometers'] as num?)?.toDouble();
    } else if (areaData is num) {
      countryArea = areaData.toDouble();
    }

    // Devise
    final currencies = json['currencies'] as List? ?? [];
    String? countryCurrency;

    if (currencies.isNotEmpty && currencies.first is Map) {
      countryCurrency = currencies.first['code']?.toString();
    }

    return Country(
      name: names['common'] ?? 'Unknown',
      officialName: names['official'],
      capital: capitals.isNotEmpty
          ? capitals.first['name']
          : null,
      region: json['region'],
      flag: flagData['url_png'],
      population: json['population'],
      cca3: codes['alpha_3'],
      area: countryArea,
      currency: countryCurrency,
    );
  }
}
