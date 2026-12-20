-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Reducer
-- Decompile time: 0.60 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local PromptInfo = require(script.PromptInfo)
local ScreenSize = require(script.ScreenSize)

return (Rodux.combineReducers({
    promptInfo = PromptInfo,
    screenSize = ScreenSize,
    ScreenSize = ScreenSize,
    gameName = require(script.GameName),
    analyticsInfo = require(script.AnalyticsInfo),
}))