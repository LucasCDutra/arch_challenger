import 'package:arc_challenger/domain/entities/post_entity.dart';
import 'package:arc_challenger/domain/respositories/post_repository.dart';
import 'package:arc_challenger/domain/usecases/get_post_usecases.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';


class MockPostsRepository extends Mock implements PostRepository {}


void main() {


  late GetPostUsecases useCases;
  late MockPostsRepository mockPostsRepository;

  setUp((){
    mockPostsRepository = MockPostsRepository();
    useCases = GetPostUsecases(mockPostsRepository);
  });

  group('Testando posts useCases', () {

    test("Deve obeter sucesso ao buscar posts", ()async{

      when(()=> mockPostsRepository.get()).thenAnswer((_) async => Future.value([
        PostEntity(userId: 1, id: 1, title: "Title", body: "Body")
      ]));

      final result = await useCases.call();
      expect(result, isA<List<PostEntity>>());

    });
  });
}