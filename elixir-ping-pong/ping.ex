defmodule Ping do
  def start do
    Process.register(spawn(fn -> ping(0) end), :ping)
  end

  def ping(count) do
    receive do
      {:pong, pong_pid} ->
        IO.puts "Ping received pong #{count} from #{inspect(pong_pid)}"
        send pong_pid, {:ping, self()}
        ping(count + 1)
      {:test, registered_name, node_name} ->
        IO.puts "Sending with registered name"
        send {registered_name, node_name}, :hello_there
        ping(count - 1)
    end
  end
end
