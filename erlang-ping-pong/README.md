# Erlang Ping Pong

This was copied from the blog post.

https://boragonul.com/post/falling-in-love-with-erlang

The mistake in the post that meant it wasn't working correctly for me (i.e., the infinite loop) is using `self()` from the REPL. The process of the REPL isn't necessarily the same as the process that is registered for the `pong` function.

```erl
registered().
whereis(pong).
{ping, ping@pluto} ! {pong, whereis(pong)}.
```

And that works correctly.
