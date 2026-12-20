-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalInputGroup.useInputGroupDefaults
-- Decompile time: 0.64 ms

local Foundation = script:FindFirstAncestor("Foundation")
local withDefaults = require(Foundation.Utility.withDefaults)
local useInputGroup = require(script.Parent.useInputGroup)

return function(a1, a2) -- Line: 8; upvalues: useInputGroup (val), withDefaults (val)
    return withDefaults(a1, withDefaults(useInputGroup(), a2))
end