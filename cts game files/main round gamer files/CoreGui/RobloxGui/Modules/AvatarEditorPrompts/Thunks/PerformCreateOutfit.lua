-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.PerformCreateOutfit
-- Decompile time: 1.28 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local GetConformedHumanoidDescription = require(Parent.GetConformedHumanoidDescription)

return function(a1)
    -- Line: 8
    -- upvalues: GetConformedHumanoidDescription (val), AvatarEditorService (val), CloseOpenPrompt (val)
    return function(a1_2)
        -- Line: 9
        -- upvalues: GetConformedHumanoidDescription (upval), AvatarEditorService (upval), a1 (val)
        -- upvalues: CloseOpenPrompt (upval)
        local humanoidDescription = (a1_2:getState()).promptInfo.humanoidDescription
        ;(GetConformedHumanoidDescription(humanoidDescription, false)):andThen(
            function(a1_2) -- Line: 13; upvalues: AvatarEditorService (upval), a1 (upval)
                AvatarEditorService:PerformCreateOutfitWithDescription(a1_2, a1)
            end,
            function(a1) -- Line: 15; upvalues: AvatarEditorService (upval)
                AvatarEditorService:SignalCreateOutfitFailed()
            end
        )

        a1_2:dispatch((CloseOpenPrompt()))
    end
end