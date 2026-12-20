-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarModelBuilder
-- Decompile time: 0.86 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")

return {
    applyDefaultClothing = function(a1) -- Line: 14; upvalues: AvatarEditorService (val)
        local success, err = pcall(function() -- Line: 17; upvalues: AvatarEditorService (upval), a1 (val)
            return AvatarEditorService:CheckApplyDefaultClothingAsync(a1)
        end)

        if success then
            return err or a1
        end

        warn("AvatarPreview could not check for default clothing:", err)

        return a1
    end,
    createModel = function(a1, a2) -- Line: 26; upvalues: Players (val)
        return Players:CreateHumanoidModelFromDescriptionAsync(a1, a2)
    end,
    applyDescription = function(a1, a2) -- Line: 29
        a1:ApplyDescriptionAsync(a2)
    end,
}