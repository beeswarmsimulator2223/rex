-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Message
-- Decompile time: 7.41 ms

local Parent = script.Parent.Parent
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)

require(script.Parent.PlayerRoles.IdentityRoleTypes)

local HttpService = game:GetService("HttpService")
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local getTextAndTranslation = require(script.Parent.getTextAndTranslation)
local FFlagExpChatTCWMessageList = require(script.Parent.Flags.FFlagExpChatTCWMessageList)
local FFlagExpChatMessageListFinishIntervals = ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals
local getPlayerRoles = require(script.Parent.PlayerRoles.getPlayerRoles)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local FFlagDebugExpChatTextChannelWindowStressPlayerRoles = require(script.Parent.Flags.FFlagDebugExpChatTextChannelWindowStressPlayerRoles)
local FFlagDebugExpChatTextChannelWindowReferencePlayerRoles = require(script.Parent.Flags.FFlagDebugExpChatTextChannelWindowReferencePlayerRoles)
local PlayerRolesStressTest = require(script.Parent.PlayerRoles.PlayerRolesStressTest)

local function isRobloxSystemMetadata(a1) -- Line: 82; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = string.sub(a1, 1, 7) == "Roblox."
    end

    return v1
end

local function createUserMessage(a1)
    -- Line: 132
    -- upvalues: FFlagExpChatTextChannelWindowPlayerRoles (val)
    -- types: a1: table
    return {
        messageType = "user",
        messageId = a1.messageId,
        senderUserId = a1.senderUserId,
        content = a1.content,
        prefixText = a1.prefixText,
        timestamp = a1.timestamp,
        isOutgoing = a1.isOutgoing,
        status = a1.status,
        wasRewritten = a1.wasRewritten,
        originalText = a1.originalText,
        translation = a1.translation,
        textChatMessageInstance = a1.textChatMessageInstance,
        presetId = a1.presetId,
        roles = if not FFlagExpChatTextChannelWindowPlayerRoles then nil else a1.roles,
    }
end

return {
    markHistorical = function(a1) -- Line: 196
        local v1 = table.clone(a1)
        v1.isHistorical = true

        return v1
    end,
    createSystemMessage = function(a1, a2) -- Line: 57; upvalues: HttpService (val); types: a1: string, a2: string?
        return {
            messageType = "system-roblox",
            messageId = a2 or HttpService:GenerateGUID(false),
            content = a1,
            timestamp = DateTime.now(),
        }
    end,
    createExperienceSystemMessage = function(a1, a2, a3) -- Line: 66; upvalues: HttpService (val); types: a1: string, a2: string?, a3: string?
        return {
            messageType = "system-experience",
            messageId = a2 or HttpService:GenerateGUID(false),
            content = a1,
            iconName = a3,
            timestamp = DateTime.now(),
        }
    end,
    createSystemMessageFromTextChatMessage = function(a1)
        -- Line: 88
        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), FFlagExpChatTCWMessageList (val)
        -- upvalues: FFlagExpChatMessageListFinishIntervals (val)
        -- types: a1: userdata
        local TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            a1.Text
        else
            a1.TextInternal

        if FFlagExpChatTCWMessageList and FFlagExpChatMessageListFinishIntervals then
            local Metadata = a1.Metadata
            local v1 = false

            if Metadata ~= nil then
                v1 = string.sub(Metadata, 1, 7) == "Roblox."
            end

            if not v1 then
                return {
                    messageType = "system-experience",
                    messageId = a1.MessageId,
                    content = TextInternal,
                    timestamp = a1.Timestamp,
                    textChatMessageInstance = a1,
                }
            end
        end

        return {
            messageType = "system-roblox",
            messageId = a1.MessageId,
            content = TextInternal,
            timestamp = a1.Timestamp,
            textChatMessageInstance = a1,
        }
    end,
    createUserMessage = createUserMessage,
    createUserMessageFromTextChatMessage = function(a1, a2)
        -- Line: 151
        -- upvalues: getTextAndTranslation (val), FFlagExpChatTextChannelWindowPlayerRoles (val), getPlayerRoles (val)
        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val)
        -- upvalues: FFlagDebugExpChatTextChannelWindowReferencePlayerRoles (val), PlayerRolesStressTest (val)
        -- upvalues: FFlagDebugExpChatTextChannelWindowStressPlayerRoles (val), createUserMessage (val)
        -- types: a1: userdata, a2: string
        local TextSource = a1.TextSource
        local v1, v2 = getTextAndTranslation(a1)
        local v3 = nil

        if FFlagExpChatTextChannelWindowPlayerRoles then
            local v4 = getPlayerRoles(a1)
            v3 = if not (#v4 > 0) then nil else v4
        end

        local PrefixTextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            a1.PrefixText
        else
            a1.PrefixTextInternal
        local v5 = tostring(TextSource.UserId) == a2

        if not FFlagExpChatTextChannelWindowPlayerRoles
            or not FFlagDebugExpChatTextChannelWindowReferencePlayerRoles then
            if FFlagExpChatTextChannelWindowPlayerRoles
                and FFlagDebugExpChatTextChannelWindowStressPlayerRoles
                and v5 then
                PrefixTextInternal = PlayerRolesStressTest.formatPrefix(PrefixTextInternal)
                v3 = PlayerRolesStressTest.getRoles()
            end
        elseif v5 then
            v3 = PlayerRolesStressTest.getReferenceRoles()
        elseif FFlagExpChatTextChannelWindowPlayerRoles
            and FFlagDebugExpChatTextChannelWindowStressPlayerRoles
            and v5 then
            PrefixTextInternal = PlayerRolesStressTest.formatPrefix(PrefixTextInternal)
            v3 = PlayerRolesStressTest.getRoles()
        end

        return (createUserMessage({
            messageId = a1.MessageId,
            senderUserId = tostring(TextSource.UserId),
            prefixText = PrefixTextInternal,
            content = v1,
            translation = v2,
            wasRewritten = if not a1.WasRewritten then nil else true,
            originalText = if not a1.WasRewritten then nil else a1.OriginalText,
            timestamp = a1.Timestamp,
            isOutgoing = v5,
            textChatMessageInstance = a1,
            presetId = if not game:GetEngineFeature("TextChatPresetsEnabled") then nil else a1.PresetId,
            roles = v3,
        }))
    end,
}