---
name: kwonsee-mvc
description: 기능 이름을 받아 Flutter MVC 파일(model, service, controller, page)을 템플릿으로 생성한다.
argument-hint: "<기능 이름, 예: home>"
---

# kwonsee-mvc

요청에서 기능 이름을 찾아 `lib/{{snake_name}}/` 폴더 안에 `models`, `services`, `controllers`, `views` 폴더를 두고 아래 파일 4개를 만든다. 이름이 없으면 먼저 물어본다.

| 템플릿 | 생성 파일 |
| --- | --- |
| `templates/model.dart.tmpl` | `lib/{{snake_name}}/models/{{snake_name}}_model.dart` |
| `templates/service.dart.tmpl` | `lib/{{snake_name}}/services/{{snake_name}}_service.dart` |
| `templates/controller.dart.tmpl` | `lib/{{snake_name}}/controllers/{{snake_name}}_controller.dart` |
| `templates/page.dart.tmpl` | `lib/{{snake_name}}/views/{{snake_name}}_page.dart` |

## 규칙

1. `{{snake_name}}`은 snake_case, `{{PascalName}}`은 PascalCase로 바꾼다. 예: `user_profile`, `UserProfile`.
   파일 이름과 클래스 이름 앞에 모두 기능 이름을 붙인다. 예: `lib/home/models/home_model.dart`의 `HomeModel`.
2. 같은 파일이 이미 있으면 덮어쓰기 전에 확인한다.
3. Material 위젯은 `package:material_ui/material_ui.dart`에서 가져온다. `package:flutter/material.dart`와 섞지 않는다.
4. `lib/main.dart`는 첫 화면으로 연결해 달라는 요청이 있거나 기능이 `home`일 때만 바꾼다.
5. 끝나면 `flutter analyze`와 `flutter test`를 실행하고 결과를 알린다.
