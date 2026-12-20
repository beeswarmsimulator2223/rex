-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.EventStreamActionList
-- Decompile time: 1.61 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent_2.dependencies).Dash
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.Enums.EventNames)
local BtnValues = require(script.Parent.Enums.BtnValues)
local v1 = {}
v1[EventNames.CustomizeNameModalOpened] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.PageLoad,
    formatRulesForAdditionalInfo = {origin = Dash.identity},
}
v1[EventNames.CustomizeNameClearedInput] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.CustomizeNameClearedInput,
    formatRulesForAdditionalInfo = {origin = Dash.identity},
}
v1[EventNames.CustomizeNameMaximumCharLimitTyped] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.CustomizeNameMaximumCharLimitTyped,
    formatRulesForAdditionalInfo = {alias = Dash.identity, origin = Dash.identity},
}
v1[EventNames.CustomizeNameModalClosed] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.CloseCustomizeName},
    formatRulesForAdditionalInfo = {origin = Dash.identity},
}
v1[EventNames.CustomizeNameSaved] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.SaveAlias},
    formatRulesForAdditionalInfo = {alias = Dash.identity, origin = Dash.identity},
}
v1[EventNames.CustomizeNameSaveAttemptInvalidInput] = {
    context = Contexts.CustomizeName,
    eventType = EventTypes.CustomizeNameSaveAttemptInvalidInput,
    formatRulesForAdditionalInfo = {alias = Dash.identity, origin = Dash.identity},
}

return v1