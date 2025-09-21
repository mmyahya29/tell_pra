import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tell_pra/dashboardstats_model.dart';
import 'package:tell_pra/providers.dart';
import 'package:tell_pra/reusable/dashboard_widget.dart';

class Home extends ConsumerStatefulWidget {
  const Home(this.p_controller, {super.key});
  final PersistentTabController p_controller;

  @override
  ConsumerState<Home> createState() => _HomeState(p_controller);
}

class _HomeState extends ConsumerState<Home> {
  _HomeState(this.p_controller);
  final PersistentTabController p_controller;

  late List<ChartData> _chartData;
  int a = 0;
  int b = 0;
  int c = 0;
  int d = 0;
  int e = 0;
  int f = 0;

  @override
  Widget build(BuildContext context) {
    // Watch the provider to listen to changes in state (data, loading, error)
    final dashboardStats = ref.watch(dashboardStatsProvider);

    // This will build the chart data based on the latest totals
    _chartData = getChartData();

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(dashboardStatsProvider);  // Invalidate to force refresh
        await ref.refresh(dashboardStatsProvider.future);
      },
      child: dashboardStats.when(
        data: (stats) {
          // Populate totals for chart data
          a = stats.data[0].total;
          b = stats.data[1].total;
          c = stats.data[2].total;
          d = stats.data[3].total;
          e = stats.data[4].total;
          f = stats.data[5].total;

          return Scaffold(
            body: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70.r),
                  topRight: Radius.circular(70.r),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0).r,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      Text(
                        '  Dashboard',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20.sp,
                          color: const Color(0xff000000),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          dashboardwid(
                            0xffEBF8FF,
                            stats.data[0].total,
                            'Pending',
                            Icons.access_time,
                            0xff699BF7,
                          ),
                          const Expanded(child: SizedBox()),
                          dashboardwid(
                            0xfffffad1,
                            stats.data[1].total,
                            'In Progress',
                            Icons.timelapse,
                            0xffF7B569,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          dashboardwid(
                            0xffDFDFDF,
                            stats.data[2].total,
                            'Resolved',
                            Icons.check_circle_outline,
                            0xff4CA125,
                          ),
                          const Expanded(child: SizedBox()),
                          dashboardwid(
                            0xffEFDFFF,
                            stats.data[3].total,
                            'Objections',
                            Icons.warning_amber_rounded,
                            0xffA74FFF,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          dashboardwid(
                            0xffFFEBEB,
                            stats.data[4].total,
                            'Rejected',
                            Icons.cancel_outlined,
                            0xffF76969,
                          ),
                          const Expanded(child: SizedBox()),
                          dashboardwid(
                            0xffFFEBFF,
                            stats.data[5].total,
                            'Not Related',
                            Icons.block_flipped,
                            0xffD465D4,
                          ),
                        ],
                      ),
                      Container(
                        height: 400.h,
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          child: SfCircularChart(
                            legend: Legend(
                              isVisible: true,
                              position: LegendPosition.bottom,
                              overflowMode: LegendItemOverflowMode.wrap,
                            ),
                            series: <CircularSeries>[
                              DoughnutSeries<ChartData, String>(
                                dataSource: _chartData,
                                xValueMapper: (ChartData data, _) =>
                                data.category,
                                yValueMapper: (ChartData data, _) =>
                                data.value,
                                pointColorMapper: (ChartData data, _) =>
                                data.color,
                                dataLabelSettings:
                                const DataLabelSettings(isVisible: true),
                                innerRadius: '30%',
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        height: 60.h,
                        width: MediaQuery.of(context).size.width - 40.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            p_controller.index = 2;
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff22409A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'LAUNCH COMPLAINT',
                                style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        loading: () => Container(
          height: MediaQuery.of(context).size.height,
          color: Color(0x5E000000),
          child: Center(
            child: Container(
                height: 200.h,
                width: 200.w,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: Colors.grey, width: 1.w)),
                child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [CircularProgressIndicator(), Text('Loading...')],
                    ))),
          ),
        ),
        error: (e, stack) => Scaffold(
          body: Center(
            child: Text('Error: $e'),
          ),
        ),
      ),
    );
  }

  List<ChartData> getChartData() {
    return <ChartData>[
      ChartData('Pending', a, Colors.blue),
      ChartData('In Progress', b, Colors.orange),
      ChartData('Resolved', c, Colors.green),
      ChartData('Objection', d, Colors.purple),
      ChartData('Rejected', e, Colors.red),
      ChartData('Not Related', f, Colors.pink),
    ];
  }
}

class ChartData {
  ChartData(this.category, this.value, this.color);

  final String category;
  final int value;
  final Color color;
}
