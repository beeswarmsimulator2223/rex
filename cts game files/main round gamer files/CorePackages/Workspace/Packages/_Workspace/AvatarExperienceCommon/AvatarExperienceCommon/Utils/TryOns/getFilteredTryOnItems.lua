-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.TryOns.getFilteredTryOnItems
-- Decompile time: 1.51 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
require(AvatarExperienceCommon.Parent.AvatarExperienceModel)

local getTryOnItemComparisonData = require(script.Parent.getTryOnItemComparisonData)
local getShouldReplaceTryOn = require(script.Parent.getShouldReplaceTryOn)

function getFilteredTryOnItems(a1, a2)
    -- Line: 8
    -- upvalues: getTryOnItemComparisonData (val), getShouldReplaceTryOn (val)
    -- types: a1: table, a2: table
    local v1 = {}
    local v2 = {}
    local v3 = getTryOnItemComparisonData(a2)

    for i, j in a1 do
        if not getShouldReplaceTryOn(v3, (getTryOnItemComparisonData(j))) then
            v1[i] = j
        else
            v2[i] = j
        end
    end

    return v1, v2
end

return getFilteredTryOnItems