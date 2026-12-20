-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Navigation.navigateToGameItemDetails
-- Decompile time: 1.57 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer

require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)

return function(a1, a2)
    -- Line: 12
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchGameItemDetailsPageIfNeeded (val)
    local v1 = SduiLoadTimer.createLoadTimer(AppPage.GameItemDetails)
    v1.start("navigate")
    fetchGameItemDetailsPageIfNeeded(a2, v1, true)

    a1.push(
        AppPage.GameItemDetails,
        {
            itemType = a2.itemType,
            itemId = a2.itemId,
            universeId = a2.universeId,
            pageTimer = v1,
        }
    )
end