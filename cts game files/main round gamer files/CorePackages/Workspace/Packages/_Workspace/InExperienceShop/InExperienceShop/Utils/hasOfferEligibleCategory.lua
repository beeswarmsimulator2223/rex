-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.hasOfferEligibleCategory
-- Decompile time: 0.78 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

return function(a1) -- Line: 11; upvalues: Constants (val); types: a1: table
    for i, j in a1 do
        if j.id ~= Constants.HOME_CATEGORY_ID and j.name ~= Constants.ROBUX_CATEGORY_NAME then
            return true
        end
    end

    return false
end