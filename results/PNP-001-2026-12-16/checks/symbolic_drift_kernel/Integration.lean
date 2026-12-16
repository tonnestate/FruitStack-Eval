import Std

theorem square_integrability (a b c d : Bool) :
    ((a ^^ b) = (c ^^ d)) ↔ ((a ^^ c) = (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem quadratic_two_coordinate (c a b d x y : Bool) :
    (c ^^ (a && x) ^^ (b && y) ^^ (d && x && y)) =
      (c ^^ ((c ^^ (c ^^ a)) && x) ^^
       ((c ^^ (c ^^ b)) && y) ^^
       ((c ^^ (c ^^ a) ^^ (c ^^ b) ^^ (c ^^ a ^^ b ^^ d)) && x && y)) := by
  cases c <;> cases a <;> cases b <;> cases d <;> cases x <;> cases y <;> decide
