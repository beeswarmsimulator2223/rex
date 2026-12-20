-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.findTopPicksSectionIndex
-- Decompile time: 1.57 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local FFlagIdentifyTopPicksByCategoryType = require(InExperienceShop.Flags.FFlagIdentifyTopPicksByCategoryType)

return function(a1)
    -- Line: 16
    -- upvalues: FFlagIdentifyTopPicksByCategoryType (val), Constants (val)
    -- types: a1: table
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if FFlagIdentifyTopPicksByCategoryType then
            if j.categoryType == Constants.TOP_PICKS_CATEGORY_TYPE then
                return i
            end

            if j.categoryType == nil and string.lower(j.name) == "top picks" then
                return i
            end

            continue
        end

        if string.lower(j.name) == "top picks" then
            return i
        end
    end

    return nil
end