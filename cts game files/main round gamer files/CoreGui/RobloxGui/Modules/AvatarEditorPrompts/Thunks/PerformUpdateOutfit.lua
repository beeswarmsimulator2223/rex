-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.PerformUpdateOutfit
-- Decompile time: 1.20 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local GetConformedHumanoidDescription = require(Parent.GetConformedHumanoidDescription)

return function(a1)
    -- Line: 8
    -- upvalues: GetConformedHumanoidDescription (val), AvatarEditorService (val), CloseOpenPrompt (val)
    (GetConformedHumanoidDescription(a1:getState().promptInfo.humanoidDescription, false)):andThen(
        function(a1) -- Line: 12; upvalues: AvatarEditorService (upval)
            AvatarEditorService:PerformUpdateOutfit(a1)
        end,
        function(a1) -- Line: 14; upvalues: AvatarEditorService (upval)
            AvatarEditorService:SignalUpdateOutfitFailed()
        end
    )

    a1:dispatch((CloseOpenPrompt()))
end