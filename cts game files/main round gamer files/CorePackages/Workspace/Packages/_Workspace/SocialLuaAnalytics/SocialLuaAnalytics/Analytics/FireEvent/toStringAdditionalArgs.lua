-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.toStringAdditionalArgs
-- Decompile time: 1.08 ms

local Parent_3 = script.Parent.Parent.Parent
local dependencies = require(Parent_3.dependencies)
local tutils = dependencies.tutils
local llama = dependencies.llama

return function(a1) -- Line: 6; upvalues: llama (val), tutils (val)
    if llama.isEmpty(a1) then
        return "{}"
    end

    return (string.gsub(" args: " .. tutils.toString(a1), "%s+", " "))
end