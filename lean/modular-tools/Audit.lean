open Lean

private def lemmaLibCanonicalName (name : Name) : Name :=
  let base := privateToUserName name
  let text := base.toString
  if text == "Fractal59.Rule.literal" then
    `Fractal59.literal
  else if text.startsWith "Collatz" || text.startsWith "Fractal59." ||
      text.startsWith "Papers.manoharan_" then
    (String.intercalate "." ((text.splitOn ".").filter (· != "Internal"))).toName
  else base

private partial def lemmaLibCanonicalExpr (expr : Expr) : Expr :=
  match expr with
  | .const name levels => .const (lemmaLibCanonicalName name) levels
  | .app fn arg => .app (lemmaLibCanonicalExpr fn) (lemmaLibCanonicalExpr arg)
  | .lam _ type body binder => .lam .anonymous (lemmaLibCanonicalExpr type) (lemmaLibCanonicalExpr body) binder
  | .forallE _ type body binder => .forallE .anonymous (lemmaLibCanonicalExpr type) (lemmaLibCanonicalExpr body) binder
  | .letE _ type val body nondep =>
      .letE .anonymous (lemmaLibCanonicalExpr type) (lemmaLibCanonicalExpr val) (lemmaLibCanonicalExpr body) nondep
  | .mdata _ inner => lemmaLibCanonicalExpr inner
  | .proj type index val => .proj (lemmaLibCanonicalName type) index (lemmaLibCanonicalExpr val)
  | other => other

set_option maxHeartbeats 0 in
#eval show CoreM Unit from do
  let env ← getEnv
  let some nameFile ← IO.getEnv "LEMMALIB_AUDIT_NAMES"
    | throwError "Set LEMMALIB_AUDIT_NAMES to the list of declarations."
  let requested := (← IO.FS.lines nameFile).filter (!·.isEmpty)
  let wanted := requested.foldl (fun (names : NameSet) name => names.insert name.toName) {}
  let mut hidden : NameMap Name := {}
  for (name, _) in env.constants.toList do
    let base := privateToUserName name
    if base != name && wanted.contains base then
      hidden := hidden.insert base name
  for text in requested do
    let base := text.toName
    let name := if env.contains base then base else (hidden.get? base).getD base
    let some info := env.find? name
      | throwError "Missing LemmaLib declaration {base}"
    let axs ← collectAxioms name
    let typeConsts := info.type.getUsedConstants.toList
    let valueConsts := (info.value? (allowOpaque := true)).toList.flatMap
      (fun value => value.getUsedConstants.toList)
    let dependencies := (typeConsts ++ valueConsts).map (Name.toString ∘ lemmaLibCanonicalName)
    let body := match info with
      | .defnInfo defn => toJson (reprStr (lemmaLibCanonicalExpr defn.value))
      | _ => Json.null
    let record := Json.mkObj [
      ("name", toJson base.toString),
      ("type", toJson (reprStr (lemmaLibCanonicalExpr info.type))),
      ("value", body),
      ("axioms", toJson (axs.toList.map Name.toString)),
      ("constants", toJson dependencies)]
    IO.println ("LEAN_AUDIT\t" ++ record.compress)
