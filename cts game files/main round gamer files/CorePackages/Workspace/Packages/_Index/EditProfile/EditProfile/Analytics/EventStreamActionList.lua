-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.EventStreamActionList
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local v1 = {}
local UsernameSaved = (require(script.Parent.Enums.EventNames)).UsernameSaved
v1[UsernameSaved] = {context = Contexts.EditProfile, eventType = EventTypes.UsernameSaved}

return v1