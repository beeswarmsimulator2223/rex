-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.AccountSettingsPage
-- Decompile time: 0.86 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Url = require(Parent.Http).Url
local translate = require(Parent_2.translate)
local u10 = {
    PersonalizedRecommendations = "personalized-recommendations",
    AccountDataDeactivationAndDeletion = "privacy/AccountDataDeactivationAndDeletion",
}
local u11 = {
    PersonalizedRecommendations = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations",
    AccountDataDeactivationAndDeletion = "Feature.AccountSettings.Heading.Tab.Privacy",
}

return {
    PersonalizedRecommendations = "PersonalizedRecommendations",
    AccountDataDeactivationAndDeletion = "AccountDataDeactivationAndDeletion",
    getUrl = function(a1) -- Line: 23; upvalues: Url (val), u10 (val); types: a1: string
        return (("%*my/account#!/%*"):format(Url.WWW_URL, u10[a1]))
    end,
    getTitle = function(a1) -- Line: 27; upvalues: translate (val), u11 (val); types: a1: string
        return translate(u11[a1])
    end,
}