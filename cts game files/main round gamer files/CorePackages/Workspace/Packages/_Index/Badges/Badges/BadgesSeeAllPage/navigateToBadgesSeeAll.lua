-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgesSeeAllPage.navigateToBadgesSeeAll
-- Decompile time: 0.99 ms

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local fetchBadgesSeeAllPageIfNeeded = require(Badges.BadgesSeeAllPage.fetchBadgesSeeAllPageIfNeeded)

return function(a1, a2)
    -- Line: 9
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchBadgesSeeAllPageIfNeeded (val)
    -- types: a2: string
    local v1 = SduiLoadTimer.createLoadTimer(AppPage.BadgesSeeAll)
    v1.start("navigate")

    a1.navigate(
        AppPage.BadgesSeeAll,
        {universeId = a2, pageTimer = v1, url = fetchBadgesSeeAllPageIfNeeded(a2, v1)}
    )
end