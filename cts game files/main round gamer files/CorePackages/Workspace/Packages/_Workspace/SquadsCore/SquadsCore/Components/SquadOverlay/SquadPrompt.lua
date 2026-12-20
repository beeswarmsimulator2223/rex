-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadOverlay.SquadPrompt
-- Decompile time: 17.33 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local EventNames = require(SquadsCore.Analytics.EventNames)
local useCurrentSquadId = require(SquadsCore.Hooks.useCurrentSquadId)
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)

require(Parent.ReactFocusNavigation)

local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local u66 = game:DefineFastFlag("EnableSquadPromptAnalytics", false)
local useScreenSize = RobloxAppHooks.useScreenSize
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local u76 = {hideCancelButton = false}

local function getFFlagRenameFriendsToConnectionsPartyLobby() -- Line: 39; upvalues: UniversalAppPolicy (val)
    return UniversalAppPolicy.getAppFeaturePolicies().getRenameFriendsToConnections()
end

return function(a1)
    -- Line: 43
    -- upvalues: Cryo (val), u76 (val), React (val), SquadExternalContractContext (val), useDispatch (val)
    -- upvalues: useCurrentSquadId (val), useScreenSize (val), EventNames (val), u66 (val), SquadPromptType (val)
    -- upvalues: UniversalAppPolicy (val), useLocalization (val), ButtonType (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), InteractiveAlert (val)
    local u6 = Cryo.Dictionary.join(u76, a1)
    local u10 = React.useContext(SquadExternalContractContext)
    local u12 = useDispatch()
    local u15 = useCurrentSquadId() or ""
    local screenSize = if not u6.screenSize then useScreenSize() else u6.screenSize
    local useCallback = React.useCallback
    local v1 = {u6.promptType, u15, u10.fireSquadAnalytics}
    local u30 = useCallback(
        function(a1) -- Line: 51; upvalues: u10 (val), EventNames (upval), u6 (val), u15 (val); types: a1: string
            u10.fireSquadAnalytics(
                EventNames.SquadPromptResponded,
                {promptType = u6.promptType, squadId = u15 or "", responseType = a1}
            )
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {u12, u6.onCancel, u10.closeSquadPrompt, u30}
    local u40 = useCallback_2(
        function() -- Line: 59; upvalues: u66 (upval), u30 (val), u12 (val), u10 (val), u6 (val)
            if u66 then
                u30("cancel")
            end

            u12(u10.closeSquadPrompt())

            if u6.onCancel then
                u6.onCancel()
            end
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v3 = {u12, u6.onConfirm, u10.closeSquadPrompt, u30}
    local u49 = useCallback_3(
        function() -- Line: 71; upvalues: u66 (upval), u30 (val), u12 (val), u10 (val), u6 (val)
            if u66 then
                u30("confirm")
            end

            u12(u10.closeSquadPrompt())

            if u6.onConfirm then
                u6.onConfirm()
            end
        end,
        v3
    )
    local u54 = React.useCallback(
        function(a1) -- Line: 83; upvalues: SquadPromptType (upval), UniversalAppPolicy (upval), u6 (val)
            local v1, v2, v3
            local v4 = "CommonUI.Controls.Action.Cancel"

            if a1 == SquadPromptType.AlreadyJoined then
                v1 = "Feature.Squads.Label.Error"
                v2 = "Feature.Squads.Description.AlreadyJoined"
                v3 = "Feature.Squads.Action.Ok"
            elseif a1 == SquadPromptType.ConfirmInviteToSquad then
                v1 = if not UniversalAppPolicy.getAppFeaturePolicies().getRenameFriendsToConnections() then
                    "Feature.Squads.Label.InviteFriendsConfirmation"
                else
                    "Feature.Squads.Label.InviteConnectionsConfirmation"
                v2 = if not UniversalAppPolicy.getAppFeaturePolicies().getRenameFriendsToConnections() then
                    "Feature.Squads.Description.InviteFriendsToParty"
                else
                    "Feature.Squads.Description.InviteConnectionsToParty"
                v3 = "Feature.Squads.Action.Yes"
            elseif a1 == SquadPromptType.AddFriends then
                v1 = "Feature.Squads.Label.AddFriends"
                v2 = "Feature.Squads.Description.AddFriends"
                v3 = "Feature.Squads.Action.Ok"
            elseif a1 == SquadPromptType.FailedToJoin then
                v1 = "Feature.Squads.Label.FailedToJoin"
                v2 = "Feature.Squads.Description.FailedToJoin"
                v3 = "Feature.Squads.Action.Join"
            elseif a1 == SquadPromptType.JoinAnotherSquad then
                v1 = "Feature.Squads.Label.JoinAnotherParty"
                v2 = "Feature.Squads.Description.JoinAnotherParty"
                v3 = "Feature.Squads.Action.Switch"
            elseif a1 == SquadPromptType.SquadEnded then
                v1 = "Feature.Squads.Label.PartyEnded"
                v2 = "Feature.Squads.Description.PartyEnded"
                v3 = "Feature.Squads.Action.Start"
            elseif a1 == SquadPromptType.SquadFull then
                v1 = "Feature.Squads.Label.PartyFull"
                v2 = "Feature.Squads.Description.PartyFull"
                v3 = "Feature.Squads.Action.Join"
            elseif a1 == SquadPromptType.InvitedToExperience then
                v1 = "Feature.Squads.Label.InvitedToExperience"
                v2 = "Feature.Squads.Description.InvitedToExperience"
                v3 = "Feature.Squads.Action.Retry"
            elseif a1 == SquadPromptType.RemoveFromChat then
                v1 = "Feature.Squads.Label.RemoveFromChat"
                v2 = "Feature.Squads.Description.RemoveFromChat"
                v3 = "Feature.Squads.Action.Remove"
            elseif a1 == SquadPromptType.RemoveFromParty then
                v1 = "Feature.Squads.Label.RemoveFromParty"
                v2 = "Feature.Squads.Description.RemoveFromParty"
                v3 = "Feature.Squads.Action.Ok"
            elseif a1 == SquadPromptType.JoinWithLowMemory then
                v1 = "Feature.Squads.Label.LowMemory"
                v2 = "Feature.Squads.Description.JoinWithLowMemory"
                v3 = "Feature.Squads.Action.ContinueWithoutVoice"
                v4 = "Feature.Squads.Action.ConnectToVoice"
            elseif a1 == SquadPromptType.ConnectVoiceWithLowMemory then
                v1 = "Feature.Squads.Label.LowMemory"
                v2 = "Feature.Squads.Description.ConnectVoiceWithLowMemory"
                v3 = "Feature.Squads.Action.ContinueWithoutVoice"
                v4 = "Feature.Squads.Action.ConnectToVoice"
            elseif a1 == SquadPromptType.DisconnectVoiceDueToLowMemory then
                v1 = "Feature.Squads.Label.LowMemory"
                v2 = "Feature.Squads.Description.DisconnectVoiceDueToLowMemory"
                v3 = "Feature.Squads.Action.DisconnectFromVoice"
                v4 = "Feature.Chat.Action.Continue"
            elseif a1 == SquadPromptType.ParticipantChatDisabled then
                v1 = "Feature.Squads.Label.Error"
                v2 = "Feature.Chat.Toast.Error.InvalidUserSelected"
                v3 = "Feature.Squads.Action.Ok"
            elseif a1 == SquadPromptType.EuVoiceConsentPrompt then
                v1 = "Feature.Squads.Label.VoiceRecordedTitle"
                v2 = "Feature.Squads.Description.VoiceRecordedDisclosure"
                v3 = "Feature.Chat.Action.Continue"
                v4 = "Feature.Squads.Action.JoinWithoutVoice"
            elseif a1 == SquadPromptType.ConfirmDeleteScheduledSquad then
                v1 = "Feature.Squads.Label.DeleteScheduledParty"
                v2 = "Feature.Squads.Description.DeleteScheduledSquad"
                v3 = "CommonUI.Controls.Action.Yes"
            else
                if a1 == SquadPromptType.ScheduledSquadConflict then
                    v1 = "Feature.Squads.Label.PartyOperationFailed"
                    v2 = "Feature.Squads.Description.ScheduledPartyAlreadyExists"
                elseif a1 ~= SquadPromptType.CannotExpandToGroupChatActiveParty then
                    v1 = "Feature.Squads.Label.PartyOperationFailed"
                    v2 = "Feature.Squads.Description.PleaseTryAgain"
                else
                    v1 = "Feature.Squads.Label.PartyOperationFailed"
                    v2 = "Feature.Squads.Description.OneOnOneExpandedChatFeaturesActivePartyError"
                end

                v3 = "Feature.Squads.Action.Ok"
            end

            if u6.bodyTextLocalizationProps then
                v2 = {v2}

                for k, v in pairs(u6.bodyTextLocalizationProps) do
                    v2[k] = v
                end
            end

            return {title = v1, bodyText = v2, confirmText = v3, cancelButtonText = v4}
        end,
        {}
    )
    local useMemo = React.useMemo
    local v4 = {u6.promptType}
    v3 = useMemo(
        function() -- Line: 184; upvalues: u54 (val), u6 (val)
            return u54(u6.promptType)
        end,
        v4
    )
    local u67 = useLocalization({
        title = v3.title,
        bodyText = v3.bodyText,
        confirmText = v3.confirmText,
        cancelButtonText = v3.cancelButtonText,
    })

    return (React.createElement(
        FocusRoot,
        {
            isAutoFocusRoot = true,
            isIsolated = true,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 223
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u40 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 226; upvalues: u40 (upval)
                            u40()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                {u40}
            ),
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        },
        {
            React.createElement(
                InteractiveAlert,
                {
                    screenSize = screenSize,
                    title = u67.title,
                    bodyText = u67.bodyText,
                    buttonStackInfo = {
                        buttons = React.useCallback(
                            function()
                                -- Line: 195
                                -- upvalues: u6 (val), u40 (val), u67 (val), ButtonType (upval), u49 (val)
                                local v1 = {}

                                if not u6.hideCancelButton then
                                    table.insert(
                                        v1,
                                        {
                                            props = {onActivated = u40, text = u67.cancelButtonText},
                                        }
                                    )
                                end

                                table.insert(
                                    v1,
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {onActivated = u49, text = u67.confirmText},
                                    }
                                )

                                return v1
                            end,
                            {
                                u67.cancelButtonText,
                                u67.confirmText,
                                u6.hideCancelButton,
                                u49,
                                u40,
                            }
                        )(),
                    },
                }
            ),
        }
    ))
end