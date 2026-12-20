-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowAnalytics
-- Decompile time: 12.37 ms

local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("TextChannelWindow").Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LoggingProtocol = require(Parent.LoggingProtocol)
local u17 = {}

function u17.getChannelCategory(a1) -- Line: 12; types: a1: string?
    if a1 and a1 ~= "" then
        if a1:match("^RBXGeneral") then
            return "general"
        end

        if a1:match("^RBXTeam") then
            return "team"
        end

        if a1:match("^RBXWhisper") then
            return "whisper"
        end

        if a1:match("^RBXSystem") then
            return "system"
        end

        return "custom"
    end

    return "none"
end

function u17.getEnableProtectedChat() -- Line: 34; upvalues: TextChatService (val)
    if game:GetEngineFeature("TextChatServiceProtectedChatEnabled") then
        return TextChatService:IsProtectedChatEnabled()
    end

    return false
end

local u26 = SocialLuaAnalytics.Telemetry.createEmitter({
    shouldUseTelemetryService = true,
    telemetryImpl = LoggingProtocol.default,
    defaultTelemetryConfig = {
        throttlingThousandths = 10000,
        links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4918804707",
    },
    getSharedInfo = function() -- Line: 49; upvalues: u17 (val)
        return {enableProtectedChat = u17.getEnableProtectedChat()}
    end,
})

local function passthroughCounterBackend() -- Line: 63
    return {
        type = "RobloxTelemetryCounter",
        format = function(a1, a2) -- Line: 69; types: a1: table, a2: table
            local v1 = table.clone(a1)
            v1.enable_protected_chat = tostring(a2.enableProtectedChat)

            return v1
        end,
    }
end

u17.Counters = {
    Mount = SocialLuaAnalytics.Telemetry.new({
        name = "TextChannelWindowMount",
        description = "Mount outcome per occurrence. result = success | failed | deferred.",
        lastUpdated = {26, 7, 7},
        backendsList = {
            {
                type = "RobloxTelemetryCounter",
                format = function(a1, a2) -- Line: 69; types: a1: table, a2: table
                    local v1 = table.clone(a1)
                    v1.enable_protected_chat = tostring(a2.enableProtectedChat)

                    return v1
                end,
            },
        },
        throttlingThousandths = game:DefineFastInt("TCWMountCountThrottlePerMyriad", 10000),
    }),
    Send = SocialLuaAnalytics.Telemetry.new({
        name = "TextChannelWindowSend",
        description = "Send outcome per occurrence. result = success | failure.",
        lastUpdated = {26, 7, 7},
        backendsList = {
            {
                type = "RobloxTelemetryCounter",
                format = function(a1, a2) -- Line: 69; types: a1: table, a2: table
                    local v1 = table.clone(a1)
                    v1.enable_protected_chat = tostring(a2.enableProtectedChat)

                    return v1
                end,
            },
        },
        throttlingThousandths = game:DefineFastInt("TCWSendCountThrottlePerMyriad", 10000),
    }),
    MessageReceived = SocialLuaAnalytics.Telemetry.new({
        name = "TextChannelWindowMessageReceived",
        description = "Receive outcome by TextChatMessage.Status.",
        lastUpdated = {26, 7, 7},
        backendsList = {
            {
                type = "RobloxTelemetryCounter",
                format = function(a1, a2) -- Line: 69; types: a1: table, a2: table
                    local v1 = table.clone(a1)
                    v1.enable_protected_chat = tostring(a2.enableProtectedChat)

                    return v1
                end,
            },
        },
        throttlingThousandths = game:DefineFastInt("TCWMessageReceivedCountThrottlePerMyriad", 1000),
    }),
}

function u17.emit(a1, a2) -- Line: 109; upvalues: u26 (val)
    u26.emit(a1, a2)
end

local u86 = game:DefineFastFlag("TextChannelWindowEventStreamEnabled", false)
local u92 = game:DefineFastFlag("TextChannelWindowMessageRenderedEnabled", false)
local u98 = game:DefineFastInt("TextChannelWindowMessageRenderedPermyriad", 0)

function u17.getFFlagExpChatTelemetryEnabled() -- Line: 119; upvalues: u86 (val)
    return u86 and game:GetEngineFeature("ExpChatTelemetryEventTrigger")
end

function u17.getFFlagExpChatUseUpdatedMessageRendered() -- Line: 123; upvalues: u92 (val)
    return u92 and game:GetEngineFeature("ExpChatAddMessageRenderedSurfaceFields")
end

function u17.shouldSendMessageRenderedTelemetry() -- Line: 128; upvalues: u98 (val)
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if not LocalPlayer then
        return false
    end

    return LocalPlayer.UserId % 10000 < u98
end

u17.FIntTextChannelWindowScrollThrottleMs = game:DefineFastInt("TextChannelWindowScrollThrottleMs", 400)

local function throttle(a1, a2) -- Line: 143; types: a1: function, a2: function
    local u2 = nil
    return function() -- Line: 145; upvalues: u2 (ref), a1 (val), a2 (val)
        if u2 then
            return
        end

        a1()

        u2 = task.delay(
            a2() / 1000,
            function() -- Line: 150; upvalues: u2 (upval)
                u2 = nil
            end
        )
    end
end

function u17.createOnScrollCallback(a1) -- Line: 158; upvalues: u17 (val), TextChatService (val); types: a1: string?
    if not u17.getFFlagExpChatTelemetryEnabled() then
        return nil
    end

    local function u5() -- Line: 162; upvalues: TextChatService (upval), a1 (val)
        TextChatService:SendExpChatWindowScroll("text_channel_window", a1 or "")
    end

    local function u6() -- Line: 164; upvalues: u17 (upval)
        return u17.FIntTextChannelWindowScrollThrottleMs
    end

    local u7 = nil

    return function() -- Line: 145; upvalues: u7 (ref), u5 (val), u6 (val)
        if u7 then
            return
        end

        u5()

        u7 = task.delay(
            u6() / 1000,
            function() -- Line: 150; upvalues: u7 (upval)
                u7 = nil
            end
        )
    end
end

return u17