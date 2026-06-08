require_relative 'mtu'
require_relative 'mt1-regular'
require_relative 'mt2-llc'
require_relative 'mt3-lsc'

def executar_teste(nome, codificacao_mt, cadeia, esperado)
  puts "=" * 60
  puts "TESTE: #{nome}"
  puts "Esperado: #{esperado ? 'ACEITAR' : 'REJEITAR'}"
  puts "=" * 60

  entrada = codificacao_mt + "#" + cadeia
  mtu = MTU.new
  resultado = mtu.processar(entrada)

  puts "\nFita final: #{mtu.fita.inspect}"
  puts "Resultado: #{resultado ? 'ACEITO ✓' : 'REJEITADO ✗'}"
  ok = resultado == esperado
  puts "Correto? #{ok ? '✓ SIM' : '✗ NÃO'}"
  puts ""
  ok
end

resultados = []

puts "\n" + "#" * 60
puts "# MT1 — Linguagem Regular: a*b+"
puts "#" * 60 + "\n\n"

resultados << executar_teste("MT1 | 'aabbb' → ACEITAR", mt1_codificacao, mt1_cadeia_aceitar, true)
resultados << executar_teste("MT1 | 'a' → REJEITAR", mt1_codificacao, mt1_cadeia_rejeitar, false)
resultados << executar_teste("MT1 | '' (branco) → REJEITAR", mt1_codificacao, mt1_cadeia_vazia, false)

puts "\n" + "#" * 60
puts "# MT2 — Linguagem Livre de Contexto: a^n b^n"
puts "#" * 60 + "\n\n"

resultados << executar_teste("MT2 | 'ab' → ACEITAR", mt2_codificacao, mt2_cadeia_aceitar_simples, true)
resultados << executar_teste("MT2 | 'aabb' → ACEITAR", mt2_codificacao, mt2_cadeia_aceitar, true)
resultados << executar_teste("MT2 | 'aab' → REJEITAR", mt2_codificacao, mt2_cadeia_rejeitar, false)
resultados << executar_teste("MT2 | 'abb' → REJEITAR", mt2_codificacao, mt2_cadeia_rejeitar2, false)

puts "\n" + "#" * 60
puts "# MT3 — Linguagem Sensível ao Contexto: a^n b^n c^n"
puts "#" * 60 + "\n\n"

resultados << executar_teste("MT3 | 'abc' → ACEITAR", mt3_codificacao, mt3_cadeia_aceitar_simples, true)
resultados << executar_teste("MT3 | 'aabbcc' → ACEITAR", mt3_codificacao, mt3_cadeia_aceitar, true)
resultados << executar_teste("MT3 | 'aabcc' → REJEITAR", mt3_codificacao, mt3_cadeia_rejeitar, false)
resultados << executar_teste("MT3 | 'aabbc' → REJEITAR", mt3_codificacao, mt3_cadeia_rejeitar2, false)

puts "=" * 60
puts "RESUMO FINAL: #{resultados.count(true)}/#{resultados.size} testes corretos"
puts "=" * 60
