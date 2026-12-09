/*
 * @Author: Cao Shixin
 * @Date: 2020-03-29 10:26:09
 * @LastEditors: Cao Shixin
 * @LastEditTime: 2023-03-28 15:12:53
 * @Description:
 * @Email: cao_shixin@yahoo.com
*/
import 'package:example/chart_bar_circle.dart';
import 'package:example/chart_bar_round.dart';
import 'package:example/chart_curve.dart';
import 'package:example/chart_dimensionality_view.dart';
import 'package:example/chart_line.dart';
import 'package:example/chart_line_section_enlarge.dart';
import 'package:example/chart_pie.dart';
import 'package:example/double_chart_line.dart';
import 'package:example/focus_chart_double_line.dart';
import 'package:example/focus_chart_gradient_line.dart';
import 'package:example/focus_chart_line.dart';
import 'package:example/focus_chart_special_point.dart';
import 'package:example/percent_indicator_circle.dart';
import 'package:example/percent_indicator_line.dart';
import 'package:example/step_curve_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'chart_bar_line.dart';
import 'chart_dimensionality_view_1.dart';
import 'chart_dimensionality_view_2.dart';
import 'chart_line_gradiet.dart';
import 'normal_widget.dart';

void main() => runApp(const MyApp());

final Map<String, WidgetBuilder> _routes = {
  //FN专注力样式图
  FocusChartLinePage.routeName: (_) => const FocusChartLinePage(),
  //FN专注力特殊点样式图
  FocusChartSpecialPointPage.routeName: (_) =>
      const FocusChartSpecialPointPage(),
  //FN专注力颜色渐变曲线
  FocusChartGradientLinePage.routeName: (_) =>
      const FocusChartGradientLinePage(),
  //FN大师竞赛双专注力样式图
  FNDoubleLinePage.routeName: (_) => const FNDoubleLinePage(),
  //FN步进曲线，可拖拽
  StepCurveLine.routeName: (_) => const StepCurveLine(),
  //柱状顶部半圆型
  ChartBarCirclePage.routeName: (_) => const ChartBarCirclePage(),
  //柱状图顶部自定义弧角
  ChartBarRoundPage.routeName: (_) => const ChartBarRoundPage(),
  //平滑曲线带填充颜色
  ChartCurvePage.routeName: (_) => const ChartCurvePage(),
  //折线y轴区间放大
  ChartLineSectionEnlarge.routeName: (_) => const ChartLineSectionEnlarge(),
  //折线带填充颜色
  ChartLinePage.routeName: (_) => const ChartLinePage(),
  //折线线条渐变色
  ChartLineGradientPage.routeName: (_) => const ChartLineGradientPage(),
  //双折线
  DoubleChartlinePage.routeName: (_) => const DoubleChartlinePage(),
  //饼状图
  ChartPiePage.routeName: (_) => const ChartPiePage(),
  //维度图
  ChartDimensionalityView.routeName: (_) => const ChartDimensionalityView(),
  //纬度图另一种显示样式
  ChartDimensionaView.routeName: (_) => const ChartDimensionaView(),
  //纬度图第二种显示样式
  ChartDimensionaView2.routeName: (_) => const ChartDimensionaView2(),
  //圆圈进度指示器
  PercentIndicatorCircle.routeName: (_) => const PercentIndicatorCircle(),
  //线条进度指示器
  PercentIndicatorLine.routeName: (_) => const PercentIndicatorLine(),
  //常用小组件展示
  NormalWidget.routeName: (_) => const NormalWidget(),
  //柱状线图
  ChartBarLinePage.routeName: (_) => const ChartBarLinePage(),
};

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF4F46E5),
      brightness: Brightness.light,
    );
    return MaterialApp(
      title: '绘图图表测试',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('zh', 'CN'), Locale('en', 'US')],
      locale: const Locale('zh', 'CN'),
      theme: ThemeData(
        colorScheme: scheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F5F2),
        canvasColor: const Color(0xFFF7F5F2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F5F2),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
        //未指定样式的文字显式继承深色，避免落到亮色主题下的浅色默认值
        textTheme: Typography.blackMountainView.apply(
          bodyColor: const Color(0xFF26262A),
          displayColor: const Color(0xFF1A1A1A),
        ),
      ),
      routes: _routes,
      home: const MyAppPage(),
    );
  }
}

/// 主页：一份扁平示例列表，不分组，简单可爱风
class MyAppPage extends StatelessWidget {
  const MyAppPage({super.key});

  static const List<CellModel> _cells = [
    //FN专注力样式图
    CellModel(
        title: FocusChartLinePage.title,
        accent: Color(0xFF6C8AE4),
        routeName: FocusChartLinePage.routeName),
    //FN专注力特殊点样式图
    CellModel(
        title: FocusChartSpecialPointPage.title,
        accent: Color(0xFF6C8AE4),
        routeName: FocusChartSpecialPointPage.routeName),
    //FN专注力颜色渐变曲线
    CellModel(
        title: FocusChartGradientLinePage.title,
        accent: Color(0xFF6C8AE4),
        routeName: FocusChartGradientLinePage.routeName),
    //FN大师竞赛双专注力样式图
    CellModel(
        title: FNDoubleLinePage.title,
        accent: Color(0xFF6C8AE4),
        routeName: FNDoubleLinePage.routeName),
    //FN可点击拖拽 tip 标签
    CellModel(
        title: StepCurveLine.title,
        accent: Color(0xFF6C8AE4),
        routeName: StepCurveLine.routeName),
    //折线带填充颜色
    CellModel(
        title: ChartLinePage.title,
        accent: Color(0xFF57B8E8),
        routeName: ChartLinePage.routeName),
    //折线线条渐变色
    CellModel(
        title: ChartLineGradientPage.title,
        accent: Color(0xFF57B8E8),
        routeName: ChartLineGradientPage.routeName),
    //折线y轴区间放大
    CellModel(
        title: ChartLineSectionEnlarge.title,
        accent: Color(0xFF57B8E8),
        routeName: ChartLineSectionEnlarge.routeName),
    //平滑曲线带填充颜色
    CellModel(
        title: ChartCurvePage.title,
        accent: Color(0xFF57B8E8),
        routeName: ChartCurvePage.routeName),
    //双折线
    CellModel(
        title: DoubleChartlinePage.title,
        accent: Color(0xFF57B8E8),
        routeName: DoubleChartlinePage.routeName),
    //柱状顶部半圆型
    CellModel(
        title: ChartBarCirclePage.title,
        accent: Color(0xFFFFA85C),
        routeName: ChartBarCirclePage.routeName),
    //柱状图顶部自定义弧角
    CellModel(
        title: ChartBarRoundPage.title,
        accent: Color(0xFFFFA85C),
        routeName: ChartBarRoundPage.routeName),
    //柱状线图
    CellModel(
        title: ChartBarLinePage.title,
        accent: Color(0xFFFFA85C),
        routeName: ChartBarLinePage.routeName),
    //饼状图
    CellModel(
        title: ChartPiePage.title,
        accent: Color(0xFFC084E0),
        routeName: ChartPiePage.routeName),
    //维度图
    CellModel(
        title: ChartDimensionalityView.title,
        accent: Color(0xFFC084E0),
        routeName: ChartDimensionalityView.routeName),
    //纬度图另一种显示样式
    CellModel(
        title: ChartDimensionaView.title,
        accent: Color(0xFFC084E0),
        routeName: ChartDimensionaView.routeName),
    //纬度图第二种显示样式
    CellModel(
        title: ChartDimensionaView2.title,
        accent: Color(0xFFC084E0),
        routeName: ChartDimensionaView2.routeName),
    //圆圈进度指示器
    CellModel(
        title: PercentIndicatorCircle.title,
        accent: Color(0xFF63C99A),
        routeName: PercentIndicatorCircle.routeName),
    //线条进度指示器
    CellModel(
        title: PercentIndicatorLine.title,
        accent: Color(0xFF63C99A),
        routeName: PercentIndicatorLine.routeName),
    //常用小组件展示
    CellModel(
        title: NormalWidget.title,
        accent: Color(0xFF63C99A),
        routeName: NormalWidget.routeName),
  ];

  @override
  Widget build(BuildContext context) {
    //必须包一层 Scaffold，否则滚动视图没有底色，会透出窗口默认黑底
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: _Intro(count: 20)),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              sliver: SliverList.builder(
                itemCount: _cells.length,
                itemBuilder: (BuildContext context, int index) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _DemoTile(cell: _cells[index], index: index),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: _Footer()),
          ],
        ),
      ),
    );
  }
}

/// 页脚
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 14, 20, 32),
      child: Row(
        children: [
          Expanded(child: Divider(color: Color(0xFFEDE7DF), thickness: 1)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '就这些啦 ~',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFFBDB3A8),
              ),
            ),
          ),
          Expanded(child: Divider(color: Color(0xFFEDE7DF), thickness: 1)),
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'flutter_chart',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
              color: Color(0xFFB3A79B),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Expanded(
                child: Text(
                  '图表示例',
                  style: TextStyle(
                    fontSize: 30,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2E2A26),
                    letterSpacing: -1,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7E0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF8C8074),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            '点开任意示例即可查看运行效果',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: Color(0xFFA79C91),
            ),
          ),
        ],
      ),
    );
  }
}

/// 单个示例卡片：左侧浅色圆形序号，中间标题，右侧箭头
class _DemoTile extends StatefulWidget {
  const _DemoTile({required this.cell, required this.index});

  final CellModel cell;
  final int index;

  @override
  State<_DemoTile> createState() => _DemoTileState();
}

class _DemoTileState extends State<_DemoTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final Color accent = widget.cell.accent;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: () => Navigator.of(context).pushNamed(widget.cell.routeName),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: _pressed ? accent.withValues(alpha: 0.08) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _pressed
                ? accent.withValues(alpha: 0.35)
                : const Color(0xFFF0EAE3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Text(
                (widget.index + 1).toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: 12,
                  height: 1,
                  fontWeight: FontWeight.w800,
                  color: accent,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.cell.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  height: 1.35,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF35302C),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.chevron_right_rounded,
                size: 18, color: Color(0xFFC9C0B6)),
          ],
        ),
      ),
    );
  }
}

class CellModel {
  //显示标题
  final String title;
  //路由地址名
  final String routeName;
  //左侧色条颜色
  final Color accent;

  const CellModel({
    required this.title,
    required this.routeName,
    this.accent = const Color(0xFF6C8AE4),
  });
}
