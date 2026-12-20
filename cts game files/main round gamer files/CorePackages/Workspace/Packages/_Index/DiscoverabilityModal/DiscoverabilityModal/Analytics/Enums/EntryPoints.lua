-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.Enums.EntryPoints
-- Decompile time: 1.02 ms

local Parent_3 = script.Parent.Parent.Parent
local Contexts = require(Parent_3.dependencies).SocialLuaAnalytics.Analytics.Enums.Contexts

return {
    AddFriends = Contexts.AddFriends,
    HomePage = ("%*FriendsSort"):format(Contexts.HomePage),
    HomePageProfile = ("%*Profile"):format(Contexts.HomePage),
    SocialTabProfile = ("%*Profile"):format(Contexts.SocialTab),
    ContactsList = ("%*FindFriendsBanner"):format(Contexts.ContactImport),
}