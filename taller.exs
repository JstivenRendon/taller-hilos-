defmodule Concurrencia do
  def main do
    matriz = [
      [60, 22, 41, 5],
      [13, 33, 44, 5],
      [89, 10, 100, 99],
      [5, 101, 6, 34]
    ]

    _pid_t1 = spawn(fn -> t1(self(), matriz) end)
    _pid_t2 = spawn(fn -> t2(self(), matriz) end)

    s1 = recibir_s1()
    s2 = recibir_s2()
    c = s1 * s2

    IO.puts("c = #{c}")
  end

  def t1(pid, m) do
    send(pid, {:s1, s1(m)})
  end

  def t2(pid, m) do
    send(pid, {:s2, s2(m)})
  end

  def s1(m) do
    s1(m, 0)
  end

  defp s1([], _fila) do
    0
  end

  defp s1([fila | resto], fila_num) do
    suma_fila = suma_debajo(fila, fila_num, 0)
    suma_fila + s1(resto, fila_num + 1)
  end

  defp suma_debajo([], _col, _fila) do
    0
  end

  defp suma_debajo([valor | resto], col, fila) do
    if fila > col do
      valor + suma_debajo(resto, col + 1, fila)
    else
      suma_debajo(resto, col + 1, fila)
    end
  end

  def s2(m) do
    {suma, total} = recorrer(m)
    suma / total
  end

  defp recorrer([]) do
    {0, 0}
  end

  defp recorrer([fila | resto]) do
    {suma_fila, cant_fila} = sumar_fila(fila)
    {suma_resto, cant_resto} = recorrer(resto)
    {suma_fila + suma_resto, cant_fila + cant_resto}
  end

  defp sumar_fila([]) do
    {0, 0}
  end

  defp sumar_fila([cabeza | cola]) do
    {suma_resto, cant_resto} = sumar_fila(cola)
    {cabeza + suma_resto, 1 + cant_resto}
  end

  defp recibir_s1 do
    receive do
      {:s1, valor} -> valor
    end
  end

  defp recibir_s2 do
    receive do
      {:s2, valor} -> valor
    end
  end
end

Concurrencia.main()
