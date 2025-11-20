-- List example
def getFromList (list : List Nat) (n : { n : Nat // n < list.length }) : Nat :=
  list[n.val]

def list := [0, 1, 2]
#eval getFromList list ⟨2, by decide⟩

-- Imperative example
def sum (list: List Nat) : Nat := Id.run do
  let mut acc := 0
  for n in list do
    acc := acc + n
  acc

#eval sum [1, 2, 3]  -- 6

-- Structures
inductive LinkedList (α : Type u) : Type u where
  | nil : LinkedList α
  | cons : α -> LinkedList α -> LinkedList α

def myList : LinkedList Nat := .cons 1 <| .cons 2 <| .cons 3 .nil
#eval myList

structure Student where
  name : String
  courses : List String

def jerry : Student := { name := "Jerry", courses := ["CSDS 345", "CSDS 337"] }
def jane := { jerry with name := "Jane" }
#eval jane
