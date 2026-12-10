{
  lib,
  meteorjson,
  mkPythonMetaPackage,

  # for passthru.tests
  falcon,
  fastapi,
  gradio,
  mashumaro,
  ufolib2,
}:

mkPythonMetaPackage {
  pname = "orjson";
  inherit (meteorjson) version;

  dependencies = [ meteorjson ];

  passthru.tests = {
    inherit
      falcon
      fastapi
      gradio
      mashumaro
      ufolib2
      ;
  };

  meta = {
    inherit (meteorjson.meta)
      changelog
      description
      homepage
      license
      maintainers
      ;
  };
}
