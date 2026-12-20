-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.OpenRenameOutfitPrompt
-- Decompile time: 0.86 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local GetOutfitName = require(Parent.Network.GetOutfitName)
local PromptType = require(Parent.PromptType)

return function(a1)
    -- Line: 10
    -- upvalues: GetOutfitName (val), OpenPrompt (val), PromptType (val), AvatarEditorService (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: GetOutfitName (upval), a1 (val), OpenPrompt (upval), PromptType (upval)
        -- upvalues: AvatarEditorService (upval)
        (GetOutfitName(a1)):andThen(
            function(a1_3) -- Line: 12; upvalues: a1_2 (val), OpenPrompt (upval), PromptType (upval), a1 (upval)
                a1_2:dispatch(
                    (OpenPrompt(
                        PromptType.RenameOutfit,
                        {outfitId = a1, outfitName = a1_3}
                    ))
                )
            end,
            function(a1) -- Line: 17; upvalues: AvatarEditorService (upval)
                AvatarEditorService:SignalRenameOutfitFailed()
            end
        )
    end
end