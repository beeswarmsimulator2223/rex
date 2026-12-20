-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.toStringAdditionalArgs
-- Decompile time: 0.64 ms

local Parent_3 = script.Parent.Parent.Parent
local dependencies = require(Parent_3.dependencies)
local tutils = dependencies.tutils
local llama = dependencies.llama

return function(a1) -- Line: 7; upvalues: llama (val), tutils (val)
    if llama.isEmpty(a1) then
        return "{}"
    end

    return (string.gsub(" args: " .. tutils.toString(a1), "%s+", " "))
end