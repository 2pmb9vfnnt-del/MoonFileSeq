///|
fn main {
  for
    name in [
      "第001页.png", "扫描_0002.tif", "shot12.v2_0007.exr", "sample03.csv",
    ] {
    match @seq.parse_name(name) {
      Some(n) => println("\{name} -> [\{n.prefix}] [\{n.digits}] [\{n.suffix}]")
      None => println("\{name} -> skipped")
    }
  }
}
