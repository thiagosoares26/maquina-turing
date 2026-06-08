def mt3_codificacao
  q0   = "fa"
  q1   = "faa"
  q2   = "faaaa"
  q3   = "faaaaaa"
  q4   = "faaaaaaaa"
  q5   = "faaaaaaaaaa"
  qacc = "fb"

  sa = "sc"       
  sb = "scc"       
  sc = "sccc"      
  sx = "scccc"     
  sy = "sccccc"    
  sz = "scccccc"  
  bl = "_"
  d  = "d"
  e  = "e"

  t = ""

  t += q0 + bl   + q1   + bl   + d

  t += q1 + sa   + q2   + sx   + d   
  t += q1 + sx   + q1   + sx   + d    
  t += q1 + sy   + q5   + sy   + d   
  t += q1 + bl   + q5   + bl   + d    

  t += q2 + sa   + q2   + sa   + d    
  t += q2 + sx   + q2   + sx   + d    
  t += q2 + sy   + q2   + sy   + d    
  t += q2 + sb   + q3   + sy   + d    

  t += q3 + sb   + q3   + sb   + d    
  t += q3 + sy   + q3   + sy   + d   
  t += q3 + sz   + q3   + sz   + d    
  t += q3 + sc   + q4   + sz   + e    

  t += q4 + sa   + q4   + sa   + e
  t += q4 + sb   + q4   + sb   + e
  t += q4 + sc   + q4   + sc   + e
  t += q4 + sx   + q4   + sx   + e
  t += q4 + sy   + q4   + sy   + e
  t += q4 + sz   + q4   + sz   + e
  t += q4 + bl   + q1   + bl   + d   

  t += q5 + sy   + q5   + sy   + d   
  t += q5 + sz   + q5   + sz   + d    
  t += q5 + bl   + qacc + bl   + e   

  t
end

def mt3_cadeia_aceitar_simples
  "_" + "sc" + "scc" + "sccc"
end

def mt3_cadeia_aceitar
  "_" + "sc" + "sc" + "scc" + "scc" + "sccc" + "sccc"
end

def mt3_cadeia_rejeitar
  "_" + "sc" + "sc" + "scc" + "sccc" + "sccc"
end

def mt3_cadeia_rejeitar2
  "_" + "sc" + "sc" + "scc" + "scc" + "sccc"
end
