using Http;
using TypeSpec.OpenAPI;

namespace Calendar;

@route("/me")
interface Me {
  @operationId("getMe")
  @get
  @useAuth(SessionCookie)
  getMe(): MeOk | NoSession;
}

@doc("Текущий Пользователь")
model MeOk {
  @statusCode _: 200;
  @body body: User;
}

@doc("Нет действующей Сессии (Гость)")
@error
model NoSession {
  @statusCode _: 401;
  @body body: Error;
}
