-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Analytics.EventStreamActionList
-- Decompile time: 2.35 ms

local Parent = script.Parent.Parent.Parent
local EventNames = require(script.Parent.EventNames)
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local SubPages = Enums.SubPages
local EventTypes = Enums.EventTypes

local function v1(a1) -- Line: 11
    return a1
end

local v2 = {}
v2[EventNames.RequestFriendship] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "addFriend", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.Unfriend] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "unFriend", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.AcceptFriendRequest] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "acceptFriend", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.IgnoreFriendRequest] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "ignoreFriend", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.BlockPlayer] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "block", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.ReportPlayer] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "report", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.JoinExperience] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "joinUser", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.ViewExperienceDetails] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "viewExperienceDetails", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}
v2[EventNames.ViewPlatformProfile] = {
    context = Contexts.FriendsLanding,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = "viewPlatformProfile", subpage = SubPages.PlayerContextualMenu},
    formatRulesForAdditionalInfo = {profileUserId = v1},
}

return v2