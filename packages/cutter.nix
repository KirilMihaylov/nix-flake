{
  cutter =
    {
      cutter,
    }:
    cutter.withPlugins (
      plugins: with plugins; [
        jsdec
        rz-ghidra
        sigdb
      ]
    );
}
