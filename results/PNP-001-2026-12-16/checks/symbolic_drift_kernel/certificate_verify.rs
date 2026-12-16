use serde_json::Value;

pub fn verify(cs: &[[usize;3]], n: usize, cert: &Value) -> Result<(), String> {
 let fail=|| "invalid certificate".to_string();
 if cert["version"].as_u64()!=Some(1) || cert["variables"].as_u64()!=Some(n as u64) || cs.iter().flatten().any(|&i|i>=n) {return Err(fail())}
 let inputs=cert["inputs"].as_array().ok_or_else(fail)?.iter().map(|x|x.as_u64().and_then(|v|usize::try_from(v).ok()).ok_or_else(fail)).collect::<Result<Vec<_>,_>>()?;
 let mut is_input=vec![false;n];for &i in &inputs {if i>=n||is_input[i]{return Err(fail())}is_input[i]=true;}
 let witnesses=cert["witnesses"].as_array().ok_or_else(fail)?.iter().map(|w|w.as_array().ok_or_else(fail)?.iter().map(|b| match b.as_i64(){Some(0)=>Ok(0u8),Some(1)=>Ok(1),_=>Err(fail())}).collect::<Result<Vec<_>,_>>()).collect::<Result<Vec<_>,_>>()?;
 if witnesses.len()<2 || witnesses.iter().any(|w|w.len()!=n || cs.iter().any(|c|c.iter().map(|&i|w[i] as usize).sum::<usize>()!=1)) {return Err(fail())}
 let mut total=vec![0u8;n+1];let terms=cert["terms"].as_array().ok_or_else(fail)?; if terms.is_empty(){return Err(fail())}
 for term in terms {let t=term.as_array().ok_or_else(fail)?;if t.len()!=3{return Err(fail())}let get=|i:usize|t[i].as_u64().and_then(|v|usize::try_from(v).ok()).ok_or_else(fail);let fi=get(0)?;let ci=get(1)?;let j=get(2)?;if fi==0||fi>=witnesses.len()||ci>=cs.len()||j>=4{return Err(fail())}
  let c=cs[ci]; let value=|w:&Vec<u8>, variable:Option<usize>| {let v=c.map(|i|if is_input[i]{w[i]}else{u8::from(variable==Some(i))});match j{0=>1^v[0]^v[1]^v[2],1=>v[0]&v[1],2=>v[0]&v[2],_=>v[1]&v[2]}};
  let constant=value(&witnesses[0],None)^value(&witnesses[fi],None);total[n]^=constant;
  for &i in &c {if !is_input[i]{total[i]^=value(&witnesses[0],Some(i))^value(&witnesses[fi],Some(i))^constant;}}
 }
 if total[n]!=1 || total[..n].iter().any(|&b|b!=0) {return Err("transition sum is not the constant one".into())}Ok(())
}
