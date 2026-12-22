namespace Calendar;

model User {
  @format("uuid")
  id: string;

  @format("email")
  email: string;

  name: string;
}

model RegisterRequest {
  @format("email")
  email: string;

  @minLength(1)
  @maxLength(100)
  name: string;

  @minLength(8)
  @maxLength(128)
  password: string;
}

model LoginRequest {
  @format("email")
  email: string;

  // Нижней границы нет намеренно: короткий пароль должен давать 401, а не 422,
  // иначе по ответу можно судить о длине пароля.
  password: string;
}
