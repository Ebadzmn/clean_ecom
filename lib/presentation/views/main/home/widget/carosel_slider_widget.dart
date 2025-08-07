import 'package:carousel_slider/carousel_slider.dart';
import 'package:clean_e_commarce/presentation/views/main/home/carosel_slider/carosel_slider_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CaroselSliderWidget extends StatelessWidget {
  const CaroselSliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<CaroselSliderBloc>().add(loadCaroselSliderEvent());
    return BlocBuilder<CaroselSliderBloc, CaroselSliderState>(
        builder: (contex, state) {
      if (state is LoadCaroselSliderState) {
        if (state.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state.error.isNotEmpty) {
          return Center(
            child: Text('Error : ${state.error}'),
          );
        } else {
          return CarouselSlider(
              options: CarouselOptions(
                  height: 180, autoPlay: true, enlargeCenterPage: true),
              items: state.images.map((imageUrl) {
                return Builder(builder: (BuildContext context) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    margin: const EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(color: Colors.grey[300]),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    ),
                  );
                });
              }).toList());
        }
      }
      return const SizedBox();
    });
  }
}
