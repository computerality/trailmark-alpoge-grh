import Lean

open Lean

/-- List named project theorems by a hash of their elaborated type. Matching hashes identify
candidates for sharing. The caller still has to typecheck with the proposed replacement. -/
def main (args : List String) : IO Unit := do
  let [root] := args | throw (IO.userError "expected a root module, for example Main")
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := root.toName}] {}
  let modules := env.allImportedModuleNames
  let mut localModules := #[]
  for mod in modules do
    let source := ("src" : System.FilePath) / (mod.toString.replace "." "/" ++ ".lean")
    localModules := localModules.push (← source.pathExists)
  let out ← IO.getStdout
  for (name, info) in env.constants.toList do
    if info.isTheorem && !name.isInternal then
      if let some i := env.getModuleIdxFor? name then
        if localModules[i.toNat]! then
          out.putStrLn s!"{hash info.type}\t{modules[i.toNat]!}\t{name}"
