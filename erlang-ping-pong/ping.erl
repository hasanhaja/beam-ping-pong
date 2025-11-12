-module(ping).
-export([start/0, ping/1]).

start() ->
  register(ping, spawn(fun() -> ping(0) end)).

ping(Count) ->
  receive
    {pong, Pong_PID} ->
      io:format("Ping received pong (~p)~n", [Count]),
      Pong_PID ! {ping, self()},
      ping(Count + 1)
  end.
