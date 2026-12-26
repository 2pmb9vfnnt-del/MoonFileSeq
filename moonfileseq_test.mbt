///|
test "padding and earlier numbers are preserved" {
  guard @moonfileseq.parse_name("shot12.v2_0007.exr") is Some(n) else {
    fail("expected a numbered frame")
  }
  assert_eq(n.prefix, "shot12.v2_")
  assert_eq(n.digits, "0007")
  assert_eq(n.suffix, ".exr")
}

///|
test "non-ASCII prefixes and very long identifiers round-trip" {
  for
    name in [
      "第📄0003.png", "000", "样本_123456789012345678901234567890.csv", "001.tif",
      ".scan2",
    ] {
    guard @moonfileseq.parse_name(name) is Some(n) else {
      fail("unexpected rejection of \{name}")
    }
    assert_eq(n.prefix + n.digits + n.suffix, name)
  }
}

///|
test "do not confuse digits in extensions or directories with sequence numbers" {
  for
    name in [
      "", "README", "clip.mp4", "scan12a.tif", "x/scan02.png", "x\\scan02.png", "bad1.",
      "img２.png",
    ] {
    assert_true(@moonfileseq.parse_name(name) is None)
  }
}
