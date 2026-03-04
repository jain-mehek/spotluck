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
  get("/trips",        { controller: "trips", action: "index" })
  get("/trips/new",    { controller: "trips", action: "new" })
  post("/trips",       { controller: "trips", action: "create" })
  get("/trips/:id",    { controller: "trips", action: "show" })

  # Spots
  get("/trips/:trip_id/spots/new", { controller: "spots", action: "new" })
  post("/trips/:trip_id/spots",    { controller: "spots", action: "create" })
end
