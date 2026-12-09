/*
 * @Author: Cao Shixin
 * @Date: 2020-06-30 10:35:46
 * @LastEditors: Cao Shixin
 * @LastEditTime: 2021-09-18 17:39:39
 * @Description: 
 * @Email: cao_shixin@yahoo.com
 */

//辅助性文案的显示类型
enum AssistTextShowType {
  //不显示辅助型文案
  none,
  //只显示名称在图表中心
  onlyName,
  //只显示占比并显示在图标中心
  onlyPercentage,
  //显示占比+名称并显示在图标中心
  namePercentage,
}

//画圆开始的位置（均为顺时针方向画圆）
enum ArrowBegainLocation {
  //顶端，y轴正方向开始
  top,
  //x轴正方向开始
  right,
  //y轴负方向开始
  bottom,
  //x轴负方向开始
  left,
}

//点的类型
enum PointType {
  //矩形
  rectangle,
  //占位图
  placeholderImage
}
