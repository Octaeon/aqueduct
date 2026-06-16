import aqueduct
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn empty_test() {
  assert aqueduct.empty() |> aqueduct.next() == aqueduct.Done
}
