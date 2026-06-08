class MTU
  attr_accessor :fita_cadeia, :cursor_principal

  def initialize
    @fita = []
    @estado = nil
    @cursor = 0
  end

  def processar(entrada)
    partes = entrada.split("#")
    if partes.size < 2
      puts "ERRO: Entrada inválida. Esperado formato: <codificação_MT>#<cadeia>"
      return false
    end

    codificacao_mt = partes[0]
    codificacao_cadeia = partes[1]

    puts "=== Codificação da MT: ==="
    puts codificacao_mt
    puts ""
    puts "=== Cadeia de entrada: ==="
    puts codificacao_cadeia
    puts ""

    transicoes = parsear_transicoes(codificacao_mt)
    puts "=== Transições lidas: ==="
    transicoes.each do |leitura, escrita|
      estado_l, simbolo_l = leitura
      estado_d, simbolo_e, mov = escrita
      puts "  (#{estado_l}, #{simbolo_l}) -> (#{estado_d}, #{simbolo_e}, #{mov})"
    end
    puts ""

    @fita_cadeia = parsear_fita(codificacao_cadeia)
    puts "=== Fita de entrada parseada: ==="
    puts @fita_cadeia.inspect
    puts ""

    simular(transicoes)
  end

  def parsear_transicoes(cod)
    tokens = tokenizar(cod)
    transicoes = {}
    i = 0

    while i + 4 < tokens.size
      estado_leitura = tokens[i]
      simbolo_leitura = tokens[i + 1]
      estado_destino  = tokens[i + 2]
      simbolo_escrita = tokens[i + 3]
      movimento       = tokens[i + 4]

      unless eh_estado?(estado_leitura) && eh_simbolo_ou_branco?(simbolo_leitura) &&
             eh_estado?(estado_destino)  && eh_simbolo_ou_branco?(simbolo_escrita) &&
             eh_movimento?(movimento)
        puts "AVISO: Token inesperado na posição #{i}: #{tokens[i..i+4].inspect}"
        i += 1
        next
      end

      leitura = [estado_leitura, simbolo_leitura]
      transicoes[leitura] = [estado_destino, simbolo_escrita, movimento]
      i += 5
    end

    transicoes
  end

  def parsear_fita(cod)
    tokens = tokenizar(cod)
    tokens.select { |t| eh_simbolo_ou_branco?(t) }
  end

  def tokenizar(str)
    tokens = []
    i = 0
    while i < str.length
      ch = str[i]
      if ch == 'f'
        j = i + 1
        if j < str.length && (str[j] == 'a' || str[j] == 'b')
          tipo = str[j]
          while j < str.length && str[j] == tipo
            j += 1
          end
          tokens << str[i...j]
          i = j
        else
          i += 1 
        end
      elsif ch == 's'
        j = i + 1
        while j < str.length && str[j] == 'c'
          j += 1
        end
        tokens << str[i...j]
        i = j
      elsif ch == '_'
        tokens << '_'
        i += 1
      elsif ch == 'd' || ch == 'e'
        tokens << ch
        i += 1
      else
        i += 1 
      end
    end
    tokens
  end

  def eh_estado?(t)
    t.match?(/\Af(a+|b+)\z/)
  end

  def eh_simbolo_ou_branco?(t)
    t.match?(/\Asc+\z/) || t == '_'
  end

  def eh_movimento?(t)
    t == 'd' || t == 'e'
  end

  def eh_estado_aceitacao?(t)
    t.match?(/\Afb+\z/)
  end

  def simular(transicoes)
    estado = "fa"
    cursor = 0
    passos = 0
    max_passos = 100_000

    puts "=== Simulação: ==="

    while passos < max_passos
      simbolo = @fita_cadeia[cursor] || '_'

      puts "  Passo #{passos}: estado=#{estado}, cursor=#{cursor}, símbolo=#{simbolo}"

      if eh_estado_aceitacao?(estado)
        puts "\n>>> ACEITO (estado de aceitação: #{estado}) <<<"
        @cursor_principal = cursor
        return true
      end

      leitura = [estado, simbolo]
      resultado = transicoes[leitura]

      if resultado.nil?
        puts "\n>>> REJEITADO (sem transição para (#{estado}, #{simbolo})) <<<"
        @cursor_principal = cursor
        return false
      end

      estado_destino, simbolo_escrita, movimento = resultado

      while @fita_cadeia.size <= cursor
        @fita_cadeia << '_'
      end
      @fita_cadeia[cursor] = simbolo_escrita

      if movimento == 'd'
        cursor += 1
      else
        cursor -= 1
        cursor = 0 if cursor < 0
      end

      estado = estado_destino
      passos += 1
    end

    puts "\n>>> LOOP (excedeu #{max_passos} passos) <<<"
    false
  end

  def fita
    @fita_cadeia
  end

  def cursor
    @cursor_principal
  end
end
