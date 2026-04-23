-- Imports related to probability needed to be moved to different file
-- because of conflicts between  Loom and the Probability library involving monads.
import BloomFiltersLean.Probability
import Velvet.Std


set_option loom.semantics.termination "partial"
set_option loom.semantics.choice "demonic"

structure FixedArray α n where
  array: Array α
  proof: array.size = n

abbrev BitVector n := FixedArray Bool n

-- Choosing to use custom defined BitVector instead of in-built BitVec
-- because of what the documentation said about supported data types.
-- Hopefully Fin isn't an issue but that can be fixed later on.
structure BloomFilter m n k where
  bitvec: BitVector n
  hash_array: Fin k → Fin m → Fin n





-- -- It does not seem like implicit parameters are supported. Even though dependent types are?
-- -- Unless dependent types are not supported but, the syntax still allows them.
-- -- Type inference also does not seem to be supported.
-- method BFQuery (m: ℕ) (n: ℕ) (k: ℕ) (b: BloomFilter m n) return (result: Bool)
--   do
--     let mut i := 0
--     let mut flag := Bool.true
--     -- No returning in while loops.
--     while i < n do
--       if b.bitvec[i]! = Bool.false then
--         flag := Bool.false
--         break
--       else
--         i := i + 1
--     return flag

-- -- How to mutate the field of a structure?
-- method BFInsert (m: ℕ) (n: ℕ) (k: ℕ) (elem: ℕ) (mut b: BloomFilter m n) return (u: Unit)
--   require (m > 0)
--   require (n > 0)
--   require (Inhabited (Fin m → Fin n))
-- -- Cannot use instance in requires to solve weird cases like this.
--   do
--     let mut i := 0
--     while i < k do
--       b := {bitvec := b.bitvec.set! (b.hash_array[i]! elem) Bool.true , hash_array := b.hash_array}
--     return
