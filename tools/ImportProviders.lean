import Lean
import Lean.Util.FoldConsts

open Lean

private def dependencies (info : ConstantInfo) : NameSet := Id.run do
  let mut deps := info.getUsedConstantsAsSet
  match info with
  | .recInfo r =>
    for rule in r.rules do
      deps := deps ++ rule.rhs.getUsedConstantsAsSet
      deps := deps.insert rule.ctor
  | .inductInfo i => for name in i.all do deps := deps.insert name
  | .ctorInfo c => deps := deps.insert c.induct
  | _ => pure ()
  return deps

/-- Print caller and provider modules as tab-separated pairs, including elaborated instances.
Run on the previous compiled checkout before trying to shorten a module's imports. -/
def main (args : List String) : IO Unit := do
  let [root, manifest] := args | throw (IO.userError "expected a root module and a module list")
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := root.toName}] {}
  let targets := (← IO.FS.readFile manifest).splitOn "\n" |>.filter (!·.isEmpty)
  if targets.isEmpty then throw (IO.userError "empty module list")
  let selected := targets.foldl (fun (s : NameSet) n => s.insert n.toName) {}
  let modules := env.allImportedModuleNames
  let selectedFlags := modules.map selected.contains
  let present := modules.foldl (fun (s : NameSet) n => if selected.contains n then s.insert n else s) {}
  for target in selected do
    unless present.contains target do throw (IO.userError s!"{root} does not import {target}")
  let mut providers : Array NameSet := Array.replicate modules.size {}
  for (name, info) in env.constants.toList do
    if let some owner := env.getModuleIdxFor? name then
      if selectedFlags[owner.toNat]! then
        for dep in dependencies info do
          if let some provider := env.getModuleIdxFor? dep then
            if provider != owner then
              providers := providers.modify owner.toNat (·.insert modules[provider.toNat]!)
  let out ← IO.getStdout
  for i in [:modules.size] do
    for provider in providers[i]! do
      out.putStrLn s!"{modules[i]!}\t{provider}"
