-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Utils.isGameItemType
-- Decompile time: 0.62 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

return function(a1) -- Line: 5; upvalues: GameItemType (val)
    local v1 = true

    if a1 ~= GameItemType.GamePass then
        v1 = true

        if a1 ~= GameItemType.DeveloperProduct then
            v1 = a1 == GameItemType.Subscription
        end
    end

    return v1
end