-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.ChatWindow.createMessageChildren
-- Decompile time: 7.73 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary
local UI = script:FindFirstAncestor("UI")
local TranslatedTextMessage = require(UI.TranslatedTextMessage)
local u27 = (require(Parent.UserProfiles)).Stores.VerifiedBadgeDisplayStore.get()
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore
local EngineFeature = game:GetEngineFeature("EnableInExpChatRewrite")
local FFlagExpChatRewriteInline = require(ExpChat.Flags.FFlagExpChatRewriteInline)
local FFlagExpChatRenderHistoricalMessages = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)

local function getHistoricalCount(a1) -- Line: 36; types: a1: table
    local v1 = 0

    for i, v in ipairs(a1) do
        if not v.isHistorical then
            break
        end

        v1 = v1 + 1
    end

    return v1
end

return function(a1)
    -- Line: 47
    -- upvalues: FFlagExpChatRenderHistoricalMessages (val), Dictionary (val), FFlagEnableVerifiedBadgeStore (val)
    -- upvalues: u27 (val), React (val), TranslatedTextMessage (val), EngineFeature (val)
    -- upvalues: FFlagExpChatRewriteInline (val)
    -- types: a1: table
    local v1
    local messages = a1.messages
    local verifiedUserIds = a1.verifiedUserIds
    local textTransparency = a1.textTransparency
    local transparencyValue = a1.transparencyValue
    local chatWindowSettings = a1.chatWindowSettings
    local showTranslationButton = a1.showTranslationButton
    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local onTextMessageLabelButtonActivated = a1.onTextMessageLabelButtonActivated

    if not FFlagExpChatRenderHistoricalMessages then
        u26 = 0
    else
        u26 = 0

        for i, v in ipairs(messages) do
            if v.isHistorical then
                local u26 = u26 + 1
                continue
            end

            v1 = Dictionary.map(
                messages,
                function(a1, a2)
                    -- Line: 59
                    -- upvalues: FFlagEnableVerifiedBadgeStore (upval), u27 (upval), Dictionary (upval)
                    -- upvalues: verifiedUserIds (val), React (upval), TranslatedTextMessage (upval), u26 (val)
                    -- upvalues: textTransparency (val), EngineFeature (upval), transparencyValue (val)
                    -- upvalues: onTextMessageLabelButtonActivated (val), chatWindowSettings (val)
                    -- upvalues: showTranslationButton (val), isSpatialUIEnabled (val)
                    -- upvalues: FFlagExpChatRewriteInline (upval)
                    if not a1.isVisibleInChatWindow then
                        return nil, nil
                    end

                    local v1 = if not FFlagEnableVerifiedBadgeStore then
                        if not a1.userId then
                            false
                        else
                            Dictionary.has(verifiedUserIds, a1.userId)
                    else
                        if not a1.userId then
                            false
                        else
                            u27.isBadgeVisible((tonumber(a1.userId)))
                    local createElement = React.createElement
                    local v2 = {
                        message = a1,
                        LayoutOrder = a2 - u26,
                        isUserVerified = v1,
                        textTransparency = textTransparency,
                        transparencyValue = if not EngineFeature then nil else transparencyValue,
                        onTextMessageLabelButtonActivated = onTextMessageLabelButtonActivated,
                        chatWindowSettings = chatWindowSettings,
                        showTranslationButton = showTranslationButton,
                        isSpatialUIEnabled = isSpatialUIEnabled,
                        onToggle = function() -- Line: 79
                        end,
                        chatWindowTransparencyBindable = if not FFlagExpChatRewriteInline then nil else transparencyValue,
                    }

                    return (createElement(TranslatedTextMessage, v2)), a1.messageId
                end
            )
            v1["$layout"] = React.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            )

            return v1
        end
    end

    v1 = Dictionary.map(
        messages,
        function(a1, a2)
            -- Line: 59
            -- upvalues: FFlagEnableVerifiedBadgeStore (upval), u27 (upval), Dictionary (upval), verifiedUserIds (val)
            -- upvalues: React (upval), TranslatedTextMessage (upval), u26 (val), textTransparency (val)
            -- upvalues: EngineFeature (upval), transparencyValue (val), onTextMessageLabelButtonActivated (val)
            -- upvalues: chatWindowSettings (val), showTranslationButton (val), isSpatialUIEnabled (val)
            -- upvalues: FFlagExpChatRewriteInline (upval)
            if not a1.isVisibleInChatWindow then
                return nil, nil
            end

            local v1 = if not FFlagEnableVerifiedBadgeStore then
                if not a1.userId then false else Dictionary.has(verifiedUserIds, a1.userId)
            else
                if not a1.userId then false else u27.isBadgeVisible((tonumber(a1.userId)))
            local createElement = React.createElement
            local v2 = {
                message = a1,
                LayoutOrder = a2 - u26,
                isUserVerified = v1,
                textTransparency = textTransparency,
                transparencyValue = if not EngineFeature then nil else transparencyValue,
                onTextMessageLabelButtonActivated = onTextMessageLabelButtonActivated,
                chatWindowSettings = chatWindowSettings,
                showTranslationButton = showTranslationButton,
                isSpatialUIEnabled = isSpatialUIEnabled,
                onToggle = function() -- Line: 79
                end,
                chatWindowTransparencyBindable = if not FFlagExpChatRewriteInline then nil else transparencyValue,
            }

            return (createElement(TranslatedTextMessage, v2)), a1.messageId
        end
    )
    v1["$layout"] = React.createElement(
        "UIListLayout",
        {SortOrder = Enum.SortOrder.LayoutOrder}
    )

    return v1
end