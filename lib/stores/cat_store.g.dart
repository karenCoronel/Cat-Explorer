// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cat_store.dart';

mixin _$CatStore on _CatStore, Store {
  final _$catsAtom = Atom(name: '_CatStore.cats');

  @override
  List<Cat> get cats {
    _$catsAtom.reportRead();
    return super.cats;
  }

  @override
  set cats(List<Cat> value) {
    _$catsAtom.reportWrite(value, super.cats, () {
      super.cats = value;
    });
  }

  final _$isLoadingAtom = Atom(name: '_CatStore.isLoading');

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  final _$fetchCatsAsyncAction = AsyncAction('_CatStore.fetchCats');

  @override
  Future<void> fetchCats() {
    return _$fetchCatsAsyncAction.run(() => super.fetchCats());
  }

  @override
  String toString() {
    return '''
cats: $cats,
isLoading: $isLoading
    ''';
  }
}
