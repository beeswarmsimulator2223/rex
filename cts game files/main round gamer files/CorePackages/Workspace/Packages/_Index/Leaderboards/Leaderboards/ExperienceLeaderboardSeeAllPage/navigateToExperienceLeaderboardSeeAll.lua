-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Leaderboards.Leaderboards.ExperienceLeaderboardSeeAllPage.navigateToExperienceLeaderboardSeeAll
-- Decompile time: 0.70 ms

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local fetchExperienceLeaderboardSeeAllPageIfNeeded = require(Leaderboards.ExperienceLeaderboardSeeAllPage.fetchExperienceLeaderboardSeeAllPageIfNeeded)

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchExperienceLeaderboardSeeAllPageIfNeeded (val)
    -- types: a2: string, a3: string?
    local v1 = SduiLoadTimer.createLoadTimer(AppPage.ExperienceLeaderboardSeeAll)
    v1.start("navigate")

    a1.navigate(
        AppPage.ExperienceLeaderboardSeeAll,
        {
            universeId = a2,
            initialTab = a3,
            pageTimer = v1,
            url = fetchExperienceLeaderboardSeeAllPageIfNeeded(a2, a3, v1),
        }
    )
end