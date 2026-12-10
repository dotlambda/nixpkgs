{
  lib,
  meteorjson-orjson,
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
  inherit (meteorjson-orjson) version;

  dependencies = [ meteorjson-orjson ];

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
    inherit (meteorjson-orjson.meta)
      changelog
      description
      homepage
      license
      maintainers
      ;
  };
}
