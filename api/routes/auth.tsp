using Http;
using TypeSpec.OpenAPI;

namespace Calendar;

@route("/auth")
interface Auth {
  @route("/register")
  @operationId("register")
  @post
  register(@body body: RegisterRequest): RegisterCreated | EmailTaken | ValidationError;

  @route("/login")
  @operationId("login")
  @post
  login(@body body: LoginRequest): LoginOk | InvalidCredentials | ValidationError;

  @route("/logout")
  @operationId("logout")
  @post
  @useAuth(SessionCookie)
  logout(): LogoutOk;
}

@doc("Пользователь создан, Сессия начата (cookie)")
model RegisterCreated {
  @statusCode _: 201;
  @header("Set-Cookie") setCookie: string;
  @body body: User;
}

@doc("Email занят")
@error
model EmailTaken {
  @statusCode _: 409;
  @body body: Error;
}

@doc("Сессия начата (cookie)")
model LoginOk {
  @statusCode _: 200;
  @header("Set-Cookie") setCookie: string;
  @body body: User;
}

@doc("Неверный email или пароль")
@error
model InvalidCredentials {
  @statusCode _: 401;
  @body body: Error;
}

@doc("Сессия завершена, cookie удалена")
model LogoutOk {
  @statusCode _: 204;
}
