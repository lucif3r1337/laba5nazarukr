import '../models/product.dart';

const demoProducts = [
  Product(
    id: 'field',
    name: 'Field Pack',
    category: 'Рюкзак',
    price: 2190,
    kind: ProductKind.bag,
  ),
  Product(
    id: 'ridge',
    name: 'Ridge Bottle',
    category: 'Термопляшка',
    price: 790,
    kind: ProductKind.bottle,
  ),
  Product(
    id: 'ember',
    name: 'Ember Light',
    category: 'Ліхтар',
    price: 1290,
    kind: ProductKind.light,
  ),
  Product(
    id: 'trail',
    name: 'Trail Notes',
    category: 'Блокнот',
    price: 390,
    kind: ProductKind.notebook,
  ),
];
