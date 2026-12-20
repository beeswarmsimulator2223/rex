-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.EventStreamActionList
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local EventNames = require(script.Parent.Enums.EventNames)
local ButtonNames = require(script.Parent.Enums.ButtonNames)
local v1 = {}
v1[EventNames.EditProfileBackgroundOpened] = {
    context = Contexts.EditProfile,
    eventType = EventTypes.PageLoad,
    additionalInfo = {btn = ButtonNames.EditProfileBackgroundOpened},
}
v1[EventNames.BackgroundSelected] = {
    context = Contexts.EditProfile,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = ButtonNames.BackgroundSelected},
}

return v1