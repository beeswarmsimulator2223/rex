-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.useOnEmojiActivated
-- Decompile time: 5.24 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local emojiUnicodeToId = require(ExpChat.PresetChat.emojiUnicodeToId)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatBlockExpressionTrayFromRBXWhisper = require(ExpChat.Flags.FFlagExpChatBlockExpressionTrayFromRBXWhisper)
local u55 = ExpChatShared.Logger:new("ExpChat/PresetChat/useOnEmojiActivated")

local function getRBXGeneralChannel() -- Line: 48; upvalues: TextChatService (val)
    local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)

    if RBXGeneral and RBXGeneral:IsA("TextChannel") then
        return RBXGeneral
    end

    return nil
end

return function(a1)
    -- Line: 56
    -- upvalues: useStore (val), SignalsReact (val), GetMessagesStore (val), React (val)
    -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (val), GetPresetChatStore (val), emojiUnicodeToId (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), selectSelectedTabName (val), u55 (val)
    -- upvalues: FFlagExpChatBlockExpressionTrayFromRBXWhisper (val), TextChatService (val)
    -- types: a1: table
    local u2 = useStore()
    local u9 = SignalsReact.useSignalState(GetMessagesStore(false).getCanLocalUserChat)
    local textChannel = a1.textChannel
    local onSendChat = a1.onSendChat
    local onSendGlobalChat = a1.onSendGlobalChat
    local closePresetTray = a1.closePresetTray

    return React.useCallback(
        function(a1)
            -- Line: 65
            -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval), GetPresetChatStore (upval)
            -- upvalues: emojiUnicodeToId (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: selectSelectedTabName (upval), u2 (val), u9 (val), u55 (upval), onSendGlobalChat (val)
            -- upvalues: onSendChat (val), FFlagExpChatBlockExpressionTrayFromRBXWhisper (upval), textChannel (val)
            -- upvalues: TextChatService (upval), closePresetTray (val)
            -- types: a1: string
            local v1

            if FFlagExpChatPresetTrayDismissAnalytics then
                v1 = GetPresetChatStore(false)

                if v1.getIsTrayOpen(false) then
                    v1.incrementPresetClickCount(emojiUnicodeToId(a1))
                end
            end

            v1 = GetFFlagTextChatEnableUniverseChatTabs()
                and selectSelectedTabName(u2:getState()) == "RBXGlobal"

            if not u9 then
                u55:debug("Emoji activated but the local user can't chat; skipping send.")
            else
                local RBXGeneral, v2

                if not v1 then
                    if not onSendChat then
                        u55:warning("Emoji activated but no chat send callback was provided; skipping send.")
                    elseif not FFlagExpChatBlockExpressionTrayFromRBXWhisper
                        or not textChannel
                        or not string.find(textChannel.Name, "^RBXWhisper") then
                        onSendChat(a1)
                    else
                        RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
                        v2 = if not RBXGeneral then
                            nil
                        else
                            if not RBXGeneral:IsA("TextChannel") then nil else RBXGeneral

                        if not v2 then
                            u55:warning("Emoji activated on a whisper channel but there is no RBXGeneral; skipping send.")
                        else
                            onSendChat(a1, nil, nil, v2)
                        end
                    end
                elseif onSendGlobalChat then
                    onSendGlobalChat(a1)
                elseif not onSendChat then
                    u55:warning("Emoji activated but no chat send callback was provided; skipping send.")
                elseif not FFlagExpChatBlockExpressionTrayFromRBXWhisper
                    or not textChannel
                    or not string.find(textChannel.Name, "^RBXWhisper") then
                    onSendChat(a1)
                else
                    RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
                    v2 = if not RBXGeneral then
                        nil
                    else
                        if not RBXGeneral:IsA("TextChannel") then nil else RBXGeneral

                    if not v2 then
                        u55:warning("Emoji activated on a whisper channel but there is no RBXGeneral; skipping send.")
                    else
                        onSendChat(a1, nil, nil, v2)
                    end
                end
            end

            closePresetTray()
        end,
        {
            u2,
            u9,
            FFlagExpChatBlockExpressionTrayFromRBXWhisper and textChannel or false,
            onSendChat or false,
            onSendGlobalChat or false,
            closePresetTray,
        }
    )
end