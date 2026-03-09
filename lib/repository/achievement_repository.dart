import 'dart:io';

import 'package:testes_permissoes/model/achievement_model.dart';

class AchievementRepository {
  final List<Achievement> _achievements = [
    Achievement(
      id: 'achievement_001',
      challengeId: 'challenge_001',
      fullImagePath: 'assets/images/achievments/praca_cristais_total.jpg',
      historicalDescription:
          'A Praça dos Cristais foi inaugurada em 1970 no Setor Militar Urbano de Brasília e projetada pelo renomado paisagista Roberto Burle Marx, integrando arte, paisagismo e arquitetura modernista na capital brasileira.',
      funFact:
          'O nome da praça vem das esculturas geométricas que lembram cristais emergindo da água, criando um dos cenários paisagísticos mais únicos e fotogênicos de BrasíÍlia.',
    ),
    Achievement(
      id: 'achievement_002',
      challengeId: 'challenge_002',
      fullImagePath: 'assets/images/achievments/memorial_jk.jpg',
      historicalDescription:
          'Inaugurado em 1981, o Memorial JK foi projetado por Oscar Niemeyer para homenagear o ex-presidente Juscelino Kubitschek, fundador de Brasília, reunindo objetos, fotos e documentos sobre sua vida e a construção da capital.',
      funFact:
          'O memorial abriga o túmulo de Juscelino Kubitschek e possui uma estátua de 28 metros de altura do presidente, tornando-se um dos monumentos mais simbólicos de Brasília.',
    ),

    Achievement(
      id: 'achievement_003',
      challengeId: 'challenge_003',
      fullImagePath: 'assets/images/achievments/parque_da_cidade.jpg',
      historicalDescription:
          'Inaugurado em 1978, o Parque da Cidade Sarah Kubitschek é um dos maiores parques urbanos do mundo e foi projetado por Lúcio Costa para oferecer lazer, esporte e contato com a natureza aos moradores de Brasília.',
      funFact:
          'Com mais de 400 hectares, o parque possui pistas de corrida, ciclovias, parques infantis e áreas para eventos, sendo um dos locais mais frequentados pelos brasilienses.',
    ),
    Achievement(
      id: 'achievement_004',
      challengeId: 'challenge_004',
      fullImagePath: 'assets/images/achievments/fundacao_athos_bulcao.jpg',
      historicalDescription:
          'A Fundação Athos Bulcão foi criada em 1992 para preservar e divulgar a obra do artista Athos Bulcão, responsável por muitos dos painéis de azulejos que marcaram a identidade visual de Brasília.',
      funFact:
          'Athos Bulcão trabalhou ao lado de Oscar Niemeyer em diversos projetos da capital, e seus azulejos geométricos se tornaram uma das marcas mais reconhecidas da arquitetura de Brasília.',
    ),
    Achievement(
      id: "achievement_005",
      challengeId: "challenge_005",
      fullImagePath: "assets/images/achievments/catedral.jpg",
      historicalDescription:
          'A Catedral Metropolitana de Brasília foi projetada por Oscar Niemeyer e inaugurada em 1970, tornando-se um dos principais símbolos da arquitetura moderna da capital brasileira.',
      funFact:
          'Sua estrutura possui 16 colunas curvas que se elevam em direção ao céu, criando o formato de mãos em oração e permitindo a entrada de luz natural através de seus vitrais coloridos.',
    ),
    Achievement(
      id: "achievement_006",
      challengeId: "challenge_006",
      fullImagePath: "assets/images/achievments/praca_tres_poderes.jpg",
      historicalDescription:
        'A Praça dos Três Poderes foi projetada por Lúcio Costa e inaugurada em 1960 como parte do plano urbanístico de Brasília, reunindo as sedes dos três poderes da República: Executivo, Legislativo e Judiciário.',
      funFact:
        'Na praça estão localizados o Palácio do Planalto, o Congresso Nacional e o Supremo Tribunal Federal, simbolizando a independência e o equilíbrio entre os poderes do Brasil.',
    ),

  ];

  List<Achievement> getAll() => _achievements;

  List<Achievement> getUnlocked() =>
      _achievements.where((a) => a.isUnlocked).toList();

  Achievement? getByChallengeId(String challengeId) {
    return _achievements.cast<Achievement?>().firstWhere(
      (a) => a?.challengeId == challengeId,
      orElse: () => null,
    );
  }

  bool isCompleted(String challengeId) {
    return _achievements.any(
      (a) => a.challengeId == challengeId && a.isUnlocked,
    );
  }

  void unlock(String challengeId, String capturedPhotoPath) {
    final index = _achievements.indexWhere((a) => a.challengeId == challengeId);
    if (index != -1) {
      _achievements[index] = _achievements[index].unlock(capturedPhotoPath);
    }
  }
}
