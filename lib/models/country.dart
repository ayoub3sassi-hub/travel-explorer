class Country {
  final String name;
  final String? officialName;
  final String? capital;
  final String? region;
  final String? flag;
  final int? population;
  final String? cca3;

  Country({
    required this.name,
    this.officialName,
    this.capital,
    this.region,
    this.flag,
    this.population,
    this.cca3,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    final names = json['names'] as Map<String, dynamic>? ?? {};
    final codes = json['codes'] as Map<String, dynamic>? ?? {};
    final flagData = json['flag'] as Map<String, dynamic>? ?? {};

    final capitals = json['capitals'] as List? ?? [];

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
    );
  }
}
