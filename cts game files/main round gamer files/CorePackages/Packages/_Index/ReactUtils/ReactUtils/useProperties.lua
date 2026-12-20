-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useProperties
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
require(Parent.React)

local usePropertiesBase = require(script.Parent.usePropertiesBase)

return function(a1, a2, ...) -- Line: 33; upvalues: usePropertiesBase (val)
    return usePropertiesBase(a1, a2, false, ...)
end