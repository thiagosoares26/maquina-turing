def mt2_codificacao
  q0    = "fa"       
  q1    = "faa"      
  q2    = "faaaa"    
  q3    = "faaaaaa"  
  q4    = "faaaaaaaa" 
  qacc  = "fb"

  sa = "sc"      
  sb = "scc"     
  sx = "sccc"    
  sy = "scccc"  
  bl = "_"       
  d  = "d"
  e  = "e"

  t = ""

  t += q0 + bl   + q1   + bl   + d   

  t += q1 + sa   + q2   + sx   + d    
  t += q1 + sx   + q1   + sx   + d    
  t += q1 + sy   + q4   + sy   + d    
  t += q1 + bl   + q4   + bl   + d    

  t += q2 + sa   + q2   + sa   + d    
  t += q2 + sx   + q2   + sx   + d   
  t += q2 + sy   + q2   + sy   + d   
  t += q2 + sb   + q3   + sy   + e   

  t += q3 + sa   + q3   + sa   + e    
  t += q3 + sb   + q3   + sb   + e    
  t += q3 + sx   + q3   + sx   + e   
  t += q3 + sy   + q3   + sy   + e    
  t += q3 + bl   + q1   + bl   + d    

  t += q4 + sy   + q4   + sy   + d   
  t += q4 + sb   + qacc + sb   + e  
  t = ""

  t += q0 + bl   + q1   + bl   + d    

  t += q1 + sa   + q2   + sx   + d    
  t += q1 + sx   + q1   + sx   + d   
  t += q1 + sy   + q4   + sy   + d    
  t += q1 + bl   + q4   + bl   + d   
  t += q2 + sa   + q2   + sa   + d    
  t += q2 + sx   + q2   + sx   + d    
  t += q2 + sy   + q2   + sy   + d    
  t += q2 + sb   + q3   + sy   + e    

  t += q3 + sa   + q3   + sa   + e    
  t += q3 + sb   + q3   + sb   + e    
  t += q3 + sx   + q3   + sx   + e    
  t += q3 + sy   + q3   + sy   + e   
  t += q3 + bl   + q1   + bl   + d    

  t += q4 + sy   + q4   + sy   + d   
  t += q4 + bl   + qacc + bl   + e    

  t
end

def mt2_cadeia_aceitar
  "_" + "sc" + "sc" + "scc" + "scc"
end

def mt2_cadeia_aceitar_simples
  "_" + "sc" + "scc"
end

def mt2_cadeia_rejeitar
  "_" + "sc" + "sc" + "scc"
end

def mt2_cadeia_rejeitar2
  "_" + "sc" + "scc" + "scc"
end
