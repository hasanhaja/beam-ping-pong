-module(pong).
-export([start/0, pong/0]).

start() ->
  register(pong, spawn(fun pong/0)).

pong() ->
  receive
    {ping, Ping_PID} ->
      io:format("Pong received ping~n"),
      Ping_PID ! {pong, self()},
      pong()
  end.
