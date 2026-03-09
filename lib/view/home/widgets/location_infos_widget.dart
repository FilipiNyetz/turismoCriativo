import 'package:flutter/material.dart';
import 'package:testes_permissoes/viewModel/location_viewModel.dart';

class LocationInfosWidget extends StatelessWidget {
  final LocationViewModel locationVM;
  const LocationInfosWidget(this.locationVM, {super.key});

  @override
  Widget build(BuildContext context) {
    if (locationVM.isLoading) {
      return const Text("Buscando localização...");
    }

    if (locationVM.erro.isNotEmpty) {
      return Text(locationVM.erro, style: const TextStyle(color: Colors.red));
    }

    if (locationVM.lat != 0.0 || locationVM.long != 0.0) {
      return Text(
        "📍 ${locationVM.lat.toStringAsFixed(6)}, ${locationVM.long.toStringAsFixed(6)}",
      );
    }

    return const Text("Localização será capturada após a foto");
  }
}
