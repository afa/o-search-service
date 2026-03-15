let () =
  Dream.run
  @@ Dream.logger
  @@ Dream.router [
    Dream.get "/" (fun _ -> Dream.html "Good morning, world!");
    Dream.get "/echo/:word" (fun request -> Dream.html (Dream.param request "word"));
  ]

(* роуты
  /document (post create, post update, post remove, get list, get :id show)
  /corpus (post create, post remove, get list, get :id show)
  /search (get :q search (corpus?))
  /like (get :doc-id )

  модели сравнения предопределены, привязываются к корпусу, многие ко многим
*)
