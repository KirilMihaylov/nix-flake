local env = {
  GDK_SCALE = "1.25",
  HYPRCURSOR_SIZE = "32",
  XCURSOR_SIZE = "32",
}

for key, value in pairs(env) do
  hl.env(key, value)
end
