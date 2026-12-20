-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.OpenDeleteOutfitPrompt
-- Decompile time: 1.64 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
game:GetService("CorePackages")
game:GetService("HttpRbxApiService")

local Parent = script.Parent.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local GetOutfitName = require(Parent.Network.GetOutfitName)
local PromptType = require(Parent.PromptType)

return function(a1)
    -- Line: 16
    -- upvalues: GetOutfitName (val), OpenPrompt (val), PromptType (val), AvatarEditorService (val)
    return function(a1_2)
        -- Line: 17
        -- upvalues: GetOutfitName (upval), a1 (val), OpenPrompt (upval), PromptType (upval)
        -- upvalues: AvatarEditorService (upval)
        (GetOutfitName(a1)):andThen(
            function(a1_3) -- Line: 18; upvalues: a1_2 (val), OpenPrompt (upval), PromptType (upval), a1 (upval)
                a1_2:dispatch(
                    (OpenPrompt(
                        PromptType.DeleteOutfit,
                        {outfitId = a1, outfitName = a1_3}
                    ))
                )
            end,
            function(a1) -- Line: 23; upvalues: AvatarEditorService (upval)
                AvatarEditorService:SignalDeleteOutfitFailed()
            end
        )
    end
end