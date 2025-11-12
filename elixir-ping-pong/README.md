# Elixir Ping Pong

This was ported from the blog post that had an example in Erlang.

https://boragonul.com/post/falling-in-love-with-erlang

The mistake in the post that meant it wasn't working correctly for me (i.e., the infinite loop) is using `self()` from the REPL. The process of the REPL isn't necessarily the same as the process that is registered for the `:pong` function.

```iex
Process.registered()
Process.whereis :pong
send {:ping, :ping@pluto}, {:pong, Process.whereis :pong}
```

And that works correctly.

## Start up

Start the `Ping` module in one terminal like so:

```sh
iex --sname ping --cookie secret
```

And start the `Pong` module in another terminal like so:

```sh
iex --sname pong --cookie secret
```

Compile and execute module like so:

```iex
c "ping.ex"
Ping.start()
```
