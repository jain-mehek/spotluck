Rails.application.routes.draw do
  # Home
  get("/", { controller: "home", action: "index" })

  # Sign up
  get("/signup",  { controller: "users", action: "new" })
  post("/users",  { controller: "users", action: "create" })

  # Log in / out
  get("/login",   { controller: "sessions", action: "new" })
  post("/login",  { controller: "sessions", action: "create" })
  delete("/logout", { controller: "sessions", action: "destroy" })

  # Trips
end
