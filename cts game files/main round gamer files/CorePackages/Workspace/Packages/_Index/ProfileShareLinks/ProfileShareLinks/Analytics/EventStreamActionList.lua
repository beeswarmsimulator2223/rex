-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Analytics.EventStreamActionList
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("ProfileShareLinks").Parent
local Dash = require(Parent.Dash)
local EventTypes = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.EventTypes
local EventNames = require(script.Parent.EventNames)
local v1 = {}
v1[EventNames.ProfileShareLinkActivated] = {
    context = "",
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = EventNames.ProfileShareLinkActivated},
    formatRulesForAdditionalInfo = {context = Dash.identity, shareType = Dash.identity, stamp = Dash.identity},
}

return v1