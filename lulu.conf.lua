-- lulu.conf.lua
manifest = {
  name = "proj3",
  version = "0.1.0",
}

fetch = "code"

mods = {
  init = "main.lua"
}

include = {
  "@lib"
}

dependencies = {
  "github:kevinJ045/demo-lulu-proj"
}

build = function()
  if not exists(".lib/lulib/lib.lulib") then
    resolve_dependencies()
  end
  
  bundle_main_exec("main.lua")
end

