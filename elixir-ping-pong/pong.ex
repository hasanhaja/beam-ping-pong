defmodule Pong do
  def start do
    Process.register(spawn(Pong, :pong, []), :pong)
  end

  def pong do
    receive do
      {:ping, ping_pid} ->
        IO.puts "Pong received ping from #{inspect(ping_pid)}"
        send ping_pid, {:pong, self()}
        pong()
      _ ->
        IO.puts("Not sure what to do with this")
        pong()
    end
  end
end
