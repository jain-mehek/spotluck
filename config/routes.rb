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
  get("/trips/:id/edit", { controller: "trips", action: "edit" })
  patch("/trips/:id",    { controller: "trips", action: "update" })
  delete("/trips/:id",   { controller: "trips", action: "destroy" })

  # Spots
  get("/trips/:trip_id/spots/new", { controller: "spots", action: "new" })
  post("/trips/:trip_id/spots",    { controller: "spots", action: "create" })
  delete("/spots/:id", { controller: "spots", action: "destroy" })
  get("/spots/:id/edit", { controller: "spots", action: "edit" })
  patch("/spots/:id",    { controller: "spots", action: "update" })

  # Likes
  post("/spots/:spot_id/likes",   { controller: "likes", action: "create" })
  delete("/spots/:spot_id/likes", { controller: "likes", action: "destroy" })

  # Comments
  post("/spots/:spot_id/comments", { controller: "spot_comments", action: "create" })
  delete("/spot_comments/:id",     { controller: "spot_comments", action: "destroy" })

  # Itinerary days
  post("/trips/:trip_id/itinerary_days", { controller: "itinerary_days", action: "create" })
  delete("/itinerary_days/:id", { controller: "itinerary_days", action: "destroy" })

  # Itinerary items (assign spot to a day + ordering)
  post("/itinerary_days/:itinerary_day_id/items", { controller: "itinerary_items", action: "create" })
  patch("/itinerary_items/:id", { controller: "itinerary_items", action: "update" })
  delete("/itinerary_items/:id", { controller: "itinerary_items", action: "destroy" })
  patch("/itinerary_items/:id/move", { controller: "itinerary_items", action: "move" })

  # Trip Memberships
  post("/trips/:trip_id/memberships", { controller: "trip_memberships", action: "create" })
  delete("/trip_memberships/:id",     { controller: "trip_memberships", action: "destroy" })
end
