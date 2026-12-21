import "@typespec/http";
import "@typespec/openapi";
import "@typespec/openapi3";
import "./models/user.tsp";
import "./models/errors.tsp";
import "./routes/auth.tsp";
import "./routes/me.tsp";

using Http;
using TypeSpec.OpenAPI;

@service(#{ title: "Календарь встреч" })
@info(#{ version: "0.1.0" })
@server("/api", "Календарь встреч")
namespace Calendar;

alias SessionCookie = ApiKeyAuth<ApiKeyLocation.cookie, "session">;
