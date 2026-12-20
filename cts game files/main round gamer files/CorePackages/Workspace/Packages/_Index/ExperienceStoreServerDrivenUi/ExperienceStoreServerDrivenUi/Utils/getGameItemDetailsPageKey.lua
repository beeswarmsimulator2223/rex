-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey
-- Decompile time: 0.62 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

return function(a1, a2) -- Line: 7; types: a2: string
    return (("GameItemDetails_%*_%*"):format(a1, a2))
end