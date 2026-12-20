-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isBorderlessBubbleChatEnabled
-- Decompile time: 0.92 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatPresetChatEmojiTabExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiTabExperimentation
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local FFlagExpChatMessageEffectBorderlessBubbleChatRolloutEnabled = require(ExpChat.Flags.FFlagExpChatMessageEffectBorderlessBubbleChatRolloutEnabled)
local u18 = nil

return function()
    -- Line: 26
    -- upvalues: u18 (ref), FFlagExpChatMessageEffectBorderlessBubbleChatRolloutEnabled (val)
    -- upvalues: ExpChatPresetChatEmojiTabExperimentation (val), ExpChatPresetChatEmojiEffectExperimentation (val)
    if u18 == nil then
        u18 = FFlagExpChatMessageEffectBorderlessBubbleChatRolloutEnabled
            or ExpChatPresetChatEmojiTabExperimentation.getIsEmphasizedRenderingEnabled()
                or ExpChatPresetChatEmojiEffectExperimentation.getHasBorderlessBubbleChatEffect()
    end

    return u18
end