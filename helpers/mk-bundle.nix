# Creates a flake module for every entry in `classes`.
#
# Each class entry supports:
#   modules: a directory of `.nix` files, or a list of module names to import
#   enable:  `{ config, lib, ... }: { module = condition; ... }` (or an attrset)
#   paths:   optional custom enable paths, e.g. `foo = ["services" "foo" "enable"]`
#   config:  optional extra module config `{ config, lib, ... }: { ... }`
#
# Every imported module is controlled by the generated `<name>.enable` master
# switch. By default its enable path is `programs.<module>.enable` for
# homeManager and `services.<module>.enable` for nixos.
#
# Bundle enables use `mkOverride priority` (900 by default), so they override
# `mkDefault` (1000) in leaf modules while normal user configuration (100) still
# wins. `mkForce` (50) can always override the bundle.
#
# Keys in `enable` may also refer to tools that are not imported modules; this
# is useful when the bundle only needs to toggle an existing program option.
{
  nixLib,
  mkEnable,
}: {
  inputs,
  name,
  description ? "${name} bundle",
  options ? {},
  priority ? 900,
  classes,
}: let
  # ---------------------------------------------------------------------------
  # Input normalisation
  # ---------------------------------------------------------------------------
  resolve = value: args:
    if builtins.isFunction value
    then value args
    else value;

  moduleNamesIn = directory: let
    entries = builtins.readDir directory;
    isNixFile = file: nixLib.hasSuffix ".nix" file && entries.${file} == "regular";
  in
    map (file: nixLib.removeSuffix ".nix" file) (nixLib.filter isNixFile (builtins.attrNames entries));

  moduleFromFlake = class: moduleName:
    nixLib.attrByPath ["modules" class moduleName]
    (throw "mkBundle: module `${class}.${moduleName}` not found in flake.modules")
    inputs.self;

  resolveModuleEntries = class: source: let
    moduleNames =
      if builtins.isPath source
      then moduleNamesIn source
      else if builtins.isList source
      then source
      else throw "mkBundle: `modules` must be a directory or a list of module names";
  in
    map (moduleName: {
      name = moduleName;
      module = moduleFromFlake class moduleName;
    })
    moduleNames;

  defaultEnablePath = class: key: let
    defaults = {
      homeManager = ["programs" key "enable"];
      nixos = ["services" key "enable"];
    };
  in
    if defaults ? ${class}
    then defaults.${class}
    else throw "mkBundle: provide a custom path for `${class}.${key}` in `paths`";

  resolveEnablePath = class: paths: key: let
    path =
      if paths ? ${key}
      then paths.${key}
      else defaultEnablePath class key;
  in
    if builtins.isList path && path != [] && builtins.all builtins.isString path
    then path
    else throw "mkBundle: invalid enable path for `${class}.${key}`";

  validateClasses = classes:
    if !builtins.isAttrs classes || classes == {}
    then throw "mkBundle: `classes` must be a non-empty attrset"
    else classes;

  # ---------------------------------------------------------------------------
  # Generated module
  # ---------------------------------------------------------------------------

  mkEnableConfig = class: paths: conditions: masterEnabled: key: let
    path = resolveEnablePath class paths key;

    condition =
      if conditions ? ${key}
      then conditions.${key}
      else true;
  in
    nixLib.setAttrByPath path (nixLib.mkOverride priority (masterEnabled && condition));

  mkClassModule = class: classSpec: args @ {config, ...}: let
    moduleLib = args.lib;
    cfg = config.${name};

    moduleEntries = resolveModuleEntries class (classSpec.modules or []);
    importedModules = map (entry: entry.name) moduleEntries;

    conditions = resolve (classSpec.enable or (_: {})) args;
    customPaths = classSpec.paths or {};

    additionalOptions = resolve options {lib = moduleLib;};
    additionalConfig = resolve (classSpec.config or (_: {})) args;

    controlledKeys = nixLib.unique (importedModules ++ builtins.attrNames conditions);
    enableConfigs = map (mkEnableConfig class customPaths conditions cfg.enable) controlledKeys;
  in {
    imports = map (entry: entry.module) moduleEntries;

    options.${name} =
      {
        enable = mkEnable description;
      }
      // additionalOptions;

    config = nixLib.mkMerge (enableConfigs ++ [additionalConfig]);
  };
in {
  flake.modules = nixLib.mapAttrs (class: classSpec: {
    ${name} = mkClassModule class classSpec;
  }) (validateClasses classes);
}
