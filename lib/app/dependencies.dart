import 'package:qodwaa/features/persons/data/datasources/person_local_datasource.dart';
import 'package:qodwaa/features/persons/data/datasources/person_remote_datasource.dart';
import 'package:qodwaa/features/persons/data/repositories/person_repository_impl.dart';
import 'package:qodwaa/features/persons/domain/repositories/person_repository.dart';
import 'package:qodwaa/features/persons/domain/usecases/get_cached_persons.dart';
import 'package:qodwaa/features/persons/domain/usecases/refresh_persons_by_category.dart';
import 'package:qodwaa/features/persons/presentation/cubit/persons_cubit.dart';
import 'package:qodwaa/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:qodwaa/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:qodwaa/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:qodwaa/features/favorites/domain/usecases/get_favorite_videos.dart';
import 'package:qodwaa/features/favorites/domain/usecases/toggle_favorite_video.dart';
import 'package:qodwaa/features/favorites/presentation/cubit/favorites_cubit.dart';
/// Builds application dependencies once and shares them with feature Cubits.
class AppDependencies {
  AppDependencies({PersonRepository? personRepository})
      : personRepository = personRepository ??
            PersonRepositoryImpl(
              remoteDataSource: PersonRemoteDataSourceImpl(),
              localDataSource: PersonLocalDataSourceImpl(),
            ) {
    getCachedPersons = GetCachedPersons(this.personRepository);
    refreshPersonsByCategory =
        RefreshPersonsByCategory(this.personRepository);
    favoritesRepository = FavoritesRepositoryImpl(
      localDataSource: FavoritesLocalDataSourceImpl(),
    );
    getFavoriteVideos = GetFavoriteVideos(favoritesRepository);
    toggleFavoriteVideo = ToggleFavoriteVideo(favoritesRepository);
  }

  final PersonRepository personRepository;
  late final GetCachedPersons getCachedPersons;
  late final RefreshPersonsByCategory refreshPersonsByCategory;
  late final FavoritesRepository favoritesRepository;
  late final GetFavoriteVideos getFavoriteVideos;
  late final ToggleFavoriteVideo toggleFavoriteVideo;

  FavoritesCubit createFavoritesCubit() => FavoritesCubit(
        getFavoriteVideos: getFavoriteVideos,
        toggleFavoriteVideo: toggleFavoriteVideo,
      );

  Sa7abaCubit createSa7abaCubit() => Sa7abaCubit(
        getCachedPersons: getCachedPersons,
        refreshPersonsByCategory: refreshPersonsByCategory,
      );

  Sa7abiatCubit createSa7abiatCubit() => Sa7abiatCubit(
        getCachedPersons: getCachedPersons,
        refreshPersonsByCategory: refreshPersonsByCategory,
      );

  Tab3eenCubit createTab3eenCubit() => Tab3eenCubit(
        getCachedPersons: getCachedPersons,
        refreshPersonsByCategory: refreshPersonsByCategory,
      );

  Tabe3atCubit createTabe3atCubit() => Tabe3atCubit(
        getCachedPersons: getCachedPersons,
        refreshPersonsByCategory: refreshPersonsByCategory,
      );
}

