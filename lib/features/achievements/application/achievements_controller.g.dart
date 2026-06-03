// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievements_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$achievementsHash() => r'bf494b040516a77bfa430763791940315233c447';

/// Объединённый список достижений с флагом получения.
/// Возвращает пустой список, пока юзер не авторизован (gate по accessToken).
///
/// Copied from [achievements].
@ProviderFor(achievements)
final achievementsProvider =
    AutoDisposeFutureProvider<List<AchievementWithStatus>>.internal(
      achievements,
      name: r'achievementsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$achievementsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AchievementsRef =
    AutoDisposeFutureProviderRef<List<AchievementWithStatus>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
