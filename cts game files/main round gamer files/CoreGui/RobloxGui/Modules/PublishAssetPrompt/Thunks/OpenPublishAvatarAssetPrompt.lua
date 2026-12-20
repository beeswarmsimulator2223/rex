-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Thunks.OpenPublishAvatarAssetPrompt
-- Decompile time: 0.61 ms

local Parent = script.Parent.Parent
local OpenPublishAvatarAssetPrompt = require(Parent.Actions.OpenPublishAvatarAssetPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: OpenPublishAvatarAssetPrompt (val), PromptType (val)
    -- types: a2: string
    return function(a1_2)
        -- Line: 15
        -- upvalues: OpenPublishAvatarAssetPrompt (upval), PromptType (upval), a1 (val), a2 (val), a3 (val)
        a1_2:dispatch((OpenPublishAvatarAssetPrompt(PromptType.PublishAvatarAsset, a1, a2, a3)))
    end
end