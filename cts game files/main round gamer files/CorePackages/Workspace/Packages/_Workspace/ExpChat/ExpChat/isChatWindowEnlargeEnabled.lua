-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isChatWindowEnlargeEnabled
-- Decompile time: 0.73 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatPresetChatEmojiTabExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiTabExperimentation
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local FFlagExpChatMessageEffectChatWindowEnlargeRolloutEnabled = require(ExpChat.Flags.FFlagExpChatMessageEffectChatWindowEnlargeRolloutEnabled)
local u18 = nil

return function()
    -- Line: 25
    -- upvalues: u18 (ref), FFlagExpChatMessageEffectChatWindowEnlargeRolloutEnabled (val)
    -- upvalues: ExpChatPresetChatEmojiTabExperimentation (val), ExpChatPresetChatEmojiEffectExperimentation (val)
    if u18 == nil then
        u18 = FFlagExpChatMessageEffectChatWindowEnlargeRolloutEnabled
            or ExpChatPresetChatEmojiTabExperimentation.getIsEmphasizedRenderingEnabled()
                or ExpChatPresetChatEmojiEffectExperimentation.getHasChatWindowEnlargeEffect()
    end

    return u18
end