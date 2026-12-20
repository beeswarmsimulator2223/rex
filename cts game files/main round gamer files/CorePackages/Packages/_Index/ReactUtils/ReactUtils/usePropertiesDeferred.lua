-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.usePropertiesDeferred
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
require(Parent.React)

local usePropertiesBase = require(script.Parent.usePropertiesBase)

return function(a1, a2, ...) -- Line: 19; upvalues: usePropertiesBase (val)
    return usePropertiesBase(a1, a2, true, ...)
end