import Lean
open IO

def runParallel : IO Unit := do
  let t1 ← IO.asTask do
    for i in [1:5] do
      IO.sleep 200
      IO.println s!"[Task A] iteration {i}"
  let t2 ← IO.asTask do
    for i in [1:5] do
      IO.sleep 250
      IO.println s!"[Task B] iteration {i}"
  IO.ofExcept (t1.get)
  IO.ofExcept (t2.get)
  IO.println "Both tasks finished!"

def main :=
  runParallel
