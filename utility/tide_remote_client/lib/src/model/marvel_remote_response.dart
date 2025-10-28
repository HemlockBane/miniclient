import 'package:json_annotation/json_annotation.dart';

part 'marvel_remote_response.g.dart';



@JsonSerializable(genericArgumentFactories: true, constructor: '_')
class MarvelRemoteResponse<T> {
  const MarvelRemoteResponse._({required this.data});

  factory MarvelRemoteResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$MarvelRemoteResponseFromJson(json, fromJsonT);

  @JsonKey(name: 'data')
  final T data;
}
