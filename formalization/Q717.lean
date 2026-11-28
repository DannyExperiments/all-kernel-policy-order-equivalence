import Std

namespace DeterministicKernelTest
/-- For a two-successor kernel p=n/d, these are the signed advantage
numerators of rewards (1,-1) and (2,-1), after clearing positive d. -/
def first (n d : Int) := 2*n-d
def second (n d : Int) := 3*n-d

theorem reversal_region (n d : Int) :
    first n d < 0 ∧ 0 < second n d ↔ 2*n < d ∧ d < 3*n := by
  unfold first second
  omega

theorem endpoints_agree (d : Int) (hd : 0 < d) :
    first 0 d < 0 ∧ second 0 d < 0 ∧ 0 < first d d ∧ 0 < second d d := by
  simp only [first, second]
  omega

theorem interior_reversal (m : Int) (hm : 0 < m) :
    first (2*m) (5*m) < 0 ∧ 0 < second (2*m) (5*m) := by
  apply (reversal_region _ _).mpr
  omega
#print axioms reversal_region
#print axioms endpoints_agree
#print axioms interior_reversal
end DeterministicKernelTest
