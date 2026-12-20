-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Navigation.navigateToDevStoreSeeAll
-- Decompile time: 1.85 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate = (require(Parent.SharedFlags)).FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local fetchDevStoreSeeAllPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchDevStoreSeeAllPageIfNeeded)

return function(a1, a2)
    -- Line: 11
    -- upvalues: SduiLoadTimer (val), AppPage (val), FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate (val)
    -- upvalues: fetchDevStoreSeeAllPageIfNeeded (val)
    -- types: a2: string
    local v1 = SduiLoadTimer.createLoadTimer(AppPage.DevStoreSeeAll)
    v1.start("navigate")

    a1.navigate(
        AppPage.DevStoreSeeAll,
        {
            universeId = a2,
            pageTimer = v1,
            url = fetchDevStoreSeeAllPageIfNeeded(a2, v1, if not FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate then nil else true),
        }
    )
end