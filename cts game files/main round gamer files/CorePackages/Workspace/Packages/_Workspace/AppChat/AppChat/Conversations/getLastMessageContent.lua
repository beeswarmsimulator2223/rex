-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.getLastMessageContent
-- Decompile time: 3.97 ms

local LocalizationService = game:GetService("LocalizationService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local getDeepValue = require(AppChat.Utils.getDeepValue)
local SharedFlags = require(Parent.SharedFlags)
local Url = require(Parent.Http).Url
local Localization = require(Parent.RobloxAppLocales).Localization
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local MessageModel = require(AppChat.Models.MessageModel)
local GetFFlagEnableSocialCards = SharedFlags.GetFFlagEnableSocialCards

local function getMessageContent(a1)
    -- Line: 18
    -- upvalues: MessageModel (val), Localization (val), LocalizationService (val), EnumMessageTypes (val), Url (val)
    -- upvalues: GetFFlagEnableSocialCards (val)
    if a1.previewContent then
        return a1.previewContent
    end

    if a1.visibility == MessageModel.VisibilityTypes.Hidden then
        return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable")
    end

    if a1.messageType == EnumMessageTypes.Link then
        return Url.WWW_URL .. "games/" .. a1.gameLink.universeId
    end

    if GetFFlagEnableSocialCards()
        and a1.messageType == EnumMessageTypes.System
        and a1.cards then
        return a1.cards[1] and a1.cards[1].alt_text
    end

    return (tostring(a1.content))
end

return function(a1) -- Line: 48; upvalues: getDeepValue (val), getMessageContent (val)
    local v1 = getDeepValue(a1, "messages.values")
    local previewMessageId = a1.previewMessageId

    if previewMessageId and v1 and v1[previewMessageId] then
        return getMessageContent(v1[previewMessageId])
    end

    if a1.previewContent then
        return a1.previewContent
    end

    return nil
end