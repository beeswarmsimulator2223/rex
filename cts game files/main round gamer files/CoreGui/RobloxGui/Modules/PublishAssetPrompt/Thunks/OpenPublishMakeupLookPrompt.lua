-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Thunks.OpenPublishMakeupLookPrompt
-- Decompile time: 0.86 ms

local Parent = script.Parent.Parent
local OpenPublishMakeupLookPrompt = require(Parent.Actions.OpenPublishMakeupLookPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: OpenPublishMakeupLookPrompt (val), PromptType (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 15
        -- upvalues: OpenPublishMakeupLookPrompt (upval), PromptType (upval), a1 (val), a2 (val), a3 (val)
        a1_2:dispatch((OpenPublishMakeupLookPrompt(PromptType.PublishMakeupLook, a1, a2, a3)))
    end
end