-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserDropdownMenu
-- Decompile time: 15.38 ms

local Squads = script:FindFirstAncestor("Squads")
local dependencies = require(Squads.dependencies)
local Parent = Squads.Parent
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local ExperienceService_2 = require(Parent.ExperienceService)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local UIBlox = require(Parent.UIBlox)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)

require(Squads.Common.ModelTypes)

local Cryo = dependencies.Cryo
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local Images = UIBlox.App.ImageSet.Images
local ModalBottomSheet = UIBlox.ModalBottomSheet
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local useStore = dependencies.Hooks.useStore
local useBackgroundExperience = CrossExperienceVoice.Hooks.useBackgroundExperience
local useParticipants = CrossExperienceVoice.Hooks.useParticipants
local useVoiceStatus = CrossExperienceVoice.Hooks.useVoiceStatus
local useSquadUserDropdownMenuButtons = require(Squads.Hooks.useSquadUserDropdownMenuButtons)
local GameParams = ExperienceService_2.GameParams
local ExperienceService = ExperienceService_2.ExperienceService
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadLocationEnum = require(Parent.SquadsCore.Enums).SquadLocationEnum
local SquadPromptType = (require(Parent.SquadsCore.Enums)).SquadPromptType
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local FFlagSquadLaunchExperienceMobileFix = SharedFlags.FFlagSquadLaunchExperienceMobileFix
local useIsParticipantMutedLocally = CrossExperienceVoice.Hooks.useIsParticipantMutedLocally
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default
local u100 = Images["icons/common/play"]
local u101 = Images["icons/menu/profile"]
local u102 = Images["icons/actions/feedback"]
local u103 = Images["icons/actions/leave"]
local u104 = Images["icons/controls/headphoneDeafen_small"]
local u105 = Images["icons/controls/microphoneMute"]
local u106 = Images["icons/controls/microphone"]
local u107 = {isInExperience = false, parentChannelId = "", userId = ""}

function u107.onDismiss() -- Line: 96
end

function u107.openViewProfile() -- Line: 97
end

function u107.openVoiceAbuseReport() -- Line: 98
end

return function(a1)
    -- Line: 103
    -- upvalues: Cryo (val), u107 (val), React (val), SquadExternalContractContext (val), useDispatch (val)
    -- upvalues: useLocalUserId (val), useStore (val), useVoiceStatus (val), useSquadUserDropdownMenuButtons (val)
    -- upvalues: useIsParticipantMutedLocally (val), useLocalization (val), EventNames (val)
    -- upvalues: SquadPartySheetActionEnum (val), SquadPromptType (val), GetFFlagEnableCrossExpVoice (val)
    -- upvalues: useBackgroundExperience (val), useParticipants (val), useGetPresenceByUserId (val), PresenceType (val)
    -- upvalues: GameParams (val), FFlagSquadLaunchExperienceMobileFix (val), SquadLocationEnum (val)
    -- upvalues: ExperienceService (val), u104 (val), u100 (val), u103 (val), u101 (val), u102 (val), u105 (val)
    -- upvalues: u106 (val), default (val), FocusNavigableSurfaceWrapper (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), FocusNavigableSurfaceIdentifierEnum (val), ModalBottomSheet (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u107, a1)
    local u10 = React.useContext(SquadExternalContractContext)
    local u12 = useDispatch()
    local u14 = useLocalUserId()
    local u16 = useStore()
    local u18 = useVoiceStatus()
    local u22 = useSquadUserDropdownMenuButtons(u6.userId, u6.isInExperience)
    local u28 = useIsParticipantMutedLocally(tonumber(u6.userId) or -1)
    local u31 = useLocalization({
        joinButtonText = "Common.VisitGame.Label.Play",
        viewProfileText = "Feature.Chat.Label.ViewProfile",
        reportUserText = "Feature.Chat.Action.ReportUser",
        removeFromGroupText = "Feature.Chat.Action.RemoveFromGroup",
        voiceIneligibleText = "Feature.Squads.Label.UserDropdownMenuVoiceErrorUserIneligible",
        muteVoiceButtonText = "Feature.Chat.Action.MuteVoice",
        unmuteVoiceButtonText = "Feature.Chat.Action.UnmuteVoice",
    })
    local useCallback = React.useCallback
    local v1 = {u6.parentChannelId, u6.openViewProfile, u10.fireSquadAnalytics, u18}
    local u40 = useCallback(
        function()
            -- Line: 125
            -- upvalues: u10 (val), EventNames (upval), u6 (val), SquadPartySheetActionEnum (upval), u18 (val)
            u10.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u6.parentChannelId,
                    actionType = SquadPartySheetActionEnum.ViewProfileButtonClicked,
                    voiceStatus = u18,
                }
            )

            u6.openViewProfile()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {
        u12,
        u6.userId,
        u6.parentChannelId,
        u10.fireSquadAnalytics,
        u10.setSquadPrompt,
        u10.removeUserFromParentChannel,
        u18,
    }
    local u52 = useCallback_2(
        function()
            -- Line: 140
            -- upvalues: u10 (val), EventNames (upval), u6 (val), SquadPartySheetActionEnum (upval), u18 (val)
            -- upvalues: u16 (val), SquadPromptType (upval), u12 (val)
            u10.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u6.parentChannelId,
                    actionType = SquadPartySheetActionEnum.RemoveUserDropDownButtonClicked,
                    voiceStatus = u18,
                }
            )

            u10.setSquadPrompt(
                u16,
                {
                    promptType = SquadPromptType.RemoveFromChat,
                    onConfirm = function()
                        -- Line: 149
                        -- upvalues: u6 (upval), u10 (upval), EventNames (upval), SquadPartySheetActionEnum (upval)
                        -- upvalues: u18 (upval), u12 (upval)
                        if u6.userId ~= "" and u6.parentChannelId ~= "" then
                            u10.fireSquadAnalytics(
                                EventNames.PartySheetAction,
                                {
                                    parentChannelId = u6.parentChannelId,
                                    actionType = SquadPartySheetActionEnum.RemoveUserDialogButtonClicked,
                                    voiceStatus = u18,
                                }
                            )
                            return u10.removeUserFromParentChannel(u12, u6.parentChannelId, u6.userId)
                        end

                        return nil
                    end,
                }
            )
        end,
        v2
    )
    local u74 = {}
    local u82 = nil
    local u89 = nil

    if GetFFlagEnableCrossExpVoice() then
        local u62 = useBackgroundExperience()
        local u67 = useParticipants() or {}
        local v3 = {u67}
        u74 = React.useMemo(
            function() -- Line: 183; upvalues: u67 (ref)
                local v1 = {}

                for k, v in pairs(u67) do
                    table.insert(v1, v.userId)
                end

                return v1
            end,
            v3
        )
        v3 = {u62}
        u82 = React.useMemo(
            function() -- Line: 190; upvalues: u62 (ref)
                if u62 then
                    return u62.voiceChannelId
                end

                return nil
            end,
            v3
        )
        v3 = {u62}
        u89 = React.useMemo(
            function() -- Line: 193; upvalues: u62 (ref)
                if u62 then
                    return u62.voiceSessionId
                end

                return nil
            end,
            v3
        )
    end

    local u96 = useGetPresenceByUserId((tostring(u6.userId)))
    local v4 = {u96, u22}
    local u105_2 = React.useMemo(
        function() -- Line: 200; upvalues: u22 (val), u96 (val), PresenceType (upval)
            local v1 = false

            if table.find(u22, "JoinButton") ~= nil then
                v1 = u96

                if v1 then
                    v1 = false

                    if u96.userPresenceType == PresenceType.InGame then
                        v1 = u96.placeId ~= ""
                    end
                end
            end

            return v1
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {u105_2, u10.squadLocation, u6.isInExperience, u6.userId, u96}
    local u117 = useCallback_3(
        function()
            -- Line: 207
            -- upvalues: u105_2 (val), GameParams (upval), u6 (val), u96 (val)
            -- upvalues: FFlagSquadLaunchExperienceMobileFix (upval), u10 (val), SquadLocationEnum (upval)
            -- upvalues: ExperienceService (upval)
            if u105_2 then
                local v1 = GameParams.fromUserId(u6.userId, u96 and u96.placeId)

                if u6.isInExperience and FFlagSquadLaunchExperienceMobileFix then
                    game:Shutdown()
                end

                local v2 = "SquadLobby"

                if u10.squadLocation == SquadLocationEnum.UniversalApp then
                    v2 = "SquadLobbyFromUA"
                elseif u10.squadLocation == SquadLocationEnum.InExperience then
                    v2 = "SquadLobbyFromInExp"
                end

                ExperienceService:LaunchExperience(v1, v2, nil)
            end
        end,
        v5
    )
    local useMemo_5 = React.useMemo
    local v6 = {
        u6.userId,
        u6.openSquadVoiceAbuseReport,
        u31.joinButtonText,
        u31.removeFromGroupText,
        u31.reportUserText,
        u31.viewProfileText,
        u31.voiceIneligibleText,
        u31.muteVoiceButtonText,
        u31.unmuteVoiceButtonText,
        u14,
        u82,
        u89,
        u74,
        u52,
        u22,
        u117,
        u40,
        u28,
    }
    v4 = useMemo_5(
        function()
            -- Line: 229
            -- upvalues: u104 (upval), u31 (val), u100 (upval), u117 (val), u103 (upval), u52 (val), u101 (upval)
            -- upvalues: u40 (val), u102 (upval), u14 (val), u6 (val), u82 (ref), u89 (ref), u74 (ref), u28 (val)
            -- upvalues: u105 (upval), u106 (upval), default (upval), u22 (val)
            local v1
            local v2 = {
                VoiceIneligibleButton = {stayOnActivated = true, icon = u104, text = u31.voiceIneligibleText},
                JoinButton = {icon = u100, text = u31.joinButtonText, onActivated = u117},
                RemoveUserButton = {icon = u103, text = u31.removeFromGroupText, onActivated = u52},
                ViewProfileButton = {icon = u101, text = u31.viewProfileText, onActivated = u40},
                ReportButton = {
                    icon = u102,
                    text = u31.reportUserText,
                    onActivated = function() -- Line: 254; upvalues: u14 (upval), u6 (upval), u82 (upval), u89 (upval), u74 (upval)
                        local v1 = {
                            submitterUserId = tostring(u14),
                            abuserUserId = u6.userId,
                            reportBeginTimestampMs = workspace:GetServerTimeNow() * 1000,
                            voiceChannelId = u82,
                            voiceSessionId = u89,
                            voiceUserIds = u74,
                            voiceUserCount = #u74,
                        }
                        u6.openSquadVoiceAbuseReport(v1)
                    end,
                },
            }
            local v3 = {icon = if not u28 then u106 else u105}
            local unmuteVoiceButtonText = if not u28 then
                u31.muteVoiceButtonText
            else
                u31.unmuteVoiceButtonText
            v3.text = unmuteVoiceButtonText

            function v3.onActivated() -- Line: 272; upvalues: u6 (upval), u28 (upval), default (upval)
                local v1 = tonumber(u6.userId)

                if not v1 then
                    warn("Invalid userId: " .. tostring(u6.userId))
                    return
                end

                if u28 then
                    default:unmuteVoiceParticipant(v1)
                    return
                end

                default:muteVoiceParticipant(v1)
            end

            v2.MuteVoiceButton = v3
            v3 = {}

            for i, j in u22 do
                v1 = v2[j]

                if v1 then
                    table.insert(v3, v1)
                end
            end

            return v3
        end,
        v6
    )

    if not (#v4 > 0) then
        u6.onDismiss()
        return nil
    end

    local createElement = React.createElement
    local v7 = {isAutoFocusRoot = true, isFocusable = true, isIsolated = true}
    local v8 = {}
    v8[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1) -- Line: 323; upvalues: u6 (val)
            u6.onDismiss()
            a1:cancel()
        end),
    }
    v7.customEventHandlers = v8
    v7.surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp

    return (createElement(
        FocusNavigableSurfaceWrapper,
        v7,
        {
            React.createElement(
                ModalBottomSheet,
                {
                    bottomGap = 20,
                    screenWidth = 400,
                    showImages = true,
                    buttonModels = v4,
                    onDismiss = function() -- Line: 337; upvalues: u6 (val)
                        u6.onDismiss()
                    end,
                }
            ),
        }
    ))
end