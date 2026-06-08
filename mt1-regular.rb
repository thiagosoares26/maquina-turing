def mt1_codificacao
  t1 = "fa"  + "sc"  + "fa"  + "sc"  + "d"  # (q0,a)→(q0,a,d)
  t2 = "fa"  + "scc" + "faa" + "scc" + "d"  # (q0,b)→(q1,b,d)
  t3 = "faa" + "scc" + "faa" + "scc" + "d"  # (q1,b)→(q1,b,d)
  t4 = "faa" + "_"   + "fb"  + "_"   + "e"  # (q1,_)→(q2,_,e)
  t1 + t2 + t3 + t4
end

def mt1_cadeia_aceitar
  "sc" + "sc" + "scc" + "scc" + "scc"
end

def mt1_cadeia_rejeitar
  "sc"
end

def mt1_cadeia_vazia
  "_"
end
