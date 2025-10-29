import 'package:aidex_flutter/presentation/widgets/actionbar.dart';
import 'package:flutter/material.dart';

import '../../../common/entities/food_entities.dart';
import '../../widgets/smart_image.dart';

class FoodRecordPage extends StatefulWidget {
  final IrResultEntity foodEntity;

  const FoodRecordPage({super.key, required this.foodEntity});

  @override
  State<FoodRecordPage> createState() => _FoodRecordPageState();
}

class _FoodRecordPageState extends State<FoodRecordPage> {
  late IrResultEntity irResult;

  @override
  void initState() {
    super.initState();
    irResult = widget.foodEntity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ActionBar(title: '识别结果'),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 顶部：图片 + 热量信息
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SmartImage(
                        path: irResult.imageUrl,
                        width: 90,
                        height: 90,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            irResult.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                '估算总热量',
                                style: TextStyle(color: Colors.grey),
                              ),
                              SizedBox(width: 4),
                              Text(
                                '${irResult.calories.toStringAsFixed(1)} 千卡',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _NutrientDot(
                                color: Colors.red,
                                label: '蛋白质',
                                value: irResult.protein,
                              ),
                              _NutrientDot(
                                color: Colors.orange,
                                label: '脂肪',
                                value: irResult.fat,
                              ),
                              _NutrientDot(
                                color: Colors.blue,
                                label: '碳水',
                                value: irResult.carb,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  // const Padding(
                  //   padding: EdgeInsets.only(top: 10, left: 10),
                  //   child: Row(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         '食物识别',
                  //         style: TextStyle(
                  //           fontSize: 16,
                  //           color: Colors.grey,
                  //           fontWeight: FontWeight.bold,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  SizedBox(height: 5,),
                  Expanded(
                    child: ListView.builder(
                      itemCount: irResult.foodEntities.length,
                      itemBuilder: (context, index) {
                        final record = irResult.foodEntities[index];
                        return Dismissible(
                          key: Key(record.name + index.toString()),
                          background: _buildEditBackground(),
                          secondaryBackground: _buildDeleteBackground(),
                          confirmDismiss: (direction) async {
                            if (direction == DismissDirection.startToEnd) {
                              _editItem(index);
                              return false;
                            } else {
                              _deleteItem(index);
                              return true;
                            }
                          },
                          child: _FoodCard(record: record),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 30,
                right: 30,
              ),
              child: ElevatedButton(
                onPressed: () async {
                  // TODO: 按钮逻辑
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  textStyle: const TextStyle(fontSize: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('记录事件'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _editItem(int index) {
    final item = irResult.foodEntities[index];
    final controller = TextEditingController(text: item.name);

    showDialog(
      context: context,
      builder: (_) =>
          AlertDialog(
            title: const Text('编辑食物名称'),
            content: TextField(
              controller: controller,
              autofocus: true,
              onSubmitted: (value) {
                // setState(() {
                //   irResult.foodEntities[index].name = value;
                // });
                Navigator.pop(context);
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('取消'),
              ),
              TextButton(
                onPressed: () {
                  // setState(() {
                  //   irResult.ingredients[index].name = controller.text;
                  // });
                  Navigator.pop(context);
                },
                child: const Text('确定'),
              ),
            ],
          ),
    );
  }

  void _deleteItem(int index) {
    setState(() {
      irResult.foodEntities.removeAt(index);
    });
  }

  Widget _buildEditBackground() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.blue.shade400,
      child: const Icon(Icons.edit, color: Colors.white, size: 30),
    );
  }

  Widget _buildDeleteBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.red.shade400,
      child: const Icon(Icons.delete, color: Colors.white, size: 30),
    );
  }
}

class _NutrientDot extends StatelessWidget {
  final Color color;
  final String label;
  final double value;

  const _NutrientDot({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Text(
          '$label ${value.toStringAsFixed(1)}',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _FoodCard extends StatelessWidget {
  final FoodEntity record;

  const _FoodCard({required this.record});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5,),
        Card(
          // elevation: 4,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          // margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.only(
                left: 10, right: 10, top: 5, bottom: 5),
            child: Row(
              children: [
                // const SizedBox(width: 5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 5,
                            height: 15,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.rectangle,
                            ),
                          ),
                          Text(
                            record.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '${record.weight.toStringAsFixed(0)}克 ${record
                                .calories.toStringAsFixed(0)}千卡',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: record.ingredients.map((ingredient) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '  ${ingredient.name} ${ingredient
                                    .weight}克 ${ingredient.calories}千卡',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                '  蛋白质 ${ingredient.protein.toStringAsFixed(
                                    1)}克, 碳水 ${ingredient.carb
                                    .toStringAsFixed(1)}克, 脂肪 ${ingredient
                                    .fat.toStringAsFixed(1)}克',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
