-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Analytics.PeopleAnalyticsManager
-- Decompile time: 25.20 ms

local TelemetryService = game:GetService("TelemetryService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PeopleService = script:FindFirstAncestor("PeopleService")
local Parent = PeopleService.Parent
local GameInvite = require(Parent.GameInvite)
local Flags = require(PeopleService.Flags)
local Constants = require(PeopleService.Constants)
local GetFIntInspectButtonThrottleHundredthsPercent = Flags.GetFIntInspectButtonThrottleHundredthsPercent
local GetFIntGameInviteEntryPointThrottleHundredthsPercent = Flags.GetFIntGameInviteEntryPointThrottleHundredthsPercent
local GetFIntMuteAllThrottleHundredthsPercent = Flags.GetFIntMuteAllThrottleHundredthsPercent
local GetFIntUnmuteAllThrottleHundredthsPercent = Flags.GetFIntUnmuteAllThrottleHundredthsPercent
local GetFIntMutePlayerThrottleHundredthsPercent = Flags.GetFIntMutePlayerThrottleHundredthsPercent
local GetFIntUnmutePlayerThrottleHundredthsPercent = Flags.GetFIntUnmutePlayerThrottleHundredthsPercent
local GetFIntRequestFriendshipThrottleHundredthsPercent = Flags.GetFIntRequestFriendshipThrottleHundredthsPercent
local GetFIntMuteSelfThrottleHundredthsPercent = Flags.GetFIntMuteSelfThrottleHundredthsPercent
local GetFIntUnmuteSelfThrottleHundredthsPercent = Flags.GetFIntUnmuteSelfThrottleHundredthsPercent
local GetFIntBlockUserButtonClickThrottleHundredthsPercent = Flags.GetFIntBlockUserButtonClickThrottleHundredthsPercent
local GetFIntBlockUserThrottleHundredthsPercent = Flags.GetFIntBlockUserThrottleHundredthsPercent
local GetFIntUnblockUserThrottleHundredthsPercent = Flags.GetFIntUnblockUserThrottleHundredthsPercent
local GetFIntPeoplePageLayoutChangedThrottleHundredthsPercent = Flags.GetFIntPeoplePageLayoutChangedThrottleHundredthsPercent
local GetFIntPersonCardMenuToggledThrottleHundredthsPercent = Flags.GetFIntPersonCardMenuToggledThrottleHundredthsPercent
local GetFFlagAddPeoplePageCardLayout = Flags.GetFFlagAddPeoplePageCardLayout
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = Flags.FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local FFlagVoiceVolumeControlsPerUserPlayerListButton = Flags.FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = Flags.FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent = Flags.FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent
local FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent = Flags.FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent
local FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent = Flags.FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent
local FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent = Flags.FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent
local FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent = Flags.FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent
local FFlagVoiceChatVolumePerUserMuteVolumeSync = Flags.FFlagVoiceChatVolumePerUserMuteVolumeSync
local FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted = Flags.FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted
local VOICE_VOLUME = Constants.VOICE_CHAT.VOICE_VOLUME
local ENTRY_POINT = Constants.ANALYTICS.ENTRY_POINT
local UX_VARIANT = Constants.ANALYTICS.UX_VARIANT
local u57 = {ButtonName = {SettingsHub = "settingsHub"}}
u57.EventName = {
    GameInviteEntryPoint = "inputShareGameEntryPoint",
    InspectButton = "ingame_menu_action",
    MuteAll = "mute_all",
    UnmuteAll = "unmute_all",
    MutePlayer = "mute_player",
    UnmutePlayer = "unmute_player",
    MuteSelf = "mute_self",
    UnmuteSelf = "unmute_self",
    PlayersMenu = "PlayersMenu",
    RequestFriendship = "RequestFriendship",
    BlockUserButtonClick = "blockUserButtonClick",
    BlockUser = "blockUser",
    UnblockUser = "unblockUser",
    PeoplePageLayoutChanged = "people_page_layout_changed",
    PersonCardMenuToggled = "person_card_menu_toggled",
    PerUserVoiceVolumeChanged = "PerUserVoiceVolumeChanged",
    PerUserVoiceVolumeSession = "PerUserVoiceVolumeSession",
    PerUserVoiceVolumeSliderTouch = "PerUserVoiceVolumeSliderTouch",
    PerUserVoiceVolumeMutedViaSlider = "PerUserVoiceVolumeMutedViaSlider",
    PerUserVoiceVolumeUnmutedViaSlider = "PerUserVoiceVolumeUnmutedViaSlider",
    GameInviteEntryPointCounter = settings():GetFVariable("LuaShareGameSettingsHubEntryCounter"),
}
local u66 = {}
u66.GameInviteEntryPoint = {
    eventConfig = {
        description = "Event to track game invite entry point from people tab.",
        eventName = u57.EventName.GameInviteEntryPoint,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntGameInviteEntryPointThrottleHundredthsPercent(),
        lastUpdated = {2025, 6, 25},
    },
    counterConfig = {
        description = "Counter to track game invite entry point clicks from people tab.",
        eventName = u57.EventName.GameInviteEntryPointCounter,
        backends = {"RobloxTelemetryCounter"},
        throttlingPercentage = GetFIntGameInviteEntryPointThrottleHundredthsPercent(),
        lastUpdated = {2025, 6, 25},
    },
}
u66.InspectButton = {
    eventConfig = {
        description = "Event to track inspect button click from people tab.",
        eventName = u57.EventName.InspectButton,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntInspectButtonThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 14},
    },
}
u66.MuteAll = {
    eventConfig = {
        description = "Event to track mute all button click.",
        eventName = u57.EventName.MuteAll,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntMuteAllThrottleHundredthsPercent(),
        lastUpdated = {2025, 6, 26},
    },
}
u66.UnmuteAll = {
    eventConfig = {
        description = "Event to track unmute all button click.",
        eventName = u57.EventName.UnmuteAll,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntUnmuteAllThrottleHundredthsPercent(),
        lastUpdated = {2025, 6, 26},
    },
}
u66.MutePlayer = {
    eventConfig = {
        description = "Event to track individual player mute button click.",
        eventName = u57.EventName.MutePlayer,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntMutePlayerThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 9},
    },
}
u66.UnmutePlayer = {
    eventConfig = {
        description = "Event to track individual player unmute button click.",
        eventName = u57.EventName.UnmutePlayer,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntUnmutePlayerThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 9},
    },
}
u66.MuteSelf = {
    eventConfig = {
        description = "Event to track mute self button click.",
        eventName = u57.EventName.MuteSelf,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntMuteSelfThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 23},
    },
}
u66.UnmuteSelf = {
    eventConfig = {
        description = "Event to track unmute self button click.",
        eventName = u57.EventName.UnmuteSelf,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntUnmuteSelfThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 23},
    },
}
local v1 = {}
local v2 = {description = "Event to track players menu actions."}
local RequestFriendship = if not GetFFlagAddPeoplePageCardLayout() then
    u57.EventName.PlayersMenu
else
    u57.EventName.RequestFriendship
v2.eventName = RequestFriendship
v2.backends = {"EventIngest"}
v2.throttlingPercentage = GetFIntRequestFriendshipThrottleHundredthsPercent()
v2.lastUpdated = {2025, 7, 9}
v1.eventConfig = v2
v1.counterConfig = {
    description = "Counter to track players menu actions.",
    eventName = u57.EventName.PlayersMenu,
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2025, 7, 9},
}
u66.RequestFriendship = v1
u66.BlockUserButtonClick = {
    eventConfig = {
        description = "Event to track block user button clicks from people tab.",
        eventName = u57.EventName.BlockUserButtonClick,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntBlockUserButtonClickThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 22},
    },
}
u66.BlockUser = {
    eventConfig = {
        description = "Event to track successful user blocking from people tab.",
        eventName = u57.EventName.BlockUser,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntBlockUserThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 22},
    },
}
u66.UnblockUser = {
    eventConfig = {
        description = "Event to track user unblocking from people tab.",
        eventName = u57.EventName.UnblockUser,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntUnblockUserThrottleHundredthsPercent(),
        lastUpdated = {2025, 7, 22},
    },
}
u66.PeoplePageLayoutChanged = {
    eventConfig = {
        description = "Event to track people page layout change.",
        eventName = u57.EventName.PeoplePageLayoutChanged,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntPeoplePageLayoutChangedThrottleHundredthsPercent(),
        lastUpdated = {2025, 9, 2},
    },
}
u66.PersonCardMenuToggled = {
    eventConfig = {
        description = "Event to track person card menu toggle.",
        eventName = u57.EventName.PersonCardMenuToggled,
        backends = {"EventIngest"},
        throttlingPercentage = GetFIntPersonCardMenuToggledThrottleHundredthsPercent(),
        lastUpdated = {2025, 9, 2},
    },
}
u66.PerUserVoiceVolumeChanged = {
    eventConfig = {
        description = "Per-user voice volume slider drag on People List / People Cards.",
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/per_user_voice_volume_changed.proto",
        eventName = u57.EventName.PerUserVoiceVolumeChanged,
        backends = {"EventIngest"},
        throttlingPercentage = FIntPerUserVoiceVolumeChangedThrottleHundredthsPercent,
        lastUpdated = {2026, 7, 27},
    },
}
u66.PerUserVoiceVolumeSession = {
    eventConfig = {
        description = "Session info for per-user voice volume UI open/change on People List / People Cards.",
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/per_user_voice_volume_session.proto",
        eventName = u57.EventName.PerUserVoiceVolumeSession,
        backends = {"EventIngest"},
        throttlingPercentage = FIntPerUserVoiceVolumeSessionThrottleHundredthsPercent,
        lastUpdated = {2026, 7, 27},
    },
}
u66.PerUserVoiceVolumeSliderTouch = {
    counterConfig = {
        description = "Counter for per-user voice volume slider drag starts.",
        eventName = u57.EventName.PerUserVoiceVolumeSliderTouch,
        backends = {"RobloxTelemetryCounter"},
        throttlingPercentage = FIntPerUserVoiceVolumeSliderTouchThrottleHundredthsPercent,
        lastUpdated = {2026, 7, 27},
    },
}
u66.PerUserVoiceVolumeMutedViaSlider = {
    counterConfig = {
        description = "Counter for muting a player by dragging per-user volume to MIN.",
        eventName = u57.EventName.PerUserVoiceVolumeMutedViaSlider,
        backends = {"RobloxTelemetryCounter"},
        throttlingPercentage = FIntPerUserVoiceVolumeMutedViaSliderThrottleHundredthsPercent,
        lastUpdated = {2026, 7, 27},
    },
}
u66.PerUserVoiceVolumeUnmutedViaSlider = {
    counterConfig = {
        description = "Counter for unmuting a player by raising per-user volume above MIN.",
        eventName = u57.EventName.PerUserVoiceVolumeUnmutedViaSlider,
        backends = {"RobloxTelemetryCounter"},
        throttlingPercentage = FIntPerUserVoiceVolumeUnmutedViaSliderThrottleHundredthsPercent,
        lastUpdated = {2026, 7, 27},
    },
}
u57.TelemetryConfigs = u66
local GameInviteAnalyticsManager = GameInvite.GameInviteAnalyticsManager

function u57.trackGameInviteEntryPoint(a1)
    -- Line: 286
    -- upvalues: u57 (val), u66 (val), TelemetryService (val), GameInviteAnalyticsManager (val)
    local v1 = {
        btn = u57.ButtonName.SettingsHub,
        placeId = tostring(game.PlaceId),
        gameId = tostring(game.GameId),
    }
    local GameInviteEntryPoint = u66.GameInviteEntryPoint

    TelemetryService:LogEvent(
        GameInviteEntryPoint.eventConfig,
        {customFields = v1}
    )

    TelemetryService:LogCounter(
        GameInviteEntryPoint.counterConfig,
        {},
        1
    )

    GameInviteAnalyticsManager:withButtonName(u57.ButtonName.SettingsHub)
end

function u57.trackToggleMuteSelf(a1, a2)
    -- Line: 300
    -- upvalues: TelemetryService (val), u66 (val)
    -- types: a1: table, a2: boolean
    if a2 then
        TelemetryService:LogEvent(
            u66.UnmuteSelf.eventConfig,
            {}
        )
        return
    end

    TelemetryService:LogEvent(
        u66.MuteSelf.eventConfig,
        {}
    )
end

function u57.trackInspectButton(a1, a2, a3, a4)
    -- Line: 308
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), u66 (val), TelemetryService (val)
    -- types: a1: table, a2: number?, a3: string?, a4: string?
    local v1 = {playsessionid = a3, universeid = tostring(a2)}

    if GetFFlagAddPeoplePageCardLayout() then
        v1.entrypoint = a4
    end

    TelemetryService:LogEvent(
        u66.InspectButton.eventConfig,
        {
            eventContext = if not GetFFlagAddPeoplePageCardLayout() then nil else "examine_avatar",
            customFields = v1,
        }
    )
end

function u57.trackToggleMuteAll(a1, a2)
    -- Line: 324
    -- upvalues: TelemetryService (val), u66 (val)
    -- types: a1: table, a2: boolean
    if a2 then
        TelemetryService:LogEvent(
            u66.UnmuteAll.eventConfig,
            {}
        )
        return
    end

    TelemetryService:LogEvent(
        u66.MuteAll.eventConfig,
        {}
    )
end

function u57.trackToggleMutePlayer(a1, a2, a3, a4)
    -- Line: 332
    -- upvalues: TelemetryService (val), u66 (val), GetFFlagAddPeoplePageCardLayout (val)
    -- types: a1: table, a2: number, a3: boolean, a4: string?
    if a3 then
        TelemetryService:LogEvent(
            u66.UnmutePlayer.eventConfig,
            {
                customFields = {
                    mutedUserId = a2,
                    entryPoint = if not GetFFlagAddPeoplePageCardLayout() then nil else a4,
                },
            }
        )
        return
    end

    TelemetryService:LogEvent(
        u66.MutePlayer.eventConfig,
        {
            customFields = {
                mutedUserId = a2,
                entryPoint = if not GetFFlagAddPeoplePageCardLayout() then nil else a4,
            },
        }
    )
end

function u57.trackRequestFriendship(a1, a2)
    -- Line: 350
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), u66 (val), TelemetryService (val)
    -- types: a1: table, a2: string?
    local v1 = {
        selectedItem = "RequestFriendship",
        category = "Game",
        entryPoint = if not GetFFlagAddPeoplePageCardLayout() then nil else a2,
    }
    local RequestFriendship = u66.RequestFriendship

    TelemetryService:LogEvent(
        RequestFriendship.eventConfig,
        {
            eventContext = if not GetFFlagAddPeoplePageCardLayout() then nil else "PlayersMenu",
            customFields = v1,
        }
    )

    TelemetryService:LogCounter(
        RequestFriendship.counterConfig,
        {customFields = {selectedItem = "RequestFriendship"}},
        1
    )
end

function u57.trackBlockUserButtonClick(a1, a2, a3, a4)
    -- Line: 365
    -- upvalues: u66 (val), TelemetryService (val)
    -- types: a1: table, a2: number, a3: number, a4: string?
    TelemetryService:LogEvent(
        u66.BlockUserButtonClick.eventConfig,
        {customFields = {blockeeUserId = a2, blockerUserId = a3, source = a4}}
    )
end

function u57.trackBlockUser(a1, a2, a3, a4)
    -- Line: 376
    -- upvalues: u66 (val), TelemetryService (val)
    -- types: a1: table, a2: number, a3: number, a4: string?
    TelemetryService:LogEvent(
        u66.BlockUser.eventConfig,
        {customFields = {blockeeUserId = a2, blockerUserId = a3, source = a4}}
    )
end

function u57.trackUnblockUser(a1, a2, a3, a4)
    -- Line: 387
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), u66 (val), TelemetryService (val)
    -- types: a1: table, a2: number, a3: number, a4: string?
    TelemetryService:LogEvent(
        u66.UnblockUser.eventConfig,
        {
            customFields = {
                blockeeUserId = a2,
                blockerUserId = a3,
                entryPoint = if not GetFFlagAddPeoplePageCardLayout() then nil else a4,
            },
        }
    )
end

if GetFFlagAddPeoplePageCardLayout() then
    function u57.trackPeoplePageLayoutChanged(a1, a2) -- Line: 399; upvalues: u66 (val), TelemetryService (val)
        TelemetryService:LogEvent(
            u66.PeoplePageLayoutChanged.eventConfig,
            {
                customFields = {layout = a2.Name},
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddPlaceId,
                    Enum.TelemetryStandardizedField.AddUniverseId,
                    Enum.TelemetryStandardizedField.AddPlaySessionId,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
            }
        )
    end

    function u57.trackPersonCardMenuToggled(a1, a2)
        -- Line: 416
        -- upvalues: u66 (val), TelemetryService (val)
        -- types: a1: table, a2: boolean
        TelemetryService:LogEvent(
            u66.PersonCardMenuToggled.eventConfig,
            {
                customFields = {is_toggled_on = tostring(a2)},
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddPlaceId,
                    Enum.TelemetryStandardizedField.AddUniverseId,
                    Enum.TelemetryStandardizedField.AddPlaySessionId,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
            }
        )
    end
end

local u342 = {openedVolumeUiList = false, openedVolumeUiCard = false, changedPerUserVolume = false, reported = false}

local function getPerUserVoiceVolumeUxVariant()
    -- Line: 452
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), UX_VARIANT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val)
    if FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
        return UX_VARIANT.DISABLE_WHEN_MUTED
    end

    if FFlagVoiceChatVolumePerUserMuteVolumeSync then
        return UX_VARIANT.SYNC
    end

    return UX_VARIANT.INDEPENDENT
end

local function resetPerUserVoiceVolumeSessionState() -- Line: 462; upvalues: u342 (val)
    u342.openedVolumeUiList = false
    u342.openedVolumeUiCard = false
    u342.changedPerUserVolume = false
    u342.reported = false
end

function u57.getPerUserVoiceVolumeUxVariant()
    -- Line: 469
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), UX_VARIANT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val)
    if FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
        return UX_VARIANT.DISABLE_WHEN_MUTED
    end

    if FFlagVoiceChatVolumePerUserMuteVolumeSync then
        return UX_VARIANT.SYNC
    end

    return UX_VARIANT.INDEPENDENT
end

function u57.recordPerUserVoiceVolumeUiOpened(a1, a2)
    -- Line: 473
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), ENTRY_POINT (val), u342 (val)
    -- types: a1: table, a2: string
    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        return
    end

    if a2 == ENTRY_POINT.PEOPLE_LIST then
        u342.openedVolumeUiList = true
        return
    end

    if a2 == ENTRY_POINT.PEOPLE_CARD then
        u342.openedVolumeUiCard = true
    end
end

function u57.trackPerUserVoiceVolumeSliderTouch(a1, a2)
    -- Line: 485
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val)
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), UX_VARIANT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val), TelemetryService (val), u66 (val)
    -- types: a1: table, a2: string
    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        return
    end

    TelemetryService:LogCounter(
        u66.PerUserVoiceVolumeSliderTouch.counterConfig,
        {
            customFields = {
                entryPoint = a2,
                uxVariant = if not FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
                    if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                        UX_VARIANT.INDEPENDENT
                    else
                        UX_VARIANT.SYNC
                else
                    UX_VARIANT.DISABLE_WHEN_MUTED,
            },
        },
        1
    )
end

function u57.trackPerUserVoiceVolumeChanged(a1, a2)
    -- Line: 500
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val)
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), UX_VARIANT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val), VOICE_VOLUME (val), UserGameSettings (val)
    -- upvalues: TelemetryService (val), u66 (val), u342 (val)
    -- types: a1: table, a2: table
    local v1, v2

    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
        or a2.newVolume == a2.oldVolume then
        return
    end

    local DISABLE_WHEN_MUTED = if not FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
        if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
            UX_VARIANT.INDEPENDENT
        else
            UX_VARIANT.SYNC
    else
        UX_VARIANT.DISABLE_WHEN_MUTED
    local wasMutedAtStart = a2.wasMutedAtStart

    if DISABLE_WHEN_MUTED ~= UX_VARIANT.SYNC then
        v1 = nil
    else
        v1 = false

        if wasMutedAtStart == false then
            v1 = a2.newVolume == VOICE_VOLUME.MIN
        end
    end

    if DISABLE_WHEN_MUTED ~= UX_VARIANT.SYNC then
        v2 = nil
    else
        v2 = false

        if wasMutedAtStart == true then
            v2 = VOICE_VOLUME.MIN < a2.newVolume
        end
    end

    TelemetryService:LogEvent(
        u66.PerUserVoiceVolumeChanged.eventConfig,
        {
            customFields = {
                playSessionId = a2.playSessionId,
                voiceSessionId = a2.voiceSessionId,
                entryPoint = a2.entryPoint,
                targetUserId = a2.targetUserId,
                oldVolume = a2.oldVolume,
                newVolume = a2.newVolume,
                wasMutedAtStart = if DISABLE_WHEN_MUTED ~= UX_VARIANT.DISABLE_WHEN_MUTED then wasMutedAtStart else nil,
                mutedViaSlider = v1,
                unmutedViaSlider = v2,
                uxVariant = DISABLE_WHEN_MUTED,
                masterVolume = UserGameSettings.MasterVolume,
                voiceChatVolume = UserGameSettings.VoiceChatVolume,
                dragDurationMs = a2.dragDurationMs,
            },
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddPlaceId,
                Enum.TelemetryStandardizedField.AddUniverseId,
            },
        }
    )

    u342.changedPerUserVolume = true

    if v1 then
        TelemetryService:LogCounter(
            u66.PerUserVoiceVolumeMutedViaSlider.counterConfig,
            {customFields = {entryPoint = a2.entryPoint, uxVariant = DISABLE_WHEN_MUTED}},
            1
        )
    end

    if v2 then
        TelemetryService:LogCounter(
            u66.PerUserVoiceVolumeUnmutedViaSlider.counterConfig,
            {customFields = {entryPoint = a2.entryPoint, uxVariant = DISABLE_WHEN_MUTED}},
            1
        )
    end
end

function u57.flushPerUserVoiceVolumeSession(a1, a2, a3)
    -- Line: 565
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), u342 (val)
    -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (val)
    -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (val)
    -- upvalues: FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted (val), UX_VARIANT (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val), TelemetryService (val), u66 (val)
    -- types: a1: table, a2: string?, a3: string?
    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry or u342.reported then
        return
    end

    u342.reported = true
    local openedVolumeUiList = if not FFlagVoiceVolumeControlsPerUserPlayerListButton then
        nil
    else
        u342.openedVolumeUiList
    local openedVolumeUiCard = if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
        nil
    else
        u342.openedVolumeUiCard
    local v1 = true

    if openedVolumeUiList ~= true then
        v1 = openedVolumeUiCard == true
    end

    TelemetryService:LogEvent(
        u66.PerUserVoiceVolumeSession.eventConfig,
        {
            customFields = {
                playSessionId = a2,
                voiceSessionId = a3,
                openedVolumeUi = v1,
                openedVolumeUiList = openedVolumeUiList,
                openedVolumeUiCard = openedVolumeUiCard,
                changedPerUserVolume = u342.changedPerUserVolume,
                uxVariant = if not FFlagVoiceChatVolumePerUserDisableInteractionWhenMuted then
                    if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                        UX_VARIANT.INDEPENDENT
                    else
                        UX_VARIANT.SYNC
                else
                    UX_VARIANT.DISABLE_WHEN_MUTED,
            },
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddPlaceId,
                Enum.TelemetryStandardizedField.AddUniverseId,
            },
        }
    )

    u342.openedVolumeUiList = false
    u342.openedVolumeUiCard = false
    u342.changedPerUserVolume = false
end

function u57.resetPerUserVoiceVolumeSession(a1)
    -- Line: 606
    -- upvalues: FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), u342 (val)
    if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        return
    end

    u342.openedVolumeUiList = false
    u342.openedVolumeUiCard = false
    u342.changedPerUserVolume = false
    u342.reported = false
end

return u57