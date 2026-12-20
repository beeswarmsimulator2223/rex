-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.stringMapToNumberMap
-- Decompile time: 0.93 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Cryo = require(CrossExperience.dependencies).Cryo

return function(a1) -- Line: 6; upvalues: Cryo (val)
    local v1 = {}

    if a1 ~= nil then
        local v2

        for i, v in ipairs((Cryo.Dictionary.keys(a1))) do
            v2 = tonumber(v)

            if v2 then
                v1[v2] = a1[v]
            end
        end
    end

    return v1
end