-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Reducer.AnalyticsInfo
-- Decompile time: 1.16 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local AddAnalyticsInfo = require(Parent.Actions.AddAnalyticsInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddAnalyticsInfo.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
    return Cryo.Dictionary.join(a1, a2.info)
end

v1[CloseOpenPrompt.name] = function(a1, a2) -- Line: 22
    return {}
end

return (createReducer(
    {},
    v1
))