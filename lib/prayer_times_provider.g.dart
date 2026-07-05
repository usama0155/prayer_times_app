// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_times_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrayerTime)
final prayerTimeProvider = PrayerTimeProvider._();

final class PrayerTimeProvider
    extends $AsyncNotifierProvider<PrayerTime, Map<String, dynamic>> {
  PrayerTimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prayerTimeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prayerTimeHash();

  @$internal
  @override
  PrayerTime create() => PrayerTime();
}

String _$prayerTimeHash() => r'8d300db271a3a9c32a2b499a40a67855668787bc';

abstract class _$PrayerTime extends $AsyncNotifier<Map<String, dynamic>> {
  FutureOr<Map<String, dynamic>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<Map<String, dynamic>>, Map<String, dynamic>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, dynamic>>,
                Map<String, dynamic>
              >,
              AsyncValue<Map<String, dynamic>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
