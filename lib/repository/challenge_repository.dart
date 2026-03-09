// challenge_repository.dart

import 'package:testes_permissoes/model/challenge_model.dart';

class ChallengeRepository {
  final List<Challenge> _challenges = [
    Challenge(
      id: 'challenge_001',
      title: 'Cristais no Espelho d’Água',
      hint:
          'Procure esculturas que parecem cristais surgindo da água em frente a um grande quartel.',
      partialImagePath: 'assets/images/challenges/praca_cristais_parcial.png',
      touristSpotId: 'spot_001',
    ),

    Challenge(
      id: 'challenge_002',
      title: 'O Legado do Fundador',
      hint:
          'Encontre o memorial dedicado ao presidente que construiu Brasília.',
      partialImagePath: 'assets/images/challenges/memorial_jk_parcial.png',
      touristSpotId: 'spot_002',
    ),

    Challenge(
      id: 'challenge_003',
      title: 'O Gigante Verde da Cidade',
      hint:
          'Descubra um dos maiores parques urbanos do mundo, cheio de pistas e áreas de lazer.',
      partialImagePath: 'assets/images/challenges/parque_da_cidade_parcial.png',
      touristSpotId: 'spot_003',
    ),

    Challenge(
      id: 'challenge_004',
      title: 'Arte que Decora Brasília',
      hint:
          'Procure o espaço dedicado ao artista dos famosos azulejos geométricos da capital.',
      partialImagePath:
          'assets/images/challenges/fundacao_athos_bulcao_parcial.png',
      touristSpotId: 'spot_004',
    ),

    Challenge(
      id: 'challenge_005',
      title: 'Mãos que Tocam o Céu',
      hint:
          'Encontre a igreja famosa por suas colunas curvas que parecem mãos em oração.',
      partialImagePath: 'assets/images/challenges/catedral_parcial.png',
      touristSpotId: 'spot_005',
    ),

    Challenge(
      id: 'challenge_006',
      title: 'O Centro do Poder',
      hint:
          'Descubra a praça onde ficam os três poderes que governam o Brasil.',
      partialImagePath:
          'assets/images/challenges/praca_tres_poderes_parcial.png',
      touristSpotId: 'spot_006',
    ),
  ];

  List<Challenge> getAll() => _challenges;

  Challenge? getById(String id) {
    return _challenges.cast<Challenge?>().firstWhere(
      (s) => s?.id == id,
      orElse: () => null,
    );
  }

  Challenge? getBySpotId(String touristSpotId) {
    return _challenges.cast<Challenge?>().firstWhere(
      (c) => c?.touristSpotId == touristSpotId,
      orElse: () => null,
    );
  }
}
