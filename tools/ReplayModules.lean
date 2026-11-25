import Lean.Replay

open Lean

/-- Two modules can generate congruence theorems with the same name. Check the same signature
as `Lean.Environment.replay` and keep the second body for a separate kernel check. -/
private def overlappingProof (existing incoming : ConstantInfo) : IO TheoremVal := do
  match existing, incoming with
  | .thmInfo a, .thmInfo b =>
    if a.name == b.name && a.type == b.type && a.levelParams == b.levelParams && a.all == b.all then
      return b
  | _, _ => pure ()
  throw (IO.userError s!"incompatible declarations named {incoming.name}")

/-- Replay a group of rebuilt modules through Lean's kernel in a single environment.
The initial environment contains only their unchanged dependencies. -/
unsafe def main (args : List String) : IO Unit := do
  let [listFile] := args | throw (IO.userError "expected a file with one module name per line")
  let lines := (← IO.FS.readFile listFile).splitOn "\n" |>.filter (!·.isEmpty)
  let targets : NameSet := .ofList (lines.map String.toName)
  if targets.isEmpty then throw (IO.userError "empty module list")
  initSearchPath (← findSysroot)
  let mut imports : NameSet := {}
  let mut decls : Std.HashMap Name ConstantInfo := {}
  let mut overlaps : Array TheoremVal := #[]
  let mut entries := 0
  let mut unsafeOrPartial := 0
  for mod in targets do
    let path ← findOLean mod
    let mut paths := #[path]
    let server := OLeanLevel.server.adjustFileName path
    let privatePart := OLeanLevel.private.adjustFileName path
    if ← server.pathExists then
      paths := paths.push server
      if ← privatePart.pathExists then paths := paths.push privatePart
    let parts ← readModuleDataParts paths
    let some (firstPart, _) := parts[0]? | throw (IO.userError s!"empty module data for {mod}")
    for imp in firstPart.imports do
      unless targets.contains imp.module do imports := imports.insert imp.module
    let some (data, _) := parts.back? | throw (IO.userError s!"empty module data for {mod}")
    for n in data.constNames, ci in data.constants do
      entries := entries + 1
      if ci.isUnsafe || ci.isPartial then unsafeOrPartial := unsafeOrPartial + 1
      if let some existing := decls[n]? then
        overlaps := overlaps.push (← overlappingProof existing ci)
      else
        decls := decls.insert n ci
  let base ← importModules (imports.toList.toArray.map fun n => { module := n }) {}
  for mod in base.allImportedModuleNames do
    if targets.contains mod then throw (IO.userError s!"module already in the initial environment: {mod}")
  for (n, ci) in decls do
    if let some existing := base.find? n then
      overlaps := overlaps.push (← overlappingProof existing ci)
  for i in [:overlaps.size] do
    let fresh := Name.num `_proofReplay i
    if (base.find? fresh).isSome || decls.contains fresh then throw (IO.userError s!"name in use: {fresh}")
    let proof := overlaps[i]!
    decls := decls.insert fresh (.thmInfo {proof with name := fresh, all := [fresh]})
  let _ ← base.replay decls
  IO.println s!"Kernel replay passed for {targets.size} modules and {entries - unsafeOrPartial} safe declarations."
  IO.println s!"Overlapping theorem bodies checked under fresh names: {overlaps.size}. Unsafe or partial entries: {unsafeOrPartial}."
