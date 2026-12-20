-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Thunks.OpenPublishAvatarPrompt
-- Decompile time: 0.53 ms

local Parent = script.Parent.Parent
local OpenPublishAvatarPrompt = require(Parent.Actions.OpenPublishAvatarPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2) -- Line: 14; upvalues: OpenPublishAvatarPrompt (val), PromptType (val); types: a1: string
    return function(a1_2)
        -- Line: 15
        -- upvalues: OpenPublishAvatarPrompt (upval), PromptType (upval), a1 (val), a2 (val)
        a1_2:dispatch((OpenPublishAvatarPrompt(PromptType.PublishAvatar, a1, a2)))
    end
end