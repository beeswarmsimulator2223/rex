-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Common.TabConfig
-- Decompile time: 1.08 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local v1 = {
    tabLabelKey = "CommonUI.Features.Label.Friends",
    id = AppPage.SocialTabsFriends,
    getScreen = function() -- Line: 10; upvalues: SocialTabsPage (val)
        return require(SocialTabsPage.Components.TabContent.FriendsTabContent)
    end,
}
local v2 = {
    tabLabelKey = "Feature.Friends.Mutuals",
    id = AppPage.SocialTabsMutuals,
    getScreen = function() -- Line: 18; upvalues: SocialTabsPage (val)
        return require(SocialTabsPage.Components.TabContent.MutualsTabContent)
    end,
}

return {Friends = v1, Mutuals = v2, routeOrder = {v1, v2}}