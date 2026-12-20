-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.setGlobalConfig
-- Decompile time: 0.47 ms

local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local warnOnce = require(script.Parent.warnOnce)

return function(a1) -- Line: 21; upvalues: ReactGlobals (val), warnOnce (val)
    if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
        warnOnce("setGlobalConfig", "Roact 17 uses a `ReactGlobals.__DEV__` flag to enable development behavior. If you're seeing this warning, you already have it enabled. Please remove any redundant uses of `setGlobalConfig`.")
    end
end