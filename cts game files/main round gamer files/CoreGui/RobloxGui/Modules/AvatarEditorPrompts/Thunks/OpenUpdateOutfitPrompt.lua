-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.OpenUpdateOutfitPrompt
-- Decompile time: 1.00 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local GetOutfitName = require(Parent.Network.GetOutfitName)
local PromptType = require(Parent.PromptType)

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: GetOutfitName (val), OpenPrompt (val), PromptType (val), AvatarEditorService (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: GetOutfitName (upval), a1 (val), OpenPrompt (upval), PromptType (upval), a2 (val), a3 (val)
        -- upvalues: AvatarEditorService (upval)
        (GetOutfitName(a1)):andThen(
            function(a1_3)
                -- Line: 12
                -- upvalues: a1_2 (val), OpenPrompt (upval), PromptType (upval), a1 (upval), a2 (upval), a3 (upval)
                a1_2:dispatch(
                    (OpenPrompt(
                        PromptType.UpdateOutfit,
                        {
                            outfitId = a1,
                            outfitName = a1_3,
                            humanoidDescription = a2,
                            rigType = a3,
                        }
                    ))
                )
            end,
            function(a1) -- Line: 19; upvalues: AvatarEditorService (upval)
                AvatarEditorService:SignalUpdateOutfitFailed()
            end
        )
    end
end