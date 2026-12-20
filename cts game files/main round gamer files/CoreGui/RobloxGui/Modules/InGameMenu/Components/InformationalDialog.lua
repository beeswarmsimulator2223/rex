-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InformationalDialog
-- Decompile time: 12.59 ms

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Core.Style.withStyle
local Parent = script.Parent.Parent
local Flags = Parent.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local Constants = require(Parent.Resources.Constants)
local Assets = require(Parent.Resources.Assets)
local ThemedTextLabel = require(script.Parent.ThemedTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local v1 = Roact.PureComponent:extend("InformationalDialog")
v1.validateProps = t.strictInterface({
    bodyText = t.string,
    confirmText = t.string,
    titleText = t.string,
    subBodyText = t.optional(t.string),
    iconImage = t.optional(t.union(t.table, t.string)),
    iconSize = t.number,
    onContinueFunc = t.optional(t.callback),
    bindReturnToConfirm = t.boolean,
    blurBackground = t.boolean,
    visible = t.boolean,
    inputType = t.optional(t.string),
})
v1.defaultProps = {blurBackground = false, iconSize = 64}

function v1.init(a1) -- Line: 66; upvalues: Roact (val)
    a1.state = {isRooted = false, show = true}

    function a1.onAncestryChanged(a1_2) -- Line: 72; upvalues: a1 (val)
        if a1_2:IsDescendantOf(game) then
            a1:setState({isRooted = true})
        end
    end

    a1.confirmButtonRef = Roact.createRef()
    a1.buttonContainerRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 83
    -- upvalues: withStyle (val), GetTextSize (val), GetFFlagIGMGamepadSelectionHistory (val), Roact (val)
    -- upvalues: CoreGui (val), ImageSetLabel (val), Assets (val), ThemedTextLabel (val), Button (val), ButtonType (val)
    -- upvalues: RunService (val), FocusHandler (val), Constants (val), GuiService (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 86
        -- upvalues: props (val), GetTextSize (upval), GetFFlagIGMGamepadSelectionHistory (upval), a1 (val)
        -- upvalues: Roact (upval), CoreGui (upval), ImageSetLabel (upval), Assets (upval), ThemedTextLabel (upval)
        -- upvalues: Button (upval), ButtonType (upval), RunService (upval), FocusHandler (upval), Constants (upval)
        -- upvalues: GuiService (upval)
        local v1 = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
        local bodyText = props.bodyText
        local Y = (GetTextSize(
            bodyText,
            v1,
            a1_2.Tokens.Typography.BodyLarge.Font,
            Vector2.new(295, (1 / 0)),
            {addTemporaryPadding = false}
        )).Y
        local Y_2 = (GetTextSize(
            props.subBodyText,
            v1,
            a1_2.Tokens.Typography.BodyLarge.Font,
            Vector2.new(295, (1 / 0)),
            {addTemporaryPadding = false}
        )).Y
        local v2 = math.max(Y, v1 * 2) + 20
        local v3 = math.max(Y_2, v1 * 2) + 20
        local v4 = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            v4 = not a1.props.visible
        end

        local createElement = Roact.createElement
        local Portal = Roact.Portal
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {DisplayOrder = 8, IgnoreGuiInset = true, OnTopOfCoreBlur = props.blurBackground}
        local visible = props.visible and a1.state.show
        v6.Enabled = visible
        v6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local v7 = {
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
        local v8 = ImageSetLabel
        local v9 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = Assets.Images.RoundedRect.Image,
            ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
            ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            ScaleType = Assets.Images.RoundedRect.ScaleType,
            Size = UDim2.new(0, 335, 0, v2 + 49 + v3 + 36 + 70 + props.iconSize),
            SliceCenter = Assets.Images.RoundedRect.SliceCenter,
        }
        local v10 = {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 20),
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
            Icon = Roact.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = props.iconImage,
                    Size = UDim2.new(0, props.iconSize, 0, props.iconSize),
                }
            ),
            Title = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header1",
                    themeKey = "TextEmphasis",
                    LayoutOrder = 2,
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
            SpaceContainer = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 10)}
            ),
            BodyTextContainer = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 5, Size = UDim2.new(1, 0, 0, v2)},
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
            SubBodyTextContainer = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 6, Size = UDim2.new(1, 0, 0, v3)},
                {
                    BodyText = Roact.createElement(
                        ThemedTextLabel,
                        {
                            TextWrapped = true,
                            Size = UDim2.new(1, 0, 1, 0),
                            Text = props.subBodyText,
                        }
                    ),
                }
            ),
            SpaceContainer2 = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 7, Size = UDim2.new(1, 0, 0, 10)}
            ),
        }
        local createElement_16 = Roact.createElement
        local v11 = {BackgroundTransparency = 1, LayoutOrder = 8, Size = UDim2.new(1, 0, 0, 36)}
        v11[Roact.Ref] = a1.buttonContainerRef
        v11[Roact.Event.AncestryChanged] = a1.onAncestryChanged
        local v12 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 20),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local createElement_18 = Roact.createElement
        local v13 = Button
        local v14 = {
            buttonType = ButtonType.PrimarySystem,
            layoutOrder = 1,
            size = UDim2.new(1, -5, 1, 0),
            text = props.confirmText,
            onActivated = function() -- Line: 238; upvalues: a1 (upval), RunService (upval)
                a1:setState({show = false})

                if a1.props.onContinueFunc then
                    a1.props.onContinueFunc()
                end

                RunService:SetRobloxGuiFocused(false)
            end,
        }
        v14[Roact.Ref] = a1.confirmButtonRef
        v12.ConfirmButton = createElement_18(v13, v14)
        v10.ButtonContainer = createElement_16("Frame", v11, v12)
        v7.DialogMainFrame = createElement_4(v8, v9, v10)
        v5.InGameMenuInformationalDialog = createElement_2("ScreenGui", v6, v7)
        local createElement_19 = Roact.createElement
        v6 = {}
        local isRooted = a1.state.isRooted
            and a1.props.visible
                and a1.props.inputType == Constants.InputType.Gamepad
        v6.isFocused = isRooted
        v6.shouldForgetPreviousSelection = v4

        function v6.didFocus() -- Line: 257; upvalues: GuiService (upval), a1 (upval)
            GuiService:RemoveSelectionGroup("InGameMenuModalButtonsSelectionParent")
            GuiService:AddSelectionParent("InGameMenuModalButtonsSelectionParent", (a1.buttonContainerRef:getValue()))

            GuiService.SelectedCoreObject = a1.confirmButtonRef:getValue()
        end

        v5.FocusHandler = createElement_19(FocusHandler, v6)

        return createElement(
            Portal,
            {target = CoreGui},
            v5
        )
    end)
end

function v1:updateBlur() -- Line: 268; upvalues: RunService (val)
    RunService:SetRobloxGuiFocused(self.props.blurBackground and self.props.visible)
end

function v1:bindActions() -- Line: 273; upvalues: ContextActionService (val)
    if self.props.bindReturnToConfirm then
        local Return = Enum.KeyCode.Return
        ContextActionService:BindCoreAction(
            "InGameMenuModalConfirm",
            function(a1, a2, a3) -- Line: 274; upvalues: self (val)
                if a2 == Enum.UserInputState.Begin then
                    self.props.onConfirm()
                end
            end,
            false,
            Return
        )
    end
end

function v1.unbindActions(a1) -- Line: 285; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("InGameMenuModalConfirm")
end

function v1.didMount(a1) -- Line: 289
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
    end
end

function v1.didUpdate(a1) -- Line: 297
    a1:updateBlur()

    if a1.props.visible then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 307; upvalues: RunService (val)
    if a1.props.blurBackground then
        RunService:SetRobloxGuiFocused(false)
    end

    a1:unbindActions()
end

return v1