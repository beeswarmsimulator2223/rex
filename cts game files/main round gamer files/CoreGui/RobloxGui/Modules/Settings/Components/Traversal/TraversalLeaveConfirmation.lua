-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Traversal.TraversalLeaveConfirmation
-- Decompile time: 6.42 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local DataHydration = require(CorePackages.Workspace.Packages.DataHydration)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Localization = require(CorePackages.Workspace.Packages.Localization)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local View = Foundation.View
local getGameInfoStore = DataHydration.Game.getGameInfoStore
local Traversal = CoreScriptsRoactCommon.Traversal
local Constants = Traversal.Constants
local TeleportLeaveConfirmation = Traversal.TeleportLeaveConfirmation
local useLocalization = Localization.Hooks.useLocalization
local GetInputModeStore = Responsive.GetInputModeStore
local Input = Responsive.Input

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: React (val), useLocalization (val), SignalsReact (val), getGameInfoStore (val), Signals (val)
    -- upvalues: UserInputService (val), GetInputModeStore (val), Input (val), Constants (val)
    -- upvalues: ContextActionService (val), GuiService (val), View (val), TeleportLeaveConfirmation (val)
    -- types: a1: table
    local name
    local u4 = React.useRef(nil)
    local v1 = useLocalization({previous = "CoreScripts.TopBar.Traversal.BackButtonDefault"})
    local v2 = SignalsReact.useSignalState((getGameInfoStore(false)).getAndFetchGameInfo((tostring(a1.universeId))).data)
    local u21 = nil

    if typeof(v2) ~= "table" then
        name = v1.previous
    else
        name = v2.name
        u21 = tonumber(v2.rootPlaceId)
    end

    local useCallback = React.useCallback
    local v3 = {a1.onCancel}
    local u37 = useCallback(
        function(a1_2, a2) -- Line: 53; upvalues: a1 (val)
            if a2 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            a1.onCancel()

            return Enum.ContextActionResult.Sink
        end,
        v3
    )
    local v4 = {u21}

    React.useEffect(
        function()
            -- Line: 61
            -- upvalues: Signals (upval), UserInputService (upval), GetInputModeStore (upval), Input (upval), u21 (ref)
            -- upvalues: Constants (upval), ContextActionService (upval), u37 (val), GuiService (upval), u4 (val)
            local u3 = Signals.createEffect(function(a1)
                -- Line: 62
                -- upvalues: UserInputService (upval), GetInputModeStore (upval), Input (upval), u21 (upval)
                -- upvalues: Constants (upval), ContextActionService (upval), u37 (upval), GuiService (upval)
                -- upvalues: u4 (upval)
                local LastInputType = UserInputService:GetLastInputType()
                local v1 = GetInputModeStore(a1).getLastInputType(a1)
                local v2 = true

                if v1 ~= Input.Directional then
                    v2 = false

                    if v1 == Input.Pointer then
                        v2 = LastInputType == Enum.UserInputType.Keyboard
                    end
                end

                if u21 ~= nil then
                    local v3 = u21

                    if Constants.NO_PLACE_ID < v3 then
                        if not v2 then
                            return
                        end

                        v3 = ContextActionService
                        local Gamepad1 = Enum.UserInputType.Gamepad1

                        v3:BindCoreAction(
                            "FREEZE_CONTROLLER",
                            function() -- Line: 68
                            end,
                            false,
                            Gamepad1
                        )

                        ContextActionService:BindCoreAction("EXIT_DIALOG", u37, false, Enum.KeyCode.ButtonB)

                        GuiService.SelectedCoreObject = u4.current

                        return
                    end
                end

                if v2 then
                    ContextActionService:UnbindCoreAction("FREEZE_CONTROLLER")
                    ContextActionService:UnbindCoreAction("EXIT_DIALOG")
                end
            end)
            return function() -- Line: 79; upvalues: u3 (val)
                u3()
            end
        end,
        v4
    )

    return a1.isDialogOpen
        and u21
            and React.createElement(
                "ScreenGui",
                {
                    DisplayOrder = 10,
                    IgnoreGuiInset = true,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {
                    NoEscapeZone = React.createElement(
                        View,
                        {
                            tag = "auto-xy size-full",
                            selectionGroup = {
                                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                            },
                        },
                        {
                            Dialog = React.createElement(
                                TeleportLeaveConfirmation,
                                {
                                    onCancel = a1.onCancel,
                                    onClose = a1.onClose,
                                    placeId = u21,
                                    teleportName = name,
                                    source = a1.source,
                                    ref = u4,
                                }
                            ),
                        }
                    ),
                }
            )
end)