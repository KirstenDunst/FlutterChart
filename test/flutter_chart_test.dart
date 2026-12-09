import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_chart_csx/chart/base/chart_bean.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_bar.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_dimensionality.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_focus.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_line.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_line_common.dart';
import 'package:flutter_chart_csx/chart/bean/chart_bean_pie.dart';
import 'package:flutter_chart_csx/chart/painter/chart_bar_painter.dart';
import 'package:flutter_chart_csx/chart/painter/chart_dimensionality_painter.dart';
import 'package:flutter_chart_csx/chart/painter/chart_line_focus_painter.dart';
import 'package:flutter_chart_csx/chart/painter/chart_line_painter.dart';
import 'package:flutter_chart_csx/chart/painter/chart_pie_painter.dart';
import 'package:flutter_test/flutter_test.dart';

/// 用离屏记录的方式跑一遍 painter，保证 paint 逻辑不抛异常
void _recordPaint(CustomPainter painter, Size size) {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Offset.zero & size);
  painter.paint(canvas, size);
  recorder.endRecording().dispose();
}

void main() {
  group('BaseBean', () {
    test('排序不会修改调用方传入的列表', () {
      final source = [
        DialStyleY(positionRetioy: 0.1, yValue: 0),
        DialStyleY(positionRetioy: 0.9, yValue: 100),
      ];
      final bean = BaseBean(yDialValues: source);
      expect(source.first.positionRetioy, 0.1);
      expect(bean.yDialValues.first.positionRetioy, 0.9);
    });

    test('常量列表可用作 yDialValues，且不会被原地排序', () {
      expect(() => BaseBean(yDialValues: const []), returnsNormally);
    });

    test('yMin == yMax 时 yAdmissSecValue 不为 0', () {
      final bean = BaseBean(yDialValues: const [], yMin: 10, yMax: 10);
      expect(bean.yAdmissSecValue, 1.0);
    });
  });

  group('Painter 健壮性', () {
    const size = Size(300, 200);

    test('饼状图为空数据时不抛异常', () {
      final painter = ChartPiePainter([])
        ..baseBean = BaseBean(yDialValues: const []);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });

    test('饼状图总值为 0 时按空数据处理', () {
      final painter = ChartPiePainter([
        ChartPieBean(value: 0),
        ChartPieBean(value: 0),
      ])
        ..baseBean = BaseBean(yDialValues: const []);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });

    test('维度图数据少于维度定义时按 0 补齐', () {
      final painter = ChartDimensionalityPainter(
        dimensionalityDivisions: List.generate(
            5,
            (index) =>
                ChartBeanDimensionality(tip: [TipModel(title: '$index')])),
        dimensionalityTags: [
          DimensionalityBean(tagContents: [DimensionCellModel(value: 0.5)]),
        ],
      )..baseBean = BaseBean(yDialValues: const []);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });

    test('柱状图 yMin == yMax 时不除零', () {
      final painter = ChartBarPainter([
        ChartBarBeanX(beanXModels: [ChartBarBeanXCell(value: 10)]),
      ], baseLineY: 10)
        ..baseBean = BaseBean(yDialValues: const [], yMin: 10, yMax: 10);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });

    test('折线图 yMin == yMax 时不除零', () {
      final painter = ChartLinePainter([
        ChartBeanSystem(chartBeans: [ChartLineBean(xPositionRetioy: 0, y: 10)])
      ])
        ..baseBean = BaseBean(yDialValues: const [], yMin: 10, yMax: 10);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });

    test('焦点图线宽渐变配置可正常绘制', () {
      final painter = ChartLineFocusPainter([
        FocusChartBeanMain(
          chartBeans: [
            ChartBeanFocus(focus: 10, second: 0),
            ChartBeanFocus(focus: 60, second: 1),
            ChartBeanFocus(focus: 30, second: 2),
          ],
          lineShader: LineShaderSetModel(
            baseLineTopGradient: LinearGradientModel(
                shaderColors: [Colors.blue, Colors.transparent]),
            baseLineBottomGradient: LinearGradientModel(
                shaderColors: [Colors.red, Colors.transparent]),
            baseLineY: 20,
          ),
        ),
      ])
        ..baseBean = BaseBean(yDialValues: const [], yMin: 0, yMax: 100);
      expect(() => _recordPaint(painter, size), returnsNormally);
    });
  });

  group('坐标轴外点击的取消逻辑', () {
    const size = Size(300, 200);
    //绘制区之外的点位
    const outside = Offset(-10, -10);

    test('柱状图 defaultCancelTouchChoose 为 true 时回传 needRefresh 以通知外部取消', () {
      final painter = ChartBarPainter([
        ChartBarBeanX(beanXModels: [ChartBarBeanXCell(value: 10)]),
      ])
        ..baseBean = BaseBean(yDialValues: const [], yMin: 0, yMax: 100);
      _recordPaint(painter, size);

      final cancel = painter.getNearbyPoint(outside);
      expect(cancel.needRefresh, isTrue);
      expect(cancel.startOffset, isNull);

      final keep =
          painter.getNearbyPoint(outside, defaultCancelTouchChoose: false);
      expect(keep.needRefresh, isFalse);
      expect(keep.startOffset, isNull);
    });

    test('折线图 outsidePointClear 为 true 时回传 needRefresh 以通知外部取消', () {
      final painter = ChartLinePainter([
        ChartBeanSystem(chartBeans: [
          ChartLineBean(xPositionRetioy: 0, y: 10),
          ChartLineBean(xPositionRetioy: 1, y: 20),
        ])
      ])
        ..baseBean = BaseBean(yDialValues: const [], yMin: 0, yMax: 100);
      _recordPaint(painter, size);

      final cancel = painter.getNearbyPoint(outside);
      expect(cancel.needRefresh, isTrue);
      expect(cancel.startOffset, isNull);

      final keep = painter.getNearbyPoint(outside, outsidePointClear: false);
      expect(keep.needRefresh, isFalse);
      expect(keep.startOffset, isNull);
    });
  });
}
