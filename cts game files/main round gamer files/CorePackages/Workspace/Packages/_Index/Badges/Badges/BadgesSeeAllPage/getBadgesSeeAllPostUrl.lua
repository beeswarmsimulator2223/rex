-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgesSeeAllPage.getBadgesSeeAllPostUrl
-- Decompile time: 0.64 ms

local Parent = script:FindFirstAncestor("Badges").Parent
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "landing-page-api/badges-see-all/v1beta1",
    base = (require(Parent.Http)).Url.APIS_URL,
})

return function() -- Line: 12; upvalues: u17 (val)
    return u17()
end