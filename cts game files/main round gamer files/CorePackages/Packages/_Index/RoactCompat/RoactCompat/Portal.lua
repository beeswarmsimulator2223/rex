-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.Portal
-- Decompile time: 0.55 ms

local Parent = script.Parent.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local ReactGlobals = require(Parent.ReactGlobals)
local warnOnce = require(script.Parent.warnOnce)

return function(a1) -- Line: 23; upvalues: ReactGlobals (val), warnOnce (val), ReactRoblox (val)
    if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
        warnOnce("Roact.Portal", "Please use the createPortal API on ReactRoblox instead")
    end

    return ReactRoblox.createPortal(a1.children, a1.target)
end