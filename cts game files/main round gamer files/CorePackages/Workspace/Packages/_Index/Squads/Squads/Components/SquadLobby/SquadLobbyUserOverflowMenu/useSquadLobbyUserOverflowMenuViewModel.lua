-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserOverflowMenu.useSquadLobbyUserOverflowMenuViewModel
-- Decompile time: 9.67 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local React = require(Parent.React)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local dependencies = require(Squads.dependencies)

require(Squads.Common.ModelTypes)

local SquadPartySheetActionEnum = require(Squads.Enums.SquadPartySheetActionEnum)
local useSquadUserDropdownMenuButtons = require(Squads.Hooks.useSquadUserDropdownMenuButtons)
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId

require(script.Parent.SquadLobbyUserOverflowMenuView)

local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local useStore = dependencies.Hooks.useStore
local useBackgroundExperience = CrossExperienceVoice.Hooks.useBackgroundExperience
local useParticipants = CrossExperienceVoice.Hooks.useParticipants
local useVoiceStatus = CrossExperienceVoice.Hooks.useVoiceStatus
local useIsParticipantMutedLocally = CrossExperienceVoice.Hooks.useIsParticipantMutedLocally
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default
local GetFFlagEnableCrossExpVoice = dependencies.SharedFlags.GetFFlagEnableCrossExpVoice
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u85 = {}
u85[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u85[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u90 = {"MuteVoiceButton", "ReportButton", "RemoveUserButton", "VoiceIneligibleButton"}

return function(a1)
    -- Line: 58
    -- upvalues: React (val), SquadExternalContractContext (val), useDispatch (val), useStore (val)
    -- upvalues: useLocalUserId (val), useVoiceStatus (val), useCurrentSquadParentChannelId (val)
    -- upvalues: useSquadUserDropdownMenuButtons (val), useIsParticipantMutedLocally (val), useLocalization (val)
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useBackgroundExperience (val), useParticipants (val)
    -- upvalues: EventNames (val), SquadPartySheetActionEnum (val), SquadPromptType (val), default (val), u90 (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u85 (val)
    -- types: a1: table
    local v1
    local userId = a1.userId
    local v2, u6 = React.useState(false)
    local u10 = React.useContext(SquadExternalContractContext)
    local u12 = useDispatch()
    local u14 = useStore()
    local u16 = useLocalUserId()
    local u18 = useVoiceStatus()
    local u21 = useCurrentSquadParentChannelId() or ""
    local u25 = useSquadUserDropdownMenuButtons(userId, a1.isInExperience)
    local u31 = useIsParticipantMutedLocally(tonumber(userId) or -1)
    local u34 = useLocalization({
        removeFromGroup = "Feature.Chat.Action.RemoveFromGroup",
        reportUser = "Feature.Chat.Action.ReportUser",
        muteVoice = "Feature.Chat.Action.MuteVoice",
        unmuteVoice = "Feature.Chat.Action.UnmuteVoice",
        voiceIneligible = "Feature.Squads.Label.UserDropdownMenuVoiceErrorUserIneligible",
    })
    local voiceChannelId = nil
    local voiceSessionId = nil
    local u52 = {}

    if GetFFlagEnableCrossExpVoice() then
        local v3 = useBackgroundExperience()
        local u44 = useParticipants()

        if not u44 then
            u44 = {}
        end

        v1 = {u44}
        u52 = React.useMemo(
            function() -- Line: 84; upvalues: u44 (val)
                local v1 = {}

                for k, v in pairs(u44) do
                    table.insert(v1, v.userId)
                end

                return v1
            end,
            v1
        )
        voiceChannelId = if not v3 then nil else v3.voiceChannelId
        voiceSessionId = if not v3 then nil else v3.voiceSessionId
    end

    local u66 = React.useCallback(
        function() -- Line: 95; upvalues: u6 (val)
            u6(false)
        end,
        {}
    )
    local v4 = React.useCallback(
        function() -- Line: 99; upvalues: u6 (val)
            u6(function(a1) -- Line: 100
                return not a1
            end)
        end,
        {}
    )
    v1 = {u10, u14, u12, u21, userId, u18}
    local u100 = React.useCallback(
        function()
            -- Line: 105
            -- upvalues: u10 (val), EventNames (upval), u21 (val), SquadPartySheetActionEnum (upval), u18 (val)
            -- upvalues: u14 (val), SquadPromptType (upval), userId (val), u12 (val)
            u10.fireSquadAnalytics(
                EventNames.PartySheetAction,
                {
                    parentChannelId = u21,
                    actionType = SquadPartySheetActionEnum.RemoveUserDropDownButtonClicked,
                    voiceStatus = u18,
                }
            )

            u10.setSquadPrompt(
                u14,
                {
                    promptType = SquadPromptType.RemoveFromChat,
                    onConfirm = function()
                        -- Line: 113
                        -- upvalues: userId (upval), u21 (upval), u10 (upval), EventNames (upval)
                        -- upvalues: SquadPartySheetActionEnum (upval), u18 (upval), u12 (upval)
                        if userId ~= "" and u21 ~= "" then
                            u10.fireSquadAnalytics(
                                EventNames.PartySheetAction,
                                {
                                    parentChannelId = u21,
                                    actionType = SquadPartySheetActionEnum.RemoveUserDialogButtonClicked,
                                    voiceStatus = u18,
                                }
                            )
                            return u10.removeUserFromParentChannel(u12, u21, userId)
                        end

                        return nil
                    end,
                }
            )
        end,
        v1
    )
    local useCallback_4 = React.useCallback
    local v5 = {a1.openSquadVoiceAbuseReport, u16, userId, voiceChannelId, voiceSessionId, u52}
    local u122 = useCallback_4(
        function()
            -- Line: 128
            -- upvalues: a1 (val), u16 (val), userId (val), voiceChannelId (ref), voiceSessionId (ref), u52 (ref)
            a1.openSquadVoiceAbuseReport({
                submitterUserId = tostring(u16),
                abuserUserId = userId,
                reportBeginTimestampMs = workspace:GetServerTimeNow() * 1000,
                voiceChannelId = voiceChannelId,
                voiceSessionId = voiceSessionId,
                voiceUserIds = u52,
                voiceUserCount = #u52,
            })
        end,
        v5
    )
    local v6 = {userId, u31}
    local u132 = React.useCallback(
        function() -- Line: 149; upvalues: userId (val), u31 (val), default (upval)
            local v1 = tonumber(userId)

            if not v1 then
                return
            end

            if u31 then
                default:unmuteVoiceParticipant(v1)
                return
            end

            default:muteVoiceParticipant(v1)
        end,
        v6
    )
    local v7 = {u25, u34, u31, u66, u100, u122, u132}
    local v8 = {u66}

    return {
        isOpen = v2,
        items = React.useMemo(
            function()
                -- Line: 161
                -- upvalues: u66 (val), u31 (val), u34 (val), u132 (val), u122 (val), u100 (val), u90 (upval), u25 (val)
                local function closeThen(a1) -- Line: 162; upvalues: u66 (upval); types: a1: function
                    return function() -- Line: 163; upvalues: u66 (upval), a1 (val)
                        u66()
                        a1()
                    end
                end

                local v1 = {}
                local v2 = {id = "MuteVoiceButton"}
                local unmuteVoice = if not u31 then u34.muteVoice else u34.unmuteVoice
                v2.text = unmuteVoice
                local u10 = u132

                function v2.onActivated() -- Line: 163; upvalues: u66 (upval), u10 (val)
                    u66()
                    u10()
                end

                v1.MuteVoiceButton = v2
                v2 = {id = "ReportButton", text = u34.reportUser}
                local u16 = u122

                function v2.onActivated() -- Line: 163; upvalues: u66 (upval), u16 (val)
                    u66()
                    u16()
                end

                v1.ReportButton = v2
                v2 = {id = "RemoveUserButton", text = u34.removeFromGroup}
                local u21 = u100

                function v2.onActivated() -- Line: 163; upvalues: u66 (upval), u21 (val)
                    u66()
                    u21()
                end

                v1.RemoveUserButton = v2
                v1.VoiceIneligibleButton = {id = "VoiceIneligibleButton", isDisabled = true, text = u34.voiceIneligible}
                v2 = {}

                for i, j in u90 do
                    if table.find(u25, j) then
                        table.insert(v2, v1[j])
                    end
                end

                return v2
            end,
            v7
        ),
        onTriggerActivated = v4,
        onClose = u66,
        menuRef = useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = v2,
            eventMap = u85,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 209
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u66 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 212; upvalues: u66 (upval)
                            u66()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v8
            ),
        }),
        testId = ("--social-squad-lobby-user-card-%*--overflow"):format(userId),
    }
end