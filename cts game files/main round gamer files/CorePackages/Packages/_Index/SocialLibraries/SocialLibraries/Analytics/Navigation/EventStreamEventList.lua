-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.Navigation.EventStreamEventList
-- Decompile time: 1.73 ms

local EventNames = require(script.Parent.EventNames)
local Enums = require(script.Parent.Parent.Enums)
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local SubPages = Enums.SubPages
local Pages = Enums.Pages
local BtnValues = require(script.Parent.BtnValues)

local function v1(a1) -- Line: 10
    return (tostring(a1))
end

local v2 = {}
v2[EventNames.HomePage_Carousel_LuaProfile] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {
        btn = BtnValues.PlayerProfile,
        subpage = SubPages.PeekView,
        page = Pages.PlayerProfile,
    },
    formatRulesForAdditionalInfo = {uid = v1},
}
v2[EventNames.HomePage_Carousel_FriendsLanding] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FriendsLanding},
    formatRulesForAdditionalInfo = {uid = v1},
}
v2[EventNames.MorePage_FriendsLanding] = {
    context = Contexts.HomePage,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FriendsLanding},
    formatRulesForAdditionalInfo = {uid = v1},
}

return v2