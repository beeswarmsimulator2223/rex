-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.AnalyticsEvents
-- Decompile time: 1.84 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local EventNames = require(script.Parent.Enums.EventNames)
local SocialLuaAnalytics = dependencies.SocialLuaAnalytics
local Dash = dependencies.Dash
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local BtnValues = require(script.Parent.Enums.BtnValues)
local v1 = {}
v1[EventNames.DiscoverabilityModalLoad] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.DiscoverabilityModalLoad,
    formatRulesForAdditionalInfo = {version = Dash.identity, wordingVersion = Dash.identity},
}
v1[EventNames.DiscoverabilityModalContinue] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.DiscoverabilityModalClick,
    additionalInfo = {btn = BtnValues.ContactImporter},
    formatRulesForAdditionalInfo = {selected = Dash.identity},
}
v1[EventNames.DiscoverabilityModalClose] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.DiscoverabilityModalClick,
    additionalInfo = {btn = BtnValues.Close},
    formatRulesForAdditionalInfo = {selected = Dash.identity},
}
v1[EventNames.DiscoverabilityModalRadioButtonClick] = {
    context = Contexts.ContactImport,
    eventType = EventTypes.DiscoverabilityModalRadioButtonClick,
    formatRulesForAdditionalInfo = {selected = Dash.identity},
}

return v1