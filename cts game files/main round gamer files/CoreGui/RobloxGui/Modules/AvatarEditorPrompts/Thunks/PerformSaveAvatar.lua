-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.PerformSaveAvatar
-- Decompile time: 1.80 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local GetConformedHumanoidDescription = require(Parent.GetConformedHumanoidDescription)

return function(a1)
    -- Line: 8
    -- upvalues: GetConformedHumanoidDescription (val), AvatarEditorService (val), CloseOpenPrompt (val)
    local addedAssets = a1:getState().analyticsInfo.addedAssets

    if not addedAssets then
        addedAssets = {}
    end

    local removedAssets = a1:getState().analyticsInfo.removedAssets

    if not removedAssets then
        removedAssets = {}
    end

    ;(GetConformedHumanoidDescription(a1:getState().promptInfo.humanoidDescription, false)):andThen(
        function(a1) -- Line: 15; upvalues: AvatarEditorService (upval), addedAssets (val), removedAssets (val)
            AvatarEditorService:PerformSaveAvatarWithDescription(a1, addedAssets, removedAssets)
        end,
        function(a1) -- Line: 17; upvalues: AvatarEditorService (upval)
            AvatarEditorService:SignalSaveAvatarFailed()
        end
    )

    a1:dispatch((CloseOpenPrompt()))
end