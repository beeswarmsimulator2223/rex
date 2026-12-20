-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.HeadsetMenu.DisconnectedDialog
-- Decompile time: 7.06 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local FitFrame = require(CorePackages.Packages.FitFrame)
local FitFrameVertical = FitFrame.FitFrameVertical
local FitTextLabel = FitFrame.FitTextLabel
local UIBlox = require(CorePackages.Packages.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Core.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Modules = CoreGui.RobloxGui.Modules
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local InGameMenuConstants = require(Modules.InGameMenuConstants)
local u65 = Images["icons/status/alert"]
local v1 = Roact.PureComponent:extend("DisconnectedDialog")
v1.validateProps = t.strictInterface({
    visible = t.boolean,
    onConfirm = t.callback,
    screenSize = t.Vector2,
    guiService = t.optional(t.union(t.instanceOf("GuiService"), t.table)),
})
v1.defaultProps = {guiService = GuiService}

function v1.init(a1) -- Line: 50
    a1.guiService = a1.props.guiService

    function a1.onConfirmBindingAction(a1_2, a2, a3) -- Line: 53; upvalues: a1 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        a1.props.onConfirm()

        return Enum.ContextActionResult.Sink
    end
end

function v1.render(a1)
    -- Line: 64
    -- upvalues: withStyle (val), RobloxTranslator (val), Roact (val), InteractiveAlert (val), FitFrameVertical (val)
    -- upvalues: ImageSetLabel (val), u65 (val), FitTextLabel (val), ButtonType (val), CoreGui (val)
    -- upvalues: InGameMenuConstants (val)
    return withStyle(function(a1_2)
        -- Line: 65
        -- upvalues: RobloxTranslator (upval), Roact (upval), InteractiveAlert (upval), FitFrameVertical (upval)
        -- upvalues: ImageSetLabel (upval), u65 (upval), FitTextLabel (upval), ButtonType (upval), a1 (val)
        -- upvalues: CoreGui (upval), InGameMenuConstants (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = RobloxTranslator:FormatByKey("InGame.ConnectionError.Heading.VRDisconnected")
        local u12 = RobloxTranslator:FormatByKey("InGame.ConnectionError.Message.RestartApp")

        return Roact.createElement(
            Roact.Portal,
            {target = CoreGui},
            {
                HeadsetDisconnectedDialog = Roact.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        OnTopOfCoreBlur = true,
                        DisplayOrder = InGameMenuConstants.DisplayOrder.HeadsetDisconnectedDialog,
                        Enabled = a1.props.visible,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                    },
                    {
                        Overlay = Roact.createElement(
                            "Frame",
                            {
                                Active = true,
                                BorderSizePixel = 0,
                                BackgroundColor3 = Theme.Overlay.Color,
                                BackgroundTransparency = Theme.Overlay.Transparency,
                                Size = UDim2.fromScale(1, 1),
                            },
                            {
                                Alert = Roact.createElement(
                                    InteractiveAlert,
                                    {
                                        title = v1,
                                        middleContent = function()
                                            -- Line: 75
                                            -- upvalues: Roact (upval), FitFrameVertical (upval), ImageSetLabel (upval)
                                            -- upvalues: u65 (upval), FitTextLabel (upval), Font (val), u12 (val)
                                            -- upvalues: Theme (val)
                                            return Roact.createElement(
                                                FitFrameVertical,
                                                {
                                                    BackgroundTransparency = 1,
                                                    width = UDim.new(1, 0),
                                                    FillDirection = Enum.FillDirection.Vertical,
                                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                                    contentPadding = UDim.new(0, 24),
                                                },
                                                {Icon = Roact.createElement(
                                                    ImageSetLabel,
                                                    {
                                                        LayoutOrder = 1,
                                                        BackgroundTransparency = 1,
                                                        ImageTransparency = 0,
                                                        Position = UDim2.new(0, 5, 0, 5),
                                                        Size = UDim2.fromOffset(40, 40),
                                                        Image = u65,
                                                    }
                                                ), BodyText = Roact.createElement(
                                                    FitTextLabel,
                                                    {
                                                        LayoutOrder = 2,
                                                        BackgroundTransparency = 1,
                                                        width = FitTextLabel.Width.FitToText,
                                                        Font = Font.Body.Font,
                                                        Text = u12,
                                                        TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                                        TextColor3 = Theme.TextDefault.Color,
                                                    }
                                                )}
                                            )
                                        end,
                                        buttonStackInfo = {
                                            buttons = {
                                                {buttonType = ButtonType.PrimarySystem, props = {onActivated = a1.props.onConfirm, text = RobloxTranslator:FormatByKey("InGame.ConnectionError.Action.Restart")}},
                                            },
                                        },
                                        screenSize = a1.props.screenSize,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end)
end

function v1:bindActions() -- Line: 144; upvalues: ContextActionService (val)
    local ButtonStart = Enum.KeyCode.ButtonStart
    local Escape = Enum.KeyCode.Escape

    ContextActionService:BindCoreAction(
        "TopBarGamepadDisableMenuShortcut",
        function() -- Line: 148
        end,
        false,
        ButtonStart,
        Escape
    )

    ContextActionService:BindCoreAction("TopBarDialogConfirm", self.onConfirmBindingAction, false, Enum.KeyCode.Return, Enum.KeyCode.ButtonA)
end

function v1.unbindActions(a1) -- Line: 163; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("TopBarGamepadDisableMenuShortcut")
    ContextActionService:UnbindCoreAction("TopBarDialogConfirm")
end

function v1.didMount(a1) -- Line: 168
    if a1.props.visible then
        a1:bindActions()
        a1.guiService:SetMenuIsOpen(true, "HeadsetDisconnectedDialog")
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 175
    if a1.props.visible ~= a2.visible then
        if a1.props.visible then
            a1:bindActions()
            a1.guiService:SetMenuIsOpen(true, "HeadsetDisconnectedDialog")

            return
        end

        a1:unbindActions()
        a1.guiService:SetMenuIsOpen(false, "HeadsetDisconnectedDialog")
    end
end

function v1.willUnmount(a1) -- Line: 187
    a1:unbindActions()
    a1.guiService:SetMenuIsOpen(false, "HeadsetDisconnectedDialog")
end

return v1