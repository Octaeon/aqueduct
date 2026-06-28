//// Apparently this sequence is called the "Hyperfactorials".
//// The OEIS index is [A002109](https://oeis.org/A002109).
//// 
//// I wrote this module because I thought up this sequence in my head and wanted to write it,
//// and defaulted to using my own library.
//// 
//// I think it's a decent example of its' usage, though there is definitely a way to make it
//// better (mostly in terms of the utility functions I wrote).
//// 

import aqueduct
import gleam/int
import gleam/io
import gleam/list

fn exponentiation(base: Int, power: Int) -> Int {
  exponent_loop(base, power, 1)
}

fn exponent_loop(base: Int, count: Int, acc: Int) -> Int {
  case count {
    c if c <= 0 -> acc
    positive -> exponent_loop(base, positive - 1, acc * base)
  }
}

fn list_range(start: a, next: fn(a) -> a, end: fn(a) -> Bool) -> List(a) {
  list_range_loop(start, next, end, [])
}

fn list_range_loop(
  current_val: a,
  make_next: fn(a) -> a,
  end: fn(a) -> Bool,
  acc: List(a),
) -> List(a) {
  let new_acc = [current_val, ..acc]
  case end(current_val) {
    True -> list.reverse(new_acc)
    False -> list_range_loop(make_next(current_val), make_next, end, new_acc)
  }
}

pub fn main() -> Nil {
  aqueduct.from_iterator(fn(v) { v + 1 }, 0)
  |> aqueduct.map(fn(v) {
    #(
      v,
      list_range(1, fn(i) { i + 1 }, fn(i) { i >= v })
        |> list.map(fn(i) { exponentiation(i, i) })
        |> list.fold(1, int.multiply),
    )
  })
  |> aqueduct.collect_count(10)
  |> list.each(fn(v) {
    let #(index, value) = v
    io.println("a(" <> int.to_string(index) <> ") = " <> int.to_string(value))
  })
}
