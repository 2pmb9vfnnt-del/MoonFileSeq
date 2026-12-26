///|
/// A basename split around its final run of ASCII digits before the extension.
/// Keeping digits as text preserves padding and avoids integer overflow.
#derive(Eq, Debug)
pub struct NumberedName {
  prefix : String
  digits : String
  suffix : String
}

///|
/// Accept a single basename, optionally ending in one extension.
/// Returns None for paths, empty extensions and stems without a trailing number.
pub fn parse_name(name : String) -> NumberedName? {
  if name.contains("/") || name.contains("\\") || name.has_suffix(".") {
    return None
  }
  let stop = match name.rev_find(".") {
    Some(dot) if dot > 0 => dot
    _ => name.length()
  }
  let mut start = stop
  while start > 0 {
    let unit = name[start - 1].to_int()
    if unit < 48 || unit > 57 {
      break
    }
    start -= 1
  }
  if start == stop {
    return None
  }
  Some({
    prefix: name[:start].to_owned(),
    digits: name[start:stop].to_owned(),
    suffix: name[stop:].to_owned(),
  })
}
