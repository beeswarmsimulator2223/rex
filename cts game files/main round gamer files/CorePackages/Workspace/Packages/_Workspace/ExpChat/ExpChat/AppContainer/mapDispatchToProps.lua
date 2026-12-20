-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppContainer.mapDispatchToProps
-- Decompile time: 18.32 ms

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local runGlobalChatCommand = require(ExpChat.runGlobalChatCommand)
local runVirtualChatCommand = require(ExpChat.runVirtualChatCommand)
local Parent = ExpChat.Parent
local Promise = require(Parent.Promise)
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local Analytics = ExpChatShared.Analytics
local Logger = require(script.Parent.Logger)
local Config = require(ExpChat.Config)
local DictationAnalytics = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationAnalytics)
local computeEditDistance = require(ExpChat.ChatInput.UI.ChatInputBar.Dictation.computeEditDistance)

local function truncateToCharLimit(a1) -- Line: 28; upvalues: Config (val); types: a1: string
    if Config.MessageCharacterLimit < #a1 then
        return (string.sub(a1, 1, Config.MessageCharacterLimit)), true
    end

    return a1, false
end

local Commands = ExpChatShared.Commands
local GlobalCommands = ExpChatShared.GlobalCommands
local autoCastCommand = ExpChatShared.Commands.autoCastCommand
local RBXWhisperCommand = ExpChatShared.Commands.Whisper.RBXWhisperCommand
local ChatInputBarResetTargetChannel = ExpChatShared.Actions.ChatInputBarResetTargetChannel
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatFixBackspaceNilTargetChannel = ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel
local FFlagExpChatDictatedSpeechEnabled = require(ExpChat.Flags.FFlagExpChatDictatedSpeechEnabled)
local u87 = game:DefineFastFlag("ExpChatUseVirtualCommandRunner", false)
local getFFlagExpChatProtectedChatInternalAPIs = SharedFlags.getFFlagExpChatProtectedChatInternalAPIs
local FFlagExpChatDictation = SharedFlags.FFlagExpChatDictation
local FFlagExpChatDictationGrafanaMetrics = require(ExpChat.Flags.FFlagExpChatDictationGrafanaMetrics)

return function(a1)
    -- Line: 52
    -- upvalues: Players (val), autoCastCommand (val), RBXWhisperCommand (val), Promise (val), Logger (val)
    -- upvalues: GetMessagesStore (val), Analytics (val), ChatInputBarResetTargetChannel (val)
    -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (val), GetTransparencyStore (val), runVirtualChatCommand (val)
    -- upvalues: Commands (val), TextChatService (val), FFlagExpChatDictatedSpeechEnabled (val)
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), List (val), Config (val), FFlagExpChatDictation (val)
    -- upvalues: DictationAnalytics (val), computeEditDistance (val), FFlagExpChatDictationGrafanaMetrics (val)
    -- upvalues: u87 (val), GlobalCommands (val), runGlobalChatCommand (val)
    return {
        activateWhisperMode = function(a1)
            -- Line: 54
            -- upvalues: Players (upval), autoCastCommand (upval), RBXWhisperCommand (upval), Promise (upval)
            -- upvalues: Logger (upval)
            -- types: a1: number
            local PlayerByUserId = Players:GetPlayerByUserId(a1)
            local LocalPlayer = Players.LocalPlayer

            if not PlayerByUserId or PlayerByUserId == LocalPlayer then
                return
            end

            assert(LocalPlayer, "Players.LocalPlayer should be non-nil")

            local v1 = {
                autoCastCommand(RBXWhisperCommand, LocalPlayer.UserId, "/w @" .. PlayerByUserId.Name),
            }
            ;(Promise.any(v1)):catch(function(a1) -- Line: 70; upvalues: Logger (upval)
                Logger:debug("Could not send autoCastCommand. Error: {}", a1)
            end)
        end,
        onToggleTranslation = function(a1) -- Line: 75; upvalues: GetMessagesStore (upval); types: a1: boolean
            GetMessagesStore(false).toggleGlobalTranslation(a1)
        end,
        onToggleIndividualTranslation = function(a1, a2)
            -- Line: 80
            -- upvalues: Players (upval), Analytics (upval), GetMessagesStore (upval)
            -- types: a1: boolean, a2: string
            local v1 = {
                useTranslation = a1,
                senderUserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId,
                localeId = if not Players.LocalPlayer then nil else Players.LocalPlayer.LocaleId,
            }
            Analytics.FireClientAnalyticsWithEventName("MessageTranslationToggled", v1)
            GetMessagesStore(false).toggleMessageTranslation(a1, a2)
        end,
        resetTargetChannel = function(a1_2)
            -- Line: 93
            -- upvalues: a1 (val), ChatInputBarResetTargetChannel (upval)
            -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (upval)
            -- types: a1_2: boolean?
            a1(ChatInputBarResetTargetChannel(if not FFlagExpChatFixBackspaceNilTargetChannel then nil else a1_2))
        end,
        onHovered = function() -- Line: 101; upvalues: GetTransparencyStore (upval)
            GetTransparencyStore(false).resetAllTransparency()
        end,
        onUnhovered = function() -- Line: 105; upvalues: GetTransparencyStore (upval)
            GetTransparencyStore(false).resetAllTransparency()
        end,
        onSendChat = function(a1, a2, a3, a4)
            -- Line: 109
            -- upvalues: runVirtualChatCommand (upval), Players (upval), Commands (upval), TextChatService (upval)
            -- upvalues: Logger (upval), Promise (upval), FFlagExpChatDictatedSpeechEnabled (upval)
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), List (upval), Config (upval)
            -- upvalues: FFlagExpChatDictation (upval), DictationAnalytics (upval), Analytics (upval)
            -- upvalues: computeEditDistance (upval), FFlagExpChatDictationGrafanaMetrics (upval)
            -- types: a1: string, a2: table?, a3: boolean?, a4: userdata?
            if string.sub(a1, 1, 1) == "/" then
                local v1 = runVirtualChatCommand

                if v1(a1, Players.LocalPlayer and Players.LocalPlayer.UserId or 0, Commands.getVirtualLocalEnabledCommands(), "RBXGeneral") then
                    return
                end
            end

            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            local TargetTextChannel = a4

            if TargetTextChannel == nil and ChatInputBarConfiguration then
                TargetTextChannel = ChatInputBarConfiguration.TargetTextChannel
            end

            Logger:debug("onSendChat: {} to {}", a1, if not TargetTextChannel then "nil" else TargetTextChannel.Name)

            if not TargetTextChannel then
                Logger:warning("TargetTextChannel was nil!")
            else
                Promise.try(function()
                    -- Line: 135
                    -- upvalues: FFlagExpChatDictatedSpeechEnabled (upval), a3 (val), TargetTextChannel (ref), a1 (val)
                    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), List (upval), Players (upval)
                    -- upvalues: Config (upval), FFlagExpChatDictation (upval), a2 (val), DictationAnalytics (upval)
                    -- upvalues: Analytics (upval), computeEditDistance (upval)
                    -- upvalues: FFlagExpChatDictationGrafanaMetrics (upval)
                    if not FFlagExpChatDictatedSpeechEnabled then
                        if not getFFlagExpChatProtectedChatInternalAPIs() then
                            TargetTextChannel:SendAsync(a1)
                        else
                            TargetTextChannel:SendInternalAsync(a1)
                        end
                    elseif a3 then
                        TargetTextChannel:SendDictatedSpeechAsync(a1)
                    elseif not getFFlagExpChatProtectedChatInternalAPIs() then
                        TargetTextChannel:SendAsync(a1)
                    else
                        TargetTextChannel:SendInternalAsync(a1)
                    end

                    local v1 = List.count(
                        TargetTextChannel:GetChildren(),
                        function(a1) -- Line: 144
                            return a1:IsA("TextSource")
                        end
                    )
                    local v2 = {
                        channelName = TargetTextChannel.Name,
                        senderUserId = if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId,
                        numParticipants = v1,
                        isDefaultChannel = if not Config[TargetTextChannel.Name] then "false" else "true",
                    }

                    if FFlagExpChatDictation and a2 then
                        v2[DictationAnalytics.Properties.SttMode] = a2.mode
                        v2[DictationAnalytics.Properties.SttOutcome] = a2.outcome
                    end

                    Analytics.FireClientAnalyticsWithEventName("LuaMessageSent", v2)

                    if FFlagExpChatDictation and a2 then
                        local v3, v4, v5
                        local v6 = a2.textStt or ""
                        local textSent = a2.textSent or a1
                        local v7 = #v6

                        if not (Config.MessageCharacterLimit < v7) then
                            v3 = v6
                            v4 = false
                        else
                            v3 = string.sub(v6, 1, Config.MessageCharacterLimit)
                            v4 = true
                        end

                        local v8 = #textSent

                        if not (Config.MessageCharacterLimit < v8) then
                            v7 = textSent
                            v5 = false
                        else
                            v7 = string.sub(textSent, 1, Config.MessageCharacterLimit)
                            v5 = true
                        end

                        local fire = DictationAnalytics.fire
                        local MessageSent = DictationAnalytics.Events.MessageSent
                        local v9 = {}
                        v9[DictationAnalytics.Properties.SttMode] = a2.mode
                        v9[DictationAnalytics.Properties.SttOutcome] = a2.outcome
                        v9[DictationAnalytics.Properties.FinalCharCount] = #textSent
                        local WasEdited = DictationAnalytics.Properties.WasEdited
                        v9[WasEdited] = v6 ~= textSent
                        v9[DictationAnalytics.Properties.EditDistance] = (computeEditDistance(v6, textSent))
                        v9[DictationAnalytics.Properties.TextStt] = v3
                        v9[DictationAnalytics.Properties.TextSent] = v7
                        v9[DictationAnalytics.Properties.TextSttTruncated] = v4
                        v9[DictationAnalytics.Properties.TextSentTruncated] = v5

                        fire(MessageSent, v9)

                        if FFlagExpChatDictationGrafanaMetrics then
                            DictationAnalytics.reportMessageSentCounter(a2.mode)
                        end
                    end
                end):catch(function(a1) -- Line: 181
                    warn(a1.error)
                end)
            end
        end,
        onSendGlobalChat = function(a1, a2, a3)
            -- Line: 189
            -- upvalues: Players (upval), u87 (upval), runVirtualChatCommand (upval), GlobalCommands (upval)
            -- upvalues: runGlobalChatCommand (upval), Promise (upval), FFlagExpChatDictatedSpeechEnabled (upval)
            -- upvalues: TextChatService (upval)
            -- types: a1: string, a2: table?, a3: boolean?
            if string.sub(a1, 1, 1) == "/" then
                local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or 0

                if if not u87 then
                    runGlobalChatCommand(a1, UserId)
                else
                    runVirtualChatCommand(a1, UserId, GlobalCommands.getGlobalEnabledCommands(), "RBXGlobal") then
                    return
                end
            end

            Promise.try(function()
                -- Line: 207
                -- upvalues: FFlagExpChatDictatedSpeechEnabled (upval), a3 (val), TextChatService (upval), a1 (val)
                if FFlagExpChatDictatedSpeechEnabled and a3 then
                    TextChatService:SendDictatedSpeechUniverseChatAsync(a1)
                    return
                end

                TextChatService:SendUniverseChatMessageAsync(a1, "")
            end):catch(function(a1) -- Line: 213
                warn(a1.error)
            end)
        end,
    }
end