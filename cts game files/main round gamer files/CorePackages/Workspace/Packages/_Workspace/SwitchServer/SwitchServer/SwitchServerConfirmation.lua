-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer.SwitchServerConfirmation
-- Decompile time: 17.67 ms

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local SwitchServer = script:FindFirstAncestor("SwitchServer")
local Parent = SwitchServer.Parent
local RunService = game:GetService("RunService")
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Constants = require(SwitchServer.Constants)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local useLocalization = Localization.Hooks.useLocalization
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u54 = {}
u54[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
local LaunchGame = require(Parent.GameLaunch).LaunchGame
local default = require(Parent.ExperienceService).GameProtocol.default
local RecentServerHistory = require(SwitchServer.RecentServerHistory)
local callTeleportSwitchServer = require(SwitchServer.Utils.callTeleportSwitchServer)
local SwitchServerTelemetry = require(SwitchServer.Telemetry.SwitchServerTelemetry)
local FFlagUseTeleportForLuaSwitchServerImpl = require(SwitchServer.Flags.FFlagUseTeleportForLuaSwitchServerImpl)
local FFlagUseMultipleServerIdsForSwitchServer = require(SwitchServer.Flags.FFlagUseMultipleServerIdsForSwitchServer)

local function simpleLeaveGame() -- Line: 54; upvalues: GuiService (val), RunService (val)
    GuiService.SelectedCoreObject = nil
    RunService.RenderStepped:Wait()
    RunService.RenderStepped:Wait()
    game:Shutdown()
end

local function SwitchServerConfirmationDialog(a1)
    -- Line: 62
    -- upvalues: useLocalization (val), Constants (val), React (val), SwitchServerTelemetry (val)
    -- upvalues: FFlagUseTeleportForLuaSwitchServerImpl (val), FFlagUseMultipleServerIdsForSwitchServer (val)
    -- upvalues: callTeleportSwitchServer (val), RecentServerHistory (val), LaunchGame (val), default (val)
    -- upvalues: GuiService (val), RunService (val), ContextActionService (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u54 (val)
    -- upvalues: Dialog (val), DialogSize (val), Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = Constants.CONFIRMATION.TITLE,
        body = Constants.CONFIRMATION.BODY,
        confirm = Constants.CONFIRMATION.CONFIRM,
        cancel = Constants.CONFIRMATION.CANCEL,
    })
    local useCallback = React.useCallback
    local v2 = {a1.setSwitchServerConfirmationOpen, game.PlaceId, game.JobId}
    local v3 = useCallback(
        function()
            -- Line: 70
            -- upvalues: SwitchServerTelemetry (upval), a1 (val), FFlagUseTeleportForLuaSwitchServerImpl (upval)
            -- upvalues: FFlagUseMultipleServerIdsForSwitchServer (upval), callTeleportSwitchServer (upval)
            -- upvalues: RecentServerHistory (upval), LaunchGame (upval), Constants (upval), default (upval)
            -- upvalues: GuiService (upval), RunService (upval)
            SwitchServerTelemetry.sendSwitchServerConfirmationActions({event_type = "confirm"})
            a1.setSwitchServerConfirmationOpen(false)

            if FFlagUseTeleportForLuaSwitchServerImpl and game:GetEngineFeature("SwitchServerAvailable") then
                if FFlagUseMultipleServerIdsForSwitchServer then
                    callTeleportSwitchServer(RecentServerHistory.default:getRecentServerIds())
                    return
                end

                callTeleportSwitchServer()

                return
            end

            LaunchGame(
                tostring(game.PlaceId),
                Constants.REFERRAL_PAGE,
                {gameIdToExclude = tostring(game.JobId)},
                default,
                Constants.SOURCE
            )

            GuiService.SelectedCoreObject = nil
            RunService.RenderStepped:Wait()
            RunService.RenderStepped:Wait()
            game:Shutdown()
        end,
        v2
    )
    local u29 = React.useRef(false)
    local useCallback_2 = React.useCallback
    local v4 = {a1.setSwitchServerConfirmationOpen}
    local u35 = useCallback_2(
        function() -- Line: 95; upvalues: u29 (val), SwitchServerTelemetry (upval), a1 (val)
            if u29.current then
                return
            end

            u29.current = true
            SwitchServerTelemetry.sendSwitchServerConfirmationActions({event_type = "cancel"})
            a1.setSwitchServerConfirmationOpen(false)
        end,
        v4
    )
    local v5 = {u35}

    React.useEffect(
        function() -- Line: 108; upvalues: ContextActionService (upval), u35 (val)
            local v1 = ContextActionService
            local Escape = Enum.KeyCode.Escape
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "SwitchServerConfirmationCloseOnBack",
                function(a1, a2) -- Line: 109; upvalues: u35 (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u35()
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Escape,
                ButtonB
            )

            return function() -- Line: 117; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("SwitchServerConfirmationCloseOnBack")
            end
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 122; upvalues: GuiService (upval)
            GuiService:SetMenuIsOpen(true, "SwitchServerConfirmation")
            return function() -- Line: 124; upvalues: GuiService (upval)
                GuiService:SetMenuIsOpen(false, "SwitchServerConfirmation")
            end
        end,
        {}
    )

    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            ref = useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u54,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 129
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u35 (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 132; upvalues: u35 (upval)
                                u35()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    {u35}
                ),
            }),
            size = DialogSize.Small,
            onClose = u35,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = v1.body}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = v1.confirm,
                            variant = ButtonVariant.Emphasis,
                            onActivated = v3,
                        },
                        {
                            text = v1.cancel,
                            variant = ButtonVariant.Standard,
                            onActivated = u35,
                        },
                    },
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 187
    -- upvalues: React (val), ReactFocusNavigation (val), SwitchServerConfirmationDialog (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 188; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 192; upvalues: u5 (val)
            return function() -- Line: 193; upvalues: u5 (upval)
                u5:teardown()
            end
        end,
        v1
    )

    return React.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = u5},
        React.createElement(SwitchServerConfirmationDialog, a1)
    )
end)