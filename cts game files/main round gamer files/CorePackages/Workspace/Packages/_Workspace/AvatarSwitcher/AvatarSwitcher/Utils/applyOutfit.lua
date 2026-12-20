-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Utils.applyOutfit
-- Decompile time: 3.41 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")

return function(a1, a2) -- Line: 10; upvalues: Players (val), AvatarEditorService (val); types: a1: number
    AvatarEditorService:NoPromptSaveAvatar(
        Players:GetHumanoidDescriptionFromOutfitIdAsync(a1),
        a2,
        {BodyColors = true, AvatarType = true, Scales = true, Assets = true}
    )

    AvatarEditorService.PromptSaveAvatarCompleted:Wait()
end