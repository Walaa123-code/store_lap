import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/lab_cubit.dart';
import '../../cubit/lab_state.dart';
import '../widget/loading_widget.dart';
import '../widget/success_widget.dart';

class HomeLab extends StatefulWidget {
  static const String routeName = "home_screen";
  const HomeLab({super.key});
  @override
  State<HomeLab> createState() => _HomeLabState();
}

class _HomeLabState extends State<HomeLab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        toolbarHeight: 80,
        title: Text(
          "Lap Store",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<LapCubit, LapState>(
          builder: (BuildContext context, LapState state) {
        if (state is HomeSuccessState) {
          // return GridView.builder(
          //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          //     itemBuilder: (context, index) =>
          //           SuccessWidget(lapModel: state.lap[index]),
          //     );
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  style: TextStyle(color: Colors.grey),
                  cursorColor: Colors.teal,
                  decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Colors.grey,
                            width: 1,
                          )),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: 1,
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey,
                        size: 30,
                      ),
                      suffixIcon: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.clear,
                            color: Colors.grey,
                            size: 25,
                          )),
                      hintText: 'Search Product',
                      hintStyle: const TextStyle(color: Colors.black87)),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.lap.length,
                  itemBuilder: (context, index) =>
                          SuccessWidget(product: state.lap![index].product![index])                  ),
              ),
            ],
          );
        }
        return LoadingWidget();
      }),
    );
  }
}
