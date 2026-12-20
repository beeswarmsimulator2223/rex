-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Components.HeadsetDisconnectDialog
-- Decompile time: 6.28 ms

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local Parent = script:FindFirstAncestor("CoreGuiCommon").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Dialog = Foundation.Dialog
local useLocalization = Localization.Hooks.useLocalization

function HeadsetDisconnectDialog(a1)
    -- Line: 30
    -- upvalues: GuiService (val), VRService (val), useLocalization (val), React (val), ContextActionService (val)
    -- upvalues: Dialog (val), Foundation (val)
    -- types: a1: table
    local mockGuiService = a1.mockGuiService

    if not mockGuiService then
        mockGuiService = GuiService
    end

    local mockVRService = a1.mockVRService

    if not mockVRService then
        mockVRService = VRService
    end

    local v1 = useLocalization({
        titleText = "InGame.ConnectionError.Heading.VRDisconnected",
        bodyText = "InGame.ConnectionError.Message.RestartApp",
        buttonText = "InGame.ConnectionError.Action.Restart",
    })
    local u12, u13 = React.useState(false)

    React.useEffect(
        function() -- Line: 43; upvalues: mockVRService (val), u13 (val)
            local u8 = (mockVRService:GetPropertyChangedSignal("VRDeviceAvailable")):Connect(function(a1)
                -- Line: 44
                -- upvalues: u13 (upval)
                u13(not a1)
            end)
            return function() -- Line: 48; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local u26 = React.useCallback(
        function() -- Line: 53; upvalues: mockGuiService (val)
            local NotificationTypeList = mockGuiService:GetNotificationTypeList()

            if game:GetEngineFeature("EnableLuaControlsRestartApp") then
                mockGuiService:BroadcastNotification("", NotificationTypeList.RESTART_APP)
                return
            end

            mockGuiService:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
        end,
        {}
    )
    local v2 = {u12}

    React.useEffect(
        function() -- Line: 63; upvalues: u12 (val), mockGuiService (val), ContextActionService (upval), u26 (val)
            if not u12 then
                mockGuiService:SetMenuIsOpen(false, "HeadsetDisconnectedDialog")
                ContextActionService:UnbindCoreAction("TopBarGamepadDisableMenuShortcut")
                ContextActionService:UnbindCoreAction("TopBarDialogConfirm")
            else
                mockGuiService:SetMenuIsOpen(true, "HeadsetDisconnectedDialog")

                local v1 = ContextActionService
                local ButtonStart = Enum.KeyCode.ButtonStart
                local Escape = Enum.KeyCode.Escape

                v1:BindCoreAction(
                    "TopBarGamepadDisableMenuShortcut",
                    function() -- Line: 67
                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    ButtonStart,
                    Escape
                )

                v1 = ContextActionService
                local Return = Enum.KeyCode.Return
                local ButtonA = Enum.KeyCode.ButtonA

                v1:BindCoreAction(
                    "TopBarDialogConfirm",
                    function(a1, a2, a3) -- Line: 71; upvalues: u26 (upval)
                        if a2 ~= Enum.UserInputState.Begin then
                            return Enum.ContextActionResult.Pass
                        end

                        u26()

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    Return,
                    ButtonA
                )
            end

            return function() -- Line: 85; upvalues: mockGuiService (upval), ContextActionService (upval)
                mockGuiService:SetMenuIsOpen(false, "HeadsetDisconnectedDialog")
                ContextActionService:UnbindCoreAction("TopBarGamepadDisableMenuShortcut")
                ContextActionService:UnbindCoreAction("TopBarDialogConfirm")
            end
        end,
        v2
    )

    if u12 then
        return (React.createElement(
            Dialog.Root,
            {
                testId = "headset-disconnect-dialog",
                size = Foundation.Enums.DialogSize.Small,
                hasBackdrop = if a1.hasBackdrop == nil then true else a1.hasBackdrop,
                disablePortal = a1.disablePortal,
            },
            {
                DialogTitle = React.createElement(
                    Dialog.Title,
                    {text = v1.titleText}
                ),
                DialogContent = React.createElement(
                    Dialog.Content,
                    nil,
                    {
                        DialogText = React.createElement(
                            Dialog.Text,
                            {Text = v1.bodyText}
                        ),
                    }
                ),
                DialogActions = React.createElement(
                    Dialog.Actions,
                    {
                        actions = {
                            {
                                testId = "restart-button",
                                text = v1.buttonText,
                                variant = Foundation.Enums.ButtonVariant.Emphasis,
                                onActivated = u26,
                            },
                        },
                    }
                ),
            }
        ))
    end

    return nil
end

return React.memo(HeadsetDisconnectDialog)