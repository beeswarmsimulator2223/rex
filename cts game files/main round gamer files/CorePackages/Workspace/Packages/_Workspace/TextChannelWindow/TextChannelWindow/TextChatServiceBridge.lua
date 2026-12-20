-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChatServiceBridge
-- Decompile time: 15.67 ms

local Parent = script:FindFirstAncestor("TextChannelWindow").Parent
local SharedFlags = require(Parent.SharedFlags)
local Message = require(script.Parent.Message)
local TextChannelWindowAnalytics = require(script.Parent.TextChannelWindowAnalytics)
local TextChannelWindowPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.TextChannelWindowPerfTracker
local TextChatServiceIntegration = require(script.Parent.TextChatServiceIntegration)

require(script.Parent.createChannelMessagesStore)

local isTextSourceMuted = require(script.Parent.isTextSourceMuted)
local connectHistoryReplay = require(script.Parent.connectHistoryReplay)
local FFlagExpChatTextChannelWindowHistoryReplay = require(script.Parent.Flags.FFlagExpChatTextChannelWindowHistoryReplay)
local FFlagExpChatTextChannelWindowChannelSystemMessages = require(script.Parent.Flags.FFlagExpChatTextChannelWindowChannelSystemMessages)
local getFFlagExpChatProtectedChatInternalAPIs = SharedFlags.getFFlagExpChatProtectedChatInternalAPIs
local getFFlagExpChatUseChatMuteStore = require(script.Parent.getFFlagExpChatUseChatMuteStore)

local function getMessageStatus(a1) -- Line: 32; types: a1: userdata
    local Status = a1.Status

    if Status == Enum.TextChatMessageStatus.Success then
        return "success"
    end

    if Status == Enum.TextChatMessageStatus.TextFilterFailed then
        return "filter_failed"
    end

    if Status == Enum.TextChatMessageStatus.Floodchecked then
        return "floodchecked"
    end

    if Status == Enum.TextChatMessageStatus.InvalidPrivacySettings then
        return "invalid_privacy_settings"
    end

    if Status == Enum.TextChatMessageStatus.InvalidTextChannelPermissions then
        return "invalid_permissions"
    end

    if Status == Enum.TextChatMessageStatus.MessageTooLong then
        return "message_too_long"
    end

    if Status == Enum.TextChatMessageStatus.ModerationTimeout then
        return "moderation_timeout"
    end

    return "unknown"
end

return function(a1, a2, a3, a4)
    -- Line: 60
    -- upvalues: FFlagExpChatTextChannelWindowChannelSystemMessages (val), getFFlagExpChatUseChatMuteStore (val)
    -- upvalues: isTextSourceMuted (val), TextChatServiceIntegration (val), TextChannelWindowPerfTracker (val)
    -- upvalues: TextChannelWindowAnalytics (val), getMessageStatus (val)
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), FFlagExpChatTextChannelWindowHistoryReplay (val)
    -- upvalues: connectHistoryReplay (val), Message (val)
    -- types: a1: userdata, a2: string, a4: table?
    local u4 = {}

    local function connectChannel(a1)
        -- Line: 68
        -- upvalues: u4 (val), FFlagExpChatTextChannelWindowChannelSystemMessages (upval)
        -- upvalues: getFFlagExpChatUseChatMuteStore (upval), isTextSourceMuted (upval)
        -- upvalues: TextChatServiceIntegration (upval), a2 (val), a3 (val), TextChannelWindowPerfTracker (upval)
        -- upvalues: TextChannelWindowAnalytics (upval), getMessageStatus (upval)
        -- types: a1: userdata
        if u4[a1] then
            return
        end

        local u5 = a1.Name == "RBXSystem"
        local u13 = {
            (a1.MessageReceived:Connect(function(a1_2)
                -- Line: 74
                -- upvalues: FFlagExpChatTextChannelWindowChannelSystemMessages (upval), u5 (val)
                -- upvalues: getFFlagExpChatUseChatMuteStore (upval), isTextSourceMuted (upval)
                -- upvalues: TextChatServiceIntegration (upval), a2 (upval), a3 (upval), a1 (val)
                -- upvalues: TextChannelWindowPerfTracker (upval), TextChannelWindowAnalytics (upval)
                -- upvalues: getMessageStatus (upval)
                if not FFlagExpChatTextChannelWindowChannelSystemMessages
                    and not a1_2.TextSource
                    and not u5 then
                    return
                end

                if getFFlagExpChatUseChatMuteStore()
                    and a1_2.TextSource
                    and isTextSourceMuted(a1_2.TextSource) then
                    return
                end

                local v1 = TextChatServiceIntegration.mapTextChatMessage(a1_2, a2)

                if v1.content ~= "" then
                    a3.upsertMessage(a1, v1)
                else
                    a3.removeMessage(a1, v1.messageId)
                end

                if a1_2.TextSource and (tostring(a1_2.TextSource.UserId)) ~= a2 then
                    TextChannelWindowPerfTracker.startReceiveInterval(a1_2.MessageId, a1.Name)
                end

                TextChannelWindowAnalytics.emit(
                    TextChannelWindowAnalytics.Counters.MessageReceived,
                    {
                        status = getMessageStatus(a1_2),
                        target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(a1.Name),
                    }
                )
            end)),
        }
        u4[a1] = u13

        table.insert(
            u13,
            (a1.Destroying:Connect(function() -- Line: 105; upvalues: u13 (val), u4 (upval), a1 (val)
                for i, j in u13 do
                    j:Disconnect()
                end

                u4[a1] = nil
            end))
        )

        a1.ChildRemoved:Connect(function(a1_2) -- Line: 112; upvalues: a2 (upval), a3 (upval), a1 (val)
            if a1_2:IsA("TextSource") and (tostring(a1_2.UserId)) == a2 then
                a3.clearChannel(a1)
            end
        end)
    end

    a1.SendingMessage:Connect(function(a1)
        -- Line: 119
        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), TextChannelWindowPerfTracker (upval)
        -- upvalues: TextChatServiceIntegration (upval), a2 (val), a3 (val)
        if not a1.TextSource then
            return
        end

        local TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            a1.Text
        else
            a1.TextInternal

        if TextInternal == "" then
            return
        end

        local TextChannel = a1.TextChannel

        if not TextChannel then
            return
        end

        TextChannelWindowPerfTracker.startSendInterval(a1.MessageId, TextChannel.Name)
        a3.insertIfAbsent(TextChannel, (TextChatServiceIntegration.mapSendingMessage(a1, a2)))
    end)

    for i, j in a1:GetDescendants() do
        if j:IsA("TextChannel") then
            connectChannel(j)
        end
    end

    a1.DescendantAdded:Connect(function(a1) -- Line: 144; upvalues: connectChannel (val)
        if a1:IsA("TextChannel") then
            connectChannel(a1)
        end
    end)

    a1.DescendantRemoving:Connect(function(a1) -- Line: 149; upvalues: a3 (val)
        if a1:IsA("TextChannel") then
            a3.removeChannelEntry(a1)
        end
    end)

    if FFlagExpChatTextChannelWindowHistoryReplay then
        local function startHistoryReplay()
            -- Line: 157
            -- upvalues: connectHistoryReplay (upval), getFFlagExpChatUseChatMuteStore (upval)
            -- upvalues: isTextSourceMuted (upval), TextChatServiceIntegration (upval), a2 (val), Message (upval)
            -- upvalues: a3 (val), a1 (val), a4 (val)
            local v1 = connectHistoryReplay
            local v2 = {service = a1, defer = if not a4 then nil else a4.defer}

            v1(
                function(a1)
                    -- Line: 158
                    -- upvalues: getFFlagExpChatUseChatMuteStore (upval), isTextSourceMuted (upval)
                    -- upvalues: TextChatServiceIntegration (upval), a2 (upval), Message (upval), a3 (upval)
                    local TextChannel, TextSource, v1, v2
                    local v3 = {}
                    local v4 = nil
                    local v5 = nil

                    for i, j in a1, v4, v5 do
                        TextChannel = j.TextChannel
                        TextSource = j.TextSource

                        if TextChannel and TextSource then
                            if not getFFlagExpChatUseChatMuteStore() or not isTextSourceMuted(TextSource) then
                                v2 = TextChatServiceIntegration.mapTextChatMessage(j, a2)

                                if v2.content ~= "" then
                                    v1 = v3[TextChannel] or {}
                                    v3[TextChannel] = v1

                                    table.insert(v1, (Message.markHistorical(v2)))
                                end
                            end
                        end
                    end

                    for k, n in v3 do
                        a3.insertHistorical(k, n)
                    end
                end,
                v2
            )
        end

        if a4 and a4.whenCanChat then
            a4.whenCanChat(startHistoryReplay)
            return
        end

        startHistoryReplay()
    end
end