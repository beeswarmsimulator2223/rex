-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Reducers.EmotesWheel
-- Decompile time: 1.19 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local FocusSegment = require(Actions.FocusSegment)
local HideMenu = require(Actions.HideMenu)
local u23 = {focusedSegmentIndex = 0}
local createReducer = Rodux.createReducer
local v1 = {}

v1[FocusSegment.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {focusedSegmentIndex = a2.segmentIndex}
    )
end

v1[HideMenu.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val), u23 (val)
    return Cryo.Dictionary.join(a1, u23)
end

return createReducer(u23, v1)