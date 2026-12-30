part of 'filter_bloc.dart';

class FilterState {
  String? errorMessage;
  AttributesModel? attributesModel;
  BlocStatus? attributes;

  FilterState({
    this.attributesModel,
    this.attributes,
    this.errorMessage,
  });

  FilterState copyWith({
    String? errorMessage,
    AttributesModel? attributesModel,
    BlocStatus? attributes,
  }) =>
      FilterState(
        errorMessage: errorMessage ?? this.errorMessage,
        attributes: attributes ?? this.attributes,
        attributesModel: attributesModel ?? this.attributesModel,
      );
}
