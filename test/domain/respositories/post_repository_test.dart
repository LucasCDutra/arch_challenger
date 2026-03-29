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
  });

  group('Deve testar o repositório de posts', () {

    test("Deve buscar corretamente os dados no datasource", (){

      when(()=> mockPostsRepository.get()).thenAnswer((_) async => Future.value([
        PostEntity(userId: 1, id: 1, title: "Title", body: "Body")
      ]));

    });
  });
}