import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.controller.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve_widgets/reserve_dash.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve_widgets/reserve_first_step.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve_widgets/reserve_list.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve_widgets/reserve_second_step.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve_widgets/reserve_third_step.dart';
import 'package:mi_pichanga/app/utils/colors.dart';

class ReservePartial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
        init: ReserveController(context: context),
        builder: (_) => Scaffold(
              backgroundColor: ColorsApp.ultraLightPurple,
              body: SafeArea(
                child: Column(
                  children: [
                    ReserveDash(),
                    ReserveFirstStep(),
                    ReserveSecondStep(),
                    ReserveThirdStep(),
                    ReserveList()
                  ],
                ),
              ),
            )
    );
  }
}
