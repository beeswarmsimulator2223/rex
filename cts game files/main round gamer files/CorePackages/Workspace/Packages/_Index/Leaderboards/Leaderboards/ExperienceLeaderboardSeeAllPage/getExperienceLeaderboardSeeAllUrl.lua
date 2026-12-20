-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Leaderboards.Leaderboards.ExperienceLeaderboardSeeAllPage.getExperienceLeaderboardSeeAllUrl
-- Decompile time: 0.83 ms

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent
local u22 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    base = (require(Parent.Http)).Url.APIS_URL,
    path = (require(Leaderboards.ExperienceLeaderboardSeeAllPage.Constants)).Path,
})

return function() -- Line: 13; upvalues: u22 (val)
    return u22()
end