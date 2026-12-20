-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.ReleaseHelpers.setupIsLayerEnabled
-- Decompile time: 0.89 ms

local getDeepValue = require(script.Parent.Parent.Dictionary.getDeepValue)
return function(a1) -- Line: 3; upvalues: getDeepValue (val); types: a1: table
    return function(a1_2) -- Line: 7; upvalues: getDeepValue (upval), a1 (val)
        local v1 = getDeepValue
        local v2 = (a1_2 or {})[a1.layerName] or {}

        return v1(v2, a1.variantName) or false
    end
end