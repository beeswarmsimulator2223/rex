-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.PlayWithRewardTelemetry
-- Decompile time: 7.18 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("PlayWithRewardComponent")).Parent
local FFlagSduiPlayWithRewardRefactor = require(Parent.SharedFlags).FFlagSduiPlayWithRewardRefactor
local u15 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u18 = {Enum.TelemetryStandardizedField.AddOsInfo}
local u20 = {
    eventName = "PlayWithRewardAdRequested",
    description = "        This is fired when a Play with Reward ad is requested.\n    ",
    backends = {"EventIngest", "Points"},
}
u20.throttlingPercentage = game:DefineFastInt("PlayWithRewardAdRequestedTelemetryThrottleHundredthsPercent", 0)
u20.lastUpdated = {26, 9, 28}
local u34 = {
    eventName = "PlayWithRewardAdReceived",
    description = "        This is fired when a Play with Reward ad is received.\n    ",
    backends = {"EventIngest", "Points"},
}
u34.throttlingPercentage = game:DefineFastInt("PlayWithRewardAdReceivedTelemetryThrottleHundredthsPercent", 0)
u34.lastUpdated = {26, 9, 30}
local u48 = {
    eventName = "PlayWithRewardBannerShown",
    description = "        This is fired when a Play with Reward banner is shown on an EDP.\n    ",
    backends = {"EventIngest", "Points"},
}
u48.throttlingPercentage = game:DefineFastInt("PlayWithRewardBannerShownTelemetryThrottleHundredthsPercent", 0)
u48.lastUpdated = {26, 4, 27}
local u62 = {
    eventName = "PlayWithRewardButtonClicked",
    description = "        This is fired when a Play with Reward button is clicked on an EDP.\n    ",
    backends = {"EventIngest", "Points"},
}
u62.throttlingPercentage = game:DefineFastInt("PlayWithRewardButtonClickedTelemetryThrottleHundredthsPercent", 0)
u62.lastUpdated = {25, 9, 24}
local u76 = {
    eventName = "PlayWithRewardAdPlaybackAttempted",
    description = "        This is fired when a Play with Reward ad starts playing.\n    ",
    backends = {"EventIngest", "Points"},
}
u76.throttlingPercentage = game:DefineFastInt("PlayWithRewardAdPlaybackAttemptedTelemetryThrottleHundredthsPercent", 0)
u76.lastUpdated = {25, 9, 24}
local u90 = {
    eventName = "PlayWithRewardAdPlaybackStopped",
    description = "        This is fired when a Play with Reward ad stops playing.\n    ",
    backends = {"EventIngest", "Points"},
}
u90.throttlingPercentage = game:DefineFastInt("PlayWithRewardAdPlaybackStoppedTelemetryThrottleHundredthsPercent", 0)
u90.lastUpdated = {25, 9, 24}
local u104 = {
    eventName = "PlayWithRewardGameJoinInitiated",
    description = "        This is fired when a Play with Reward game join is initiated from an EDP.\n    ",
    backends = {"EventIngest", "Points"},
}
u104.throttlingPercentage = game:DefineFastInt("PlayWithRewardGameJoinInitiatedTelemetryThrottleHundredthsPercent", 0)
u104.lastUpdated = {25, 9, 24}
local u118 = {
    eventName = "PlayWithRewardBlackoutCurtain",
    description = "        This is fired when the Play with Reward blackout curtain state changes (shown or hidden).\n    ",
    backends = {"EventIngest", "Points"},
}
u118.throttlingPercentage = game:DefineFastInt("PlayWithRewardBlackoutCurtainTelemetryThrottleHundredthsPercent", 0)
u118.lastUpdated = {26, 4, 3}
local u132 = {
    eventName = "PlayWithRewardShimmerShown",
    description = "        This is fired when the Play with Reward shimmer is shown.\n    ",
    backends = {"EventIngest", "Points"},
}
u132.throttlingPercentage = game:DefineFastInt("PlayWithRewardShimmerShownTelemetryThrottleHundredthsPercent", 0)
u132.lastUpdated = {26, 4, 28}
local u146 = {
    eventName = "PlayWithRewardCoachmark",
    description = "        This is fired when a Play with Reward coachmark is shown or dismissed on an EDP.\n    ",
    backends = {"EventIngest", "Points"},
}
u146.throttlingPercentage = game:DefineFastInt("PlayWithRewardCoachmarkTelemetryThrottleHundredthsPercent", 0)
u146.lastUpdated = {26, 4, 21}
local u160 = {
    eventName = "PlayWithRewardAdRequestedCounter",
    description = "\t        Counter for PlayWithRewardAdRequested events.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u167 = {
    eventName = "PlayWithRewardAdReceivedCounter",
    description = "\t        Counter for PlayWithRewardAdReceived events with status.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u174 = {
    eventName = "PlayWithRewardBannerShownCounter",
    description = "\t        Counter for PlayWithRewardBannerShown events.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 4, 27},
}
local u181 = {
    eventName = "PlayWithRewardButtonClickedCounter",
    description = "\t        Counter for PlayWithRewardButtonClicked events.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u188 = {
    eventName = "PlayWithRewardAdPlaybackAttemptedCounter",
    description = "\t        Counter for PlayWithRewardAdPlaybackAttempted events.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u195 = {
    eventName = "PlayWithRewardAdPlaybackStoppedCounter",
    description = "\t        Counter for PlayWithRewardAdPlaybackStopped events with status.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u202 = {
    eventName = "PlayWithRewardGameJoinInitiatedCounter",
    description = "\t        Counter for PlayWithRewardGameJoinInitiated events.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 9, 24},
}
local u209 = {
    eventName = "PlayWithRewardCoachmarkCounter",
    description = "\t        Counter for PlayWithRewardCoachmark events, split by action.\n\t    ",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 4, 21},
}
local u216 = {
    eventName = "PlayWithRewardAdReceivedSuccessfully",
    description = "\t        Stats for successful PlayWithRewardAdReceived events.\n\t    ",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {25, 9, 24},
}
local v1 = {}

local function getCoachmarkCustomFields(a1, a2, a3, a4)
    -- Line: 244
    -- types: a1: string, a2: string, a3: string, a4: string
    return {action = a1, playWithRewardFlowId = a2, universeId = a3, productId = a4}
end

function v1.logPlayWithRewardAdRequested(a1, a2, a3)
    -- Line: 253
    -- upvalues: FFlagSduiPlayWithRewardRefactor (val), TelemetryService (val), u20 (val), u15 (val), u160 (val)
    -- upvalues: u18 (val)
    -- types: a1: string, a2: string, a3: string?
    TelemetryService:LogEvent(
        u20,
        {
            standardizedFields = u15,
            customFields = {
                playWithRewardFlowId = a1,
                universeId = a2,
                experimentUiVariant = if not FFlagSduiPlayWithRewardRefactor then nil else a3,
            },
        }
    )

    TelemetryService:LogCounter(
        u160,
        {standardizedFields = u18, customFields = {}},
        1
    )
end

function v1.logPlayWithRewardAdReceived(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 278
    -- upvalues: FFlagSduiPlayWithRewardRefactor (val), TelemetryService (val), u34 (val), u15 (val), u167 (val)
    -- upvalues: u18 (val), u216 (val)
    -- types: a1: string, a2: string, a3: boolean, a4: string?, a5: number, a6: string?, a7: string?
    TelemetryService:LogEvent(
        u34,
        {
            standardizedFields = u15,
            customFields = {
                playWithRewardFlowId = a1,
                universeId = a2,
                isSuccessful = a3,
                adAvailabilityResult = a4,
                fetchLatencyMs = a5,
                productId = a6,
                experimentUiVariant = if not FFlagSduiPlayWithRewardRefactor then nil else a7,
            },
        }
    )

    TelemetryService:LogCounter(
        u167,
        {standardizedFields = u18, customFields = {isSuccessful = a3, adAvailabilityResult = a4}},
        1
    )

    if a3 then
        TelemetryService:LogStat(
            u216,
            {standardizedFields = u18, customFields = {adAvailabilityResult = a4}},
            a5
        )
    end
end

function v1.logPlayWithRewardBannerShown(a1, a2, a3, a4, a5)
    -- Line: 323
    -- upvalues: TelemetryService (val), u48 (val), u15 (val), u174 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string
    TelemetryService:LogEvent(
        u48,
        {
            standardizedFields = u15,
            customFields = {
                playWithRewardFlowId = a1,
                universeId = a2,
                showState = a3,
                productId = a4,
                experimentUiVariant = a5,
            },
        }
    )

    TelemetryService:LogCounter(
        u174,
        {standardizedFields = u18, customFields = {}},
        1
    )
end

function v1.logPlayWithRewardButtonClicked(a1, a2, a3)
    -- Line: 352
    -- upvalues: TelemetryService (val), u62 (val), u15 (val), u181 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string
    TelemetryService:LogEvent(
        u62,
        {
            standardizedFields = u15,
            customFields = {playWithRewardFlowId = a1, universeId = a2, productId = a3},
        }
    )

    TelemetryService:LogCounter(
        u181,
        {standardizedFields = u18, customFields = {}},
        1
    )
end

function v1.logPlayWithRewardAdPlaybackAttempted(a1, a2, a3)
    -- Line: 373
    -- upvalues: TelemetryService (val), u76 (val), u15 (val), u188 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string
    TelemetryService:LogEvent(
        u76,
        {
            standardizedFields = u15,
            customFields = {playWithRewardFlowId = a1, universeId = a2, productId = a3},
        }
    )

    TelemetryService:LogCounter(
        u188,
        {standardizedFields = u18, customFields = {}},
        1
    )
end

function v1.logPlayWithRewardAdPlaybackStopped(a1, a2, a3, a4)
    -- Line: 398
    -- upvalues: TelemetryService (val), u90 (val), u15 (val), u195 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string, a4: string
    TelemetryService:LogEvent(
        u90,
        {
            standardizedFields = u15,
            customFields = {playWithRewardFlowId = a1, universeId = a2, adPlaybackStatus = a3, productId = a4},
        }
    )

    TelemetryService:LogCounter(
        u195,
        {standardizedFields = u18, customFields = {adPlaybackStatus = a3}},
        1
    )
end

function v1.logPlayWithRewardGameJoinInitiated(a1, a2, a3)
    -- Line: 425
    -- upvalues: TelemetryService (val), u104 (val), u15 (val), u202 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string
    TelemetryService:LogEvent(
        u104,
        {
            standardizedFields = u15,
            customFields = {playWithRewardFlowId = a1, universeId = a2, productId = a3},
        }
    )

    TelemetryService:LogCounter(
        u202,
        {standardizedFields = u18, customFields = {}},
        1
    )
end

function v1.logPlayWithRewardBlackoutCurtainAction(a1, a2, a3, a4)
    -- Line: 450
    -- upvalues: TelemetryService (val), u118 (val), u15 (val)
    -- types: a1: string, a2: string, a3: string, a4: string
    TelemetryService:LogEvent(
        u118,
        {
            standardizedFields = u15,
            customFields = {playWithRewardFlowId = a1, universeId = a2, action = a3, productId = a4},
        }
    )
end

function v1.logPlayWithRewardShimmerShown(a1, a2)
    -- Line: 469
    -- upvalues: TelemetryService (val), u132 (val), u15 (val)
    -- types: a1: string, a2: string
    TelemetryService:LogEvent(
        u132,
        {standardizedFields = u15, customFields = {playWithRewardFlowId = a1, universeId = a2}}
    )
end

function v1.logPlayWithRewardCoachmark(a1, a2, a3, a4)
    -- Line: 481
    -- upvalues: TelemetryService (val), u146 (val), u15 (val), u209 (val), u18 (val)
    -- types: a1: string, a2: string, a3: string, a4: string
    TelemetryService:LogEvent(
        u146,
        {
            standardizedFields = u15,
            customFields = {action = a1, playWithRewardFlowId = a2, universeId = a3, productId = a4},
        }
    )

    TelemetryService:LogCounter(
        u209,
        {standardizedFields = u18, customFields = {action = a1}},
        1
    )
end

return v1