using Http;

namespace Calendar;

model Error {
  detail: string;
}

model ValidationErrorItem {
  loc: (string | integer)[];
  msg: string;
  type: string;
}

@doc("Ошибка валидации (формат FastAPI)")
@error
model ValidationError {
  @statusCode _: 422;
  detail: ValidationErrorItem[];
}
