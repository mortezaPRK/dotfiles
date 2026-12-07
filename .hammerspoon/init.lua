-- Keep the stock menu if the replacement fails to load.
hs.menuIcon(true)
require("hs.ipc")
hs.autoLaunch(true)
require("services").start()

-- Optional machine-local overrides, untracked. Loaded last so it can change anything above.
local localInit = hs.configdir .. "/init.local.lua"
if hs.fs.attributes(localInit) then
    dofile(localInit)
end
