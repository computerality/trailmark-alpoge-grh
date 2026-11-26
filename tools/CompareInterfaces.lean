import Lean

open Lean Meta

/-- Compare the types of the previous public declarations of changed, retained modules
with the new environment. Include definitions, theorems, constructors and instances. -/
unsafe def main (args : List String) : IO Unit := do
  let [oldRoot, manifest] := args | throw (IO.userError "expected old olean root and module list")
  initSearchPath (← findSysroot)
  let mods := (← IO.FS.readFile manifest).splitOn "\n" |>.filter (!·.isEmpty)
  if mods.isEmpty then throw (IO.userError "expected at least one module to compare")
  let env ← importModules (mods.toArray.map fun s => {module := s.toName}) {}
  let ctx : Core.Context := {fileName := manifest, fileMap := default, maxRecDepth := 100000}
  let mut structural := 0
  let mut converted := 0
  for mod in mods do
    let path := (oldRoot : System.FilePath) / (mod.replace "." "/" ++ ".olean")
    let parts ← readModuleDataParts #[path]
    let some (data, _) := parts.back? | throw (IO.userError s!"empty module {mod}")
    for old in data.constants do
      if old.name.isInternal || isPrivateName old.name then continue
      let some new := env.find? old.name | throw (IO.userError s!"missing public declaration {old.name}")
      unless old.levelParams.length == new.levelParams.length do
        throw (IO.userError s!"universe arity mismatch for {old.name}")
      let orig := old.type.instantiateLevelParams old.levelParams (new.levelParams.map Level.param)
      if orig == new.type then
        structural := structural + 1
      else
        let (ok, _, _) ← (withTransparency .all (isDefEq orig new.type)).toIO ctx {env}
        unless ok do throw (IO.userError s!"changed type for {old.name}")
        converted := converted + 1
        IO.println s!"Definitional equality: {old.name}"
  IO.println s!"Matched {structural + converted} previous named public declarations in {mods.length} retained, edited modules ({structural} structurally equal, {converted} by conversion)."
