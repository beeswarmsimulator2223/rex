-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ConfirmationDialog
-- Decompile time: 8.13 ms

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local Assets = require(Parent.Resources.Assets)
local FFlagIGMDialogButtonsUseUIBloxButton = require(Parent.Flags.FFlagIGMDialogButtonsUseUIBloxButton)
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local v1 = Roact.PureComponent:extend("ConfirmationDialog")
v1.validateProps = t.strictInterface({
    bodyText = t.string,
    cancelText = t.string,
    confirmText = t.string,
    titleText = t.string,
    bindReturnToConfirm = t.boolean,
    onCancel = t.callback,
    onConfirm = t.callback,
    blurBackground = t.boolean,
    visible = t.boolean,
    inputType = t.optional(t.string),
})
v1.defaultProps = {
    bodyText = "This is some body text. It will wrap when needed.",
    cancelText = "Cancel",
    confirmText = "Confirm",
    titleText = "Dialog Title",
    blurBackground = false,
}

function v1.init(a1) -- Line: 60; upvalues: Roact (val)
    a1.state = {isRooted = false}

    function a1.onAncestryChanged(a1_2) -- Line: 65; upvalues: a1 (val)
        if a1_2:IsDescendantOf(game) then
            a1:setState({isRooted = true})
        end
    end

    a1.confirmButtonRef = Roact.createRef()
    a1.buttonContainerRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 76
    -- upvalues: withFoundationOrUIBloxStyle (val), GetTextSize (val), Roact (val), CoreGui (val), Constants (val)
    -- upvalues: ImageSetLabel (val), Assets (val), ThemedTextLabel (val), Button (val), ButtonType (val)
    -- upvalues: FFlagIGMDialogButtonsUseUIBloxButton (val), FocusHandler (val), GuiService (val)
    local props = a1.props
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 79
            return {
                Tokens = a1,
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    BackgroundUIDefault = {
                        Color = a1.Color.Surface.Surface_300.Color3,
                        Transparency = a1.Color.Surface.Surface_300.Transparency,
                    },
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 104
            -- upvalues: props (val), GetTextSize (upval), Roact (upval), CoreGui (upval), Constants (upval)
            -- upvalues: ImageSetLabel (upval), Assets (upval), ThemedTextLabel (upval), a1 (val), Button (upval)
            -- upvalues: ButtonType (upval), FFlagIGMDialogButtonsUseUIBloxButton (upval), FocusHandler (upval)
            -- upvalues: GuiService (upval)
            local v1 = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
            local bodyText = props.bodyText
            local v2 = math.max(
                (GetTextSize(
                    bodyText,
                    v1,
                    a1_2.Tokens.Typography.BodyLarge.Font,
                    Vector2.new(295, (1 / 0)),
                    {addTemporaryPadding = false}
                )).Y,
                v1 * 2
            )
                + 20
                + 20
            local createElement = Roact.createElement
            local Portal = Roact.Portal
            local v3 = {}
            local createElement_2 = Roact.createElement
            local v4 = {
                IgnoreGuiInset = true,
                DisplayOrder = Constants.DisplayOrder.ConfirmationDialog,
                OnTopOfCoreBlur = props.blurBackground,
                Enabled = props.visible,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            }
            local v5 = {
                Overlay = Roact.createElement(
                    "TextButton",
                    {
                        AutoButtonColor = false,
                        BorderSizePixel = 0,
                        Text = "",
                        BackgroundColor3 = a1_2.Theme.Overlay.Color,
                        BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
                        Size = UDim2.new(1, 0, 1, 0),
                    }
                ),
            }
            local createElement_4 = Roact.createElement
            local v6 = {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = Assets.Images.RoundedRect.Image,
                ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
                ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                ScaleType = Assets.Images.RoundedRect.ScaleType,
                Size = UDim2.new(0, 335, 0, v2 + 49 + 36 + 20),
                SliceCenter = Assets.Images.RoundedRect.SliceCenter,
            }
            local v7 = {
                Padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = UDim.new(0, 20),
                        PaddingLeft = UDim.new(0, 20),
                        PaddingRight = UDim.new(0, 20),
                    }
                ),
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                Title = Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Header1",
                        themeKey = "TextEmphasis",
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, 48),
                        Text = props.titleText,
                    }
                ),
                Divider = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        LayoutOrder = 3,
                        BackgroundColor3 = a1_2.Theme.Divider.Color,
                        BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                        Size = UDim2.new(0.8, 0, 0, 1),
                    }
                ),
                BodyTextContainer = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 4,
                        Size = UDim2.new(1, 0, 0, v2),
                    },
                    {
                        BodyText = Roact.createElement(
                            ThemedTextLabel,
                            {
                                TextWrapped = true,
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = props.bodyText,
                            }
                        ),
                    }
                ),
            }
            local createElement_11 = Roact.createElement
            local v8 = {BackgroundTransparency = 1, LayoutOrder = 5, Size = UDim2.new(1, 0, 0, 36)}
            v8[Roact.Ref] = a1.buttonContainerRef
            v8[Roact.Event.AncestryChanged] = a1.onAncestryChanged
            local v9 = {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 10),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local createElement_13 = Roact.createElement
            local v10 = {
                layoutOrder = 1,
                buttonType = ButtonType.Secondary,
                size = UDim2.new(0.5, -5, 1, 0),
                text = props.cancelText,
                onActivated = props.onCancel,
                DO_NOT_USE_useUIBloxButton = if not FFlagIGMDialogButtonsUseUIBloxButton then nil else true,
            }
            v9.CancelButton = createElement_13(Button, v10)
            local createElement_14 = Roact.createElement
            v10 = {
                buttonType = ButtonType.PrimarySystem,
                layoutOrder = 2,
                size = UDim2.new(0.5, -5, 1, 0),
                text = props.confirmText,
                onActivated = props.onConfirm,
            }
            v10[Roact.Ref] = a1.confirmButtonRef
            v10.DO_NOT_USE_useUIBloxButton = if not FFlagIGMDialogButtonsUseUIBloxButton then nil else true
            v9.ConfirmButton = createElement_14(Button, v10)
            v7.ButtonContainer = createElement_11("Frame", v8, v9)
            v5.DialogMainFrame = createElement_4(ImageSetLabel, v6, v7)
            v3.InGameMenuConfirmationDialog = createElement_2("ScreenGui", v4, v5)
            local createElement_15 = Roact.createElement
            v4 = {}
            local isRooted = a1.state.isRooted
                and a1.props.visible
                    and a1.props.inputType == Constants.InputType.Gamepad
            v4.isFocused = isRooted

            function v4.didFocus() -- Line: 225; upvalues: GuiService (upval), a1 (upval)
                GuiService:RemoveSelectionGroup("InGameMenuModalButtonsSelectionParent")
                GuiService:AddSelectionParent("InGameMenuModalButtonsSelectionParent", (a1.buttonContainerRef:getValue()))

                GuiService.SelectedCoreObject = a1.confirmButtonRef:getValue()
            end

            v3.FocusHandler = createElement_15(FocusHandler, v4)

            return createElement(
                Portal,
                {target = CoreGui},
                v3
            )
        end
    )
end

function v1:updateBlur() -- Line: 236; upvalues: RunService (val)
    RunService:SetRobloxGuiFocused(self.props.blurBackground and self.props.visible)
end

function v1:bindActions() -- Line: 242; upvalues: ContextActionService (val)
    if self.props.bindReturnToConfirm then
        local Return = Enum.KeyCode.Return
        ContextActionService:BindCoreAction(
            "InGameMenuModalConfirm",
            function(a1, a2, a3) -- Line: 243; upvalues: self (val)
                if a2 == Enum.UserInputState.Begin then
                    self.props.onConfirm()
                end
            end,
            false,
            Return
        )
    end

    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "InGameMenuModalCancel",
        function(a1, a2, a3) -- Line: 253; upvalues: self (val)
            if a2 == Enum.UserInputState.Begin then
                self.props.onCancel()
            end
        end,
        false,
        Escape
    )
end

function v1.unbindActions(a1) -- Line: 262; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("InGameMenuModalConfirm")
    ContextActionService:UnbindCoreAction("InGameMenuModalCancel")
end

function v1.didMount(a1) -- Line: 267
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
    end
end

function v1.didUpdate(a1) -- Line: 275
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 285; upvalues: RunService (val)
    if a1.props.blurBackground then
        RunService:SetRobloxGuiFocused(false)
    end

    a1:unbindActions()
end

return v1