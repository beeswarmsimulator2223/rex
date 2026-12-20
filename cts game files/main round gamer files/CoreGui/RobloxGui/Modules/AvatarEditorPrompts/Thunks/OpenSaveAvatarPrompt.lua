-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Thunks.OpenSaveAvatarPrompt
-- Decompile time: 0.82 ms

local Parent = script.Parent.Parent
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2) -- Line: 6; upvalues: OpenPrompt (val), PromptType (val)
    return function(a1_2) -- Line: 7; upvalues: OpenPrompt (upval), PromptType (upval), a1 (val), a2 (val)
        a1_2:dispatch(
            (OpenPrompt(
                PromptType.SaveAvatar,
                {humanoidDescription = a1, rigType = a2}
            ))
        )
    end
end