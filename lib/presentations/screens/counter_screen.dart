import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/counter_cbit/counter_cubit.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterCubit, CounterState>(
  builder: (context, state) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Counter App",style: TextStyle(fontSize: 30),),
          Text(BlocProvider.of<CounterCubit>(context).counter.toString(),style: TextStyle(fontSize: 60),),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(onPressed: (){
                BlocProvider.of<CounterCubit>(context).decrement();
              }, child: Text("-"),color: Colors.red,),
              MaterialButton(onPressed: (){
                BlocProvider.of<CounterCubit>(context).reset();
              }, child: Text("R"),color: Colors.green,),
              MaterialButton(onPressed: (){
                BlocProvider.of<CounterCubit>(context).increment();
              }, child: Text("+"),color: Colors.yellow,),
            ],
          ),
        ],
      );
  },
),
    );
  }
}
