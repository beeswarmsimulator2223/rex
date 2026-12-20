-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.ExpChatMessageHelpers
-- Decompile time: 4.43 ms

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local CorePackages = game:GetService("CorePackages")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableGlobalChatAbuseReporting = SharedFlags.FFlagEnableGlobalChatAbuseReporting
local FFlagAbuseReportAttributedRBXSystemMessages = SharedFlags.FFlagAbuseReportAttributedRBXSystemMessages
local u22 = {CHANNEL_GENERAL = "RBXGeneral", CHANNEL_GLOBAL = "RBXGlobal"}

function u22.areChannelTabsEnabled() -- Line: 28; upvalues: TextChatService (val)
    local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
    local Enabled = false

    if ChannelTabsConfiguration ~= nil then
        Enabled = ChannelTabsConfiguration.Enabled
    end

    return Enabled
end

function u22.localizeString(a1, a2) -- Line: 37; types: a2: string
    if not a1 then
        return a2
    end

    local success, err = pcall(a1.TranslateGameText, a1, game, a2)

    if success and type(err) == "string" then
        return err
    end

    return a2
end

function u22.isSystemMessage(a1) -- Line: 47; upvalues: FFlagAbuseReportAttributedRBXSystemMessages (val)
    if not FFlagAbuseReportAttributedRBXSystemMessages
        and a1.textChannel
        and a1.textChannel.Name == "RBXSystem" then
        return true
    end

    if a1.userId and a1.userId ~= "0" then
        return false
    end

    return true
end

function u22.formatChannelLabel(a1, a2)
    -- Line: 62
    -- upvalues: Players (val), FFlagEnableGlobalChatAbuseReporting (val)
    -- types: a1: string, a2: userdata?
    if string.find(a1, "RBXGeneral") then
        return "General"
    end

    if string.find(a1, "^RBXTeam") then
        return "Team"
    end

    if not string.find(a1, "^RBXWhisper") then
        if FFlagEnableGlobalChatAbuseReporting and a1 == "RBXGlobal" then
            return "Global"
        end

        return a1
    end

    if a2 and Players.LocalPlayer then
        local PlayerByUserId

        for i, v in ipairs(a2:GetChildren()) do
            if v:IsA("TextSource") then
                PlayerByUserId = Players:GetPlayerByUserId(v.UserId)

                if PlayerByUserId and PlayerByUserId ~= Players.LocalPlayer then
                    return PlayerByUserId.DisplayName
                end
            end
        end
    end

    return "Whisper"
end

function u22.formatMessageLabel(a1) -- Line: 86
    local v1 = a1.prefixText or ""
    local v2 = a1.text or ""

    if #v1 > 0 then
        return v1 .. " " .. v2
    end

    return v2
end

function u22.getMessageUsername(a1) -- Line: 92; upvalues: Players (val)
    local v1 = tonumber(a1.userId)

    if v1 and v1 ~= 0 then
        local PlayerByUserId = Players:GetPlayerByUserId(v1)

        if PlayerByUserId then
            return PlayerByUserId.Name
        end
    end

    local textChatMessageInstance = a1.textChatMessageInstance

    if textChatMessageInstance then
        local TextSource = textChatMessageInstance.TextSource

        if TextSource and TextSource.Username and #TextSource.Username > 0 then
            return TextSource.Username
        end
    end

    return nil
end

function u22.collectItems(a1, a2) -- Line: 120; upvalues: u22 (val)
    local v1
    local v2 = {}

    for i, v in ipairs(a2) do
        v1 = a1[v]

        if v1 and not u22.isSystemMessage(v1) then
            table.insert(
                v2,
                {
                    id = v1.messageId,
                    label = u22.formatMessageLabel(v1),
                    meta = {
                        textChannel = v1.textChannel,
                        userId = tostring(v1.userId),
                        presetId = v1.presetId,
                        presetChatVersion = v1.presetChatVersion,
                        username = u22.getMessageUsername(v1),
                    },
                }
            )
        end
    end

    return v2
end

function u22.annotateWhisperItems(a1, a2, a3) -- Line: 144; types: a1: table, a3: string
    local v1

    for i, v in ipairs(a1) do
        v1 = a2[v.id]

        if v1
            and v1.textChannel
            and typeof(v1.textChannel.Name) == "string"
            and string.sub(v1.textChannel.Name, 1, 10) == "RBXWhisper" then
            v.label = string.format("[%s] %s", a3, v.label)
        end
    end
end

return u22