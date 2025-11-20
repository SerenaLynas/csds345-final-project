-- Coin change demo
def shortest? : List (List α) → Option (List α)
  | []    => none
  | a::as => some <| as.foldl (
    fun (a : List α) (b : List α) => if a.length < b.length then a else b
  ) a

abbrev PNat := { n : Nat // n > 0 }

def findChange (coins : List PNat) : Nat -> Option (List PNat)
  | 0 => some []
  | n => shortest? <| coins.filterMap
    fun (c : PNat) =>
      if n >= c then
        if let some change := findChange coins (n - c) then
          some <| c :: change
        else none
      else none

-- Special thanks: Anthony Wang on the Lean Zulip
def findChangeMemo (coins : List PNat) (n : Nat) : Option (List PNat) := Id.run do
  let mut arr := Vector.replicate (n + 1) none
  arr := arr.set 0 <| some []
  for h : i in [1:n + 1] do
    arr := arr.set i <| shortest? <| coins.filterMap
      fun c =>
        if c.val ≤ i then
          have : i < n + 1 := Membership.get_elem_helper h rfl
          arr[i - c.val].map (c :: ·)
        else
          none
  arr[n]

def coins : List PNat := [
  ⟨1, by decide⟩,
  ⟨2, by decide⟩,
  ⟨3, by decide⟩,
  ⟨10, by decide⟩,
  ⟨15, by decide⟩,
]

def change := findChangeMemo coins 100
#eval change

def main : IO Unit := do
  println! findChangeMemo coins 12345
