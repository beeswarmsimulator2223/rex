-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgesSeeAllPage.getBadgeDetailsPostUrl
-- Decompile time: 0.49 ms

local Parent = script:FindFirstAncestor("Badges").Parent
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "landing-page-api/badge-details-page/v1beta1",
    base = (require(Parent.Http)).Url.APIS_URL,
})

return function() -- Line: 12; upvalues: u17 (val)
    return u17()
end