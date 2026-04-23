import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.ProbabilityMassFunction.Constructions
import Mathlib.Probability.Distributions.Uniform

-- We need two define two predicates.
-- + A predicate that qualifies what it means for a hash function to be uniform.
-- + A predicate that qualifies what it means for a hash function

-- A hash function is uniform if uniformly picking a random variable form α, 
-- and applying the function, is the same as uniformly picking a random variable of β.
def Uniform {α β} [Fintype α] [Fintype β] [Nonempty α] [Nonempty β] (hash: α → β) 
  := (PMF.map hash (PMF.uniformOfFintype α)) = (PMF.uniformOfFintype β)

-- A set of hash functions is independent if all subsets of hash functions are "unrelated".
-- ie. Let us take the subset {h₁, h₂, h₃}. Then, picking a random x, and return h₁ x, h₂ x, h x
-- should be indistinguishable from picking 3 random {x₁. x₂, x₃} and returning h₁ x₁, h₂ h₂ x₂, h₃ x₃.
noncomputable def singleSample {α β} [Fintype α] [Fintype β] [Nonempty α] [Nonempty β] (hashSet: Finset (α → β)) : PMF (List β) :=
  do
    let x ← PMF.uniformOfFintype α 
    return List.map (fun h => h x) hashSet.toList

noncomputable def multipleSamples {α β} [Fintype α] [Fintype β] [Nonempty α] [Nonempty β] (hashSet: Finset (α → β)) : PMF (List β) :=
  do 
    let mut xs := []
    let hs := hashSet.toList
    for h in hs
      do
        let x ← PMF.uniformOfFintype α 
        xs := (h x)::xs
    return xs

def IndependentHashSet {α β γ} [Fintype α] [Fintype β] [Fintype γ] [Nonempty α] [Nonempty β] [DecidableEq β] [Nonempty γ] (hash_family: γ → α → β) : Prop
  := ∀ s ∈ ((@Finset.univ γ).powerset), let hs := (List.map (fun q => hash_family q) (s.toList)).toFinset ; singleSample hs = multipleSamples hs
