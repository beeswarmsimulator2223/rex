-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Analytics.useGameJoinCardAnalytics
-- Decompile time: 5.08 ms

local Players = game:GetService("Players")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FFlagSocialCarouselBuildPresence = (require(Parent.SharedFlags)).FFlagSocialCarouselBuildPresence
local AgeCheckUpsellOutcome = (require(script.Parent.AnalyticsConstants)).AgeCheckUpsellOutcome
local v1 = game:DefineFastInt("GameJoinCardAnalyticsThrottleHundredthsPercent", 10000)
local u35 = {
    eventName = "buttonClick",
    description = "Game join card button taps (GameJoinCardButtonEvents → buttonClick, ctx gameJoinCard)",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_button_events.proto",
}
u35.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u35.throttlingPercentage = v1
u35.lastUpdated = {2026, 4, 14}
local u43 = {
    eventName = "luaPageLoad",
    description = "Game join card surface shown (GameJoinCardPageLoadedEvent → luaPageLoad, ctx gameJoinCard)",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_page_loaded.proto",
}
u43.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u43.throttlingPercentage = v1
u43.lastUpdated = {2026, 4, 14}
local u51 = {
    eventName = "joinCardAgeCheckUpsellImpression",
    description = "Game join card age-check upsell shown to user (ctx gameJoinCard)",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_age_check_upsell_impression.proto",
}
u51.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u51.throttlingPercentage = v1
u51.lastUpdated = {2026, 5, 19}
local u59 = {
    eventName = "joinCardAgeCheckVerificationOutcome",
    description = "Outcome (success/cancelled/error) of the age-check verification flow opened from the game join card (ctx gameJoinCard)",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_age_check_verification_outcome.proto",
}
u59.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u59.throttlingPercentage = v1
u59.lastUpdated = {2026, 5, 19}
local u67 = {
    eventName = "joinCardCtaLoadTime",
    description = "Game join card carousel tap → CTA settled duration in ms, plus the ctaType rendered and whether playability was served from cache (ctx gameJoinCard)",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_cta_load_time.proto",
}
u67.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u67.throttlingPercentage = v1
u67.lastUpdated = {2026, 5, 19}

local function optionalInt64FromString(a1) -- Line: 80; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return (tonumber(a1))
    end

    return nil
end

local function buildGameJoinCardCommonFields(a1)
    -- Line: 88
    -- upvalues: Players (val), FFlagSocialCarouselBuildPresence (val)
    -- types: a1: table
    local v1
    local v2 = {}
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        v2.uid = LocalPlayer.UserId
    end

    if a1.friendId and a1.friendId ~= "" then
        v1 = tonumber(a1.friendId)

        if v1 then
            v2.cardUserId = v1
        end
    end

    local universeId = a1.universeId
    v1 = if universeId == nil then nil else if universeId ~= "" then tonumber(universeId) else nil

    if v1 then
        v2.universeId = v1
    end

    if a1.absolutePosition ~= nil then
        v2.carouselAbsolutePosition = math.floor(a1.absolutePosition)
    end

    if a1.joinGameCardId and a1.joinGameCardId ~= "" then
        v2.joinGameCardId = a1.joinGameCardId
    end

    if FFlagSocialCarouselBuildPresence and a1.cardType ~= nil then
        v2.cardType = a1.cardType
    end

    return v2
end

return {
    logGameJoinCardButtonEvent = function(a1, a2)
        -- Line: 123
        -- upvalues: buildGameJoinCardCommonFields (val), TelemetryService (val), u35 (val)
        -- types: a1: number, a2: table?
        local v1 = buildGameJoinCardCommonFields(
            a2 or {}
        )
        v1.buttonAction = a1

        TelemetryService:LogEvent(
            u35,
            {
                eventContext = "gameJoinCard",
                customFields = v1,
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            }
        )
    end,
    logGameJoinCardPageLoaded = function(a1)
        -- Line: 134
        -- upvalues: buildGameJoinCardCommonFields (val), TelemetryService (val), u43 (val)
        -- types: a1: table?
        TelemetryService:LogEvent(
            u43,
            {
                eventContext = "gameJoinCard",
                customFields = buildGameJoinCardCommonFields(
                    a1 or {}
                ),
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            }
        )
    end,
    logJoinCardAgeCheckUpsellImpression = function(a1) -- Line: 148; upvalues: TelemetryService (val), u51 (val); types: a1: table
        local v1 = {}
        local universeId = a1.universeId
        local v2 = if universeId == nil then
            nil
        else
            if universeId ~= "" then tonumber(universeId) else nil

        if v2 then
            v1.universeId = v2
        end

        TelemetryService:LogEvent(
            u51,
            {
                eventContext = "gameJoinCard",
                customFields = v1,
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            }
        )
    end,
    logJoinCardAgeCheckVerificationOutcome = function(a1)
        -- Line: 176
        -- upvalues: AgeCheckUpsellOutcome (val), TelemetryService (val), u59 (val)
        -- types: a1: table
        local v1 = {outcome = AgeCheckUpsellOutcome[a1.outcome]}
        local universeId = a1.universeId
        local v2 = if universeId == nil then
            nil
        else
            if universeId ~= "" then tonumber(universeId) else nil

        if v2 then
            v1.universeId = v2
        end

        TelemetryService:LogEvent(
            u59,
            {
                eventContext = "gameJoinCard",
                customFields = v1,
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            }
        )
    end,
    logJoinCardCtaLoadTime = function(a1) -- Line: 199; upvalues: TelemetryService (val), u67 (val); types: a1: table
        TelemetryService:LogEvent(
            u67,
            {
                eventContext = "gameJoinCard",
                customFields = {
                    durationMs = math.max(0, (math.floor(a1.durationMs))),
                    ctaType = a1.ctaType,
                    wasCached = a1.wasCached,
                },
                standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            }
        )
    end,
}