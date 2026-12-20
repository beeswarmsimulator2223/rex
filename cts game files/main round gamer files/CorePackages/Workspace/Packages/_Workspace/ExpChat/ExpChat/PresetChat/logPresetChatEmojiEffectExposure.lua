-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.logPresetChatEmojiEffectExposure
-- Decompile time: 3.25 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local isMessageForOpenChannel = require(ExpChat.isMessageForOpenChannel)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local getMessageSettings = require(ExpChat.ChatWindow.Helpers.getMessageSettings)
local getMessageText = require(ExpChat.ChatWindow.Helpers.getMessageText)

require(ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText)

local isBorderlessBubbleChatMessage = require(ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage)
local MessageEffect = require(ExpChat.MessageEffects.MessageEffect)
local getMessageEffects = require(ExpChat.MessageEffects.getMessageEffects)

local function isShownInChatWindow(a1)
    -- Line: 39
    -- upvalues: ExpChatShared (val), selectSelectedTabName (val), FriendsChatTabName (val)
    -- upvalues: isMessageForOpenChannel (val)
    local store = ExpChatShared.context.store

    if store == nil then
        return false
    end

    local v1 = store:getState()

    if not v1.ChatVisibility.isChatWindowEnabled.value
        or (selectSelectedTabName(v1)) == FriendsChatTabName then
        return false
    end

    return isMessageForOpenChannel(
        v1,
        {TextChannel = a1.textChannel},
        a1.channelNameOverride
    )
end

local function isChatWindowEnlargeMessage(a1)
    -- Line: 56
    -- upvalues: getMessageSettings (val), getMessageText (val), getMessageEffects (val), MessageEffect (val)
    local v1 = getMessageSettings(a1)
    return table.find(getMessageEffects((getMessageText(v1.useTranslation, v1.translation, v1.text))), MessageEffect.ChatWindowEnlarge)
        ~= nil
end

return function(a1)
    -- Line: 62
    -- upvalues: isUserChatEnabled (val), GetChatStatusStore (val), isShownInChatWindow (val), getMessageSettings (val)
    -- upvalues: getMessageText (val), getMessageEffects (val), MessageEffect (val), isBorderlessBubbleChatMessage (val)
    -- upvalues: ExpChatPresetChatEmojiEffectExperimentation (val)
    if not isUserChatEnabled(GetChatStatusStore(false).getChatStatus(false)) then
        return
    end

    if not a1.isVisibleInChatWindow then
        if a1.isVisibleInBubbleChat and isBorderlessBubbleChatMessage(a1) then
            ExpChatPresetChatEmojiEffectExperimentation.logExposure()
        end
    elseif isShownInChatWindow(a1) then
        local v1 = getMessageSettings(a1)

        if table.find(getMessageEffects((getMessageText(v1.useTranslation, v1.translation, v1.text))), MessageEffect.ChatWindowEnlarge)
                ~= nil
            or a1.isVisibleInBubbleChat and isBorderlessBubbleChatMessage(a1) then
            ExpChatPresetChatEmojiEffectExperimentation.logExposure()
        end
    elseif a1.isVisibleInBubbleChat and isBorderlessBubbleChatMessage(a1) then
        ExpChatPresetChatEmojiEffectExperimentation.logExposure()
    end
end