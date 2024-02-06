import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/basic_medicine_model.dart';
import 'package:sixam_mart/data/model/response/common_condition_model.dart';
import 'package:sixam_mart/data/model/response/item_model.dart';
import 'package:sixam_mart/features/cart/domain/models/cart_model.dart';
import 'package:sixam_mart/features/item/domain/repositories/item_repository_interface.dart';
import 'package:sixam_mart/features/item/domain/services/item_service_interface.dart';

class ItemService implements ItemServiceInterface {
  final ItemRepositoryInterface itemRepositoryInterface;
  ItemService({required this.itemRepositoryInterface});

  @override
  Future<List<Item>?> getPopularItemList(String type) async {
    return await itemRepositoryInterface.getList(type: type, isPopularItem: true);
  }

  @override
  Future<ItemModel?> getReviewedItemList(String type) async {
    return await itemRepositoryInterface.getList(type: type, isReviewedItem: true);
  }

  @override
  Future<ItemModel?> getFeaturedCategoriesItemList() async {
    return await itemRepositoryInterface.getList(isFeaturedCategoryItems: true);
  }

  @override
  Future<List<Item>?> getRecommendedItemList(String type) async {
    return await itemRepositoryInterface.getList(type: type, isRecommendedItems: true);
  }

  @override
  Future<List<Item>?> getDiscountedItemList() async {
    return await itemRepositoryInterface.getList(isDiscountedItems: true);
  }

  @override
  Future<Item?> getItemDetails(int? itemID) async {
    return await itemRepositoryInterface.get(itemID.toString());
  }

  @override
  Future<BasicMedicineModel?> getBasicMedicine() async {
    return await itemRepositoryInterface.getBasicMedicine();
  }

  @override
  Future<List<CommonConditionModel>?> getCommonConditions() async {
    return await itemRepositoryInterface.getList(isCommonConditions: true);
  }

  @override
  Future<List<Item>?> getConditionsWiseItems(int id) async {
    return await itemRepositoryInterface.get(id.toString(), isConditionWiseItem: true);
  }

  @override
  List<bool> initializeCartAddonActiveList(List<AddOn>? addOnIds, List<AddOns>? addOns) {
    List<int?> addOnIdList = [];
    List<bool> addOnActiveList = [];
    for (var addOnId in addOnIds!) {
      addOnIdList.add(addOnId.id);
    }
    for (var addOn in addOns!) {
      if(addOnIdList.contains(addOn.id)) {
        addOnActiveList.add(true);
      }else {
        addOnActiveList.add(false);
      }
    }
    return addOnActiveList;
  }

  @override
  List<int?> initializeCartAddonsQtyList(List<AddOn>? addOnIds, List<AddOns>? addOns) {
    List<int?> addOnIdList = [];
    List<int?> addOnQtyList = [];
    for (var addOnId in addOnIds!) {
      addOnIdList.add(addOnId.id);
    }
    for (var addOn in addOns!) {
      if(addOnIdList.contains(addOn.id)) {
        addOnQtyList.add(addOnIds[addOnIdList.indexOf(addOn.id)].quantity);
      }else {
        addOnQtyList.add(1);
      }
    }
    return addOnQtyList;
  }

  @override
  List<bool> collapseVariation(List<FoodVariation>? foodVariations) {
    List<bool> collapseVariation = [];
    for(int index=0; index<foodVariations!.length; index++){
      collapseVariation.add(true);
    }
    return collapseVariation;
  }

  @override
  List<int> initializeCartVariationIndexes(List<Variation>? variation, List<ChoiceOptions>? choiceOptions) {
    List<int> variationIndex = [];
    List<String> variationTypes = [];
    if(variation!.isNotEmpty && variation[0].type != null) {
      variationTypes.addAll(variation[0].type!.split('-'));
    }
    int varIndex = 0;
    for (var choiceOption in choiceOptions!) {
      for(int index=0; index<choiceOption.options!.length; index++) {
        if(choiceOption.options![index].trim().replaceAll(' ', '') == variationTypes[varIndex].trim()) {
          variationIndex.add(index);
          break;
        }
      }
      varIndex++;
    }
    return variationIndex;
  }

  @override
  List<List<bool?>> initializeSelectedVariation(List<FoodVariation>? foodVariations) {
    List<List<bool?>> selectedVariations = [];
    for(int index=0; index<foodVariations!.length; index++) {
      selectedVariations.add([]);
      for(int i=0; i < foodVariations[index].variationValues!.length; i++) {
        selectedVariations[index].add(false);
      }
    }
    return selectedVariations;
  }

  @override
  List<bool> initializeCollapseVariation(List<FoodVariation>? foodVariations) {
    List<bool> collapseVariation = [];
    for(int index=0; index<foodVariations!.length; index++) {
      collapseVariation.add(true);
    }
    return collapseVariation;
  }

  @override
  List<int> initializeVariationIndexes(List<ChoiceOptions>? choiceOptions) {
    List<int> variationIndex = [];
    for(var element in choiceOptions!) {
      variationIndex.add(0);
      debugPrint(element as String?);
    }
    return variationIndex;
  }

  @override
  List<bool> initializeAddonActiveList(List<AddOns>? addOns) {
    List<bool> addOnActiveList = [];
    for (var addOn in addOns!) {
      addOnActiveList.add(false);
      if (kDebugMode) {
        print(addOn);
      }
    }
    return addOnActiveList;
  }

  @override
  List<int> initializeAddonQtyList(List<AddOns>? addOns) {
    List<int> addOnQtyList = [];
    for (var addOn in addOns!) {
      addOnQtyList.add(1);
      if (kDebugMode) {
        print(addOn);
      }
    }
    return addOnQtyList;
  }

}