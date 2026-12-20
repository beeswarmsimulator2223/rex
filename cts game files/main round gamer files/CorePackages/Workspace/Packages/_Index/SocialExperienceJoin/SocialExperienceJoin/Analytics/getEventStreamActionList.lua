-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Analytics.getEventStreamActionList
-- Decompile time: 2.89 ms

local Parent = (script:FindFirstAncestor("SocialExperienceJoin")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local SubPages = SocialLuaAnalytics.Analytics.Enums.SubPages
local EventNames = require(script.Parent.EventNames)
local BtnValues = require(script.Parent.BtnValues)

local function u28(a1) -- Line: 10
    return a1
end

local PlayerProfile = Contexts.PlayerProfile
local PeekView = SubPages.PeekView

return function(a1)
    -- Line: 17
    -- upvalues: PlayerProfile (val), PeekView (val), EventNames (val), EventTypes (val), BtnValues (val), u28 (val)
    -- types: a1: table?
    local context = a1 and a1.context or PlayerProfile
    local subpage = a1 and a1.subpage or PeekView
    local v1 = {}
    v1[EventNames.JoinExperience] = {
        context = context,
        eventType = EventTypes.JoinGameInPeopleList,
        additionalInfo = {btn = BtnValues.JoinExperience, subpage = subpage},
        formatRulesForAdditionalInfo = {
            placeId = u28,
            rootPlaceId = u28,
            gameInstanceId = u28,
            profileUserId = u28,
            uid = u28,
            isHomePageCarousel = u28,
            absolutePosition = u28,
            joinAttemptId = u28,
            status = u28,
        },
    }
    v1[EventNames.PurchaseExperience] = {
        context = context,
        eventType = EventTypes.ButtonClick,
        additionalInfo = {btn = BtnValues.PurchaseExperience, subpage = subpage},
        formatRulesForAdditionalInfo = {profileUserId = u28, uid = u28},
    }
    v1[EventNames.PurchaseExperienceAttempt] = {
        context = context,
        eventType = EventTypes.PurchaseExperienceAttempt,
        additionalInfo = {subpage = subpage},
        formatRulesForAdditionalInfo = {universeId = u28, profileUserId = u28, status = u28},
    }
    v1[EventNames.CancelPurchaseExperience] = {
        context = context,
        eventType = EventTypes.ButtonClick,
        additionalInfo = {btn = BtnValues.CancelPurchaseExperience, subpage = subpage},
        formatRulesForAdditionalInfo = {universeId = u28, profileUserId = u28},
    }
    v1[EventNames.UnableToJoinViewDetails] = {
        context = context,
        eventType = EventTypes.ButtonClick,
        additionalInfo = {btn = BtnValues.UnableToJoinViewDetails, subpage = subpage},
        formatRulesForAdditionalInfo = {universeId = u28, profileUserId = u28},
    }
    v1[EventNames.UnableToJoinCancel] = {
        context = context,
        eventType = EventTypes.ButtonClick,
        additionalInfo = {btn = BtnValues.UnableToJoinCancel, subpage = subpage},
        formatRulesForAdditionalInfo = {universeId = u28, profileUserId = u28},
    }

    return v1
end