-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.ModalDialog
-- Decompile time: 8.32 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent
local VirtualKeyboardMonitor = require(Parent.Components.VirtualKeyboardMonitor)
local Assets = require(Parent.Resources.Assets)
local Dependencies = require(Parent.Dependencies)
local Divider = require(Dependencies.Divider)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local withStyle = UIBlox.Core.Style.withStyle
local IconButton = UIBlox.App.Button.IconButton
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local makeBackButton = require(CorePackages.Workspace.Packages.AppHeaderBar).makeBackButton
local v1 = Roact.Component:extend("ModalDialog")
v1.validateProps = t.strictInterface({
    visible = t.boolean,
    screenSize = t.Vector2,
    titleText = t.optional(t.string),
    showCloseButton = t.optional(t.boolean),
    headerBar = t.optional(t.table),
    contents = t.optional(t.table),
    actionButtons = t.optional(t.table),
    onDismiss = t.optional(t.callback),
    onBackButtonActivated = t.optional(t.callback),
})

function v1.init(a1) -- Line: 44; upvalues: VirtualKeyboardMonitor (val)
    a1.virtualKeyboardMonitor = VirtualKeyboardMonitor.getInstance()

    function a1.onOverlayActivated() -- Line: 46; upvalues: a1 (val)
        if a1.virtualKeyboardMonitor:isKeyboardJustOff() then
            return
        end

        a1.props.onDismiss()
    end
end

function v1:renderHeaderBarLeft()
    -- Line: 55
    -- upvalues: Roact (val), IconButton (val), IconSize (val), Images (val), makeBackButton (val)
    local props = self.props

    if props.showCloseButton then
        return function()
            -- Line: 59
            -- upvalues: Roact (upval), IconButton (upval), IconSize (upval), Images (upval), props (val)
            return Roact.createElement(
                IconButton,
                {
                    iconSize = IconSize.Medium,
                    icon = Images["icons/navigation/close"],
                    onActivated = props.onDismiss,
                }
            )
        end
    end

    if props.onBackButtonActivated ~= nil then
        return makeBackButton(props.onBackButtonActivated)
    end

    return function() -- Line: 71
        return nil
    end
end

function v1.renderHeaderBarRight(a1) -- Line: 77
    return function() -- Line: 79
        return nil
    end
end

function v1.render(a1)
    -- Line: 84
    -- upvalues: withStyle (val), Roact (val), ImageSetButton (val), Assets (val), HeaderBar (val), Divider (val)
    local u33, u38
    local props = a1.props
    local u13 = Vector2.new(math.min(props.screenSize.X, 540), (math.min(props.screenSize.Y, 375)))

    if not (props.screenSize.X < 540) then
        u33 = Vector2.new(0.5, 0.5)
        u38 = UDim2.fromScale(0.5, 0.5)
    else
        u33 = Vector2.new(0.5, 1)
        u38 = UDim2.fromScale(0.5, 1)
    end

    local u48 = math.min(230, u13.Y - 49 - 96)

    if not props.actionButtons then
        u48 = u48 + 96
    end

    return (withStyle(function(a1_2)
        -- Line: 106
        -- upvalues: Roact (upval), props (val), a1 (val), ImageSetButton (upval), u33 (ref), Assets (upval), u38 (ref)
        -- upvalues: u13 (val), HeaderBar (upval), Divider (upval), u48 (ref)
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Visible = props.visible,
        }
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            AutoButtonColor = false,
            BackgroundColor3 = a1_2.Theme.Overlay.Color,
            BackgroundTransparency = a1_2.Theme.Overlay.Transparency,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            ZIndex = -10,
        }
        v3[Roact.Event.Activated] = a1.onOverlayActivated
        v2.Overlay = createElement_2("TextButton", v3)
        local createElement_3 = Roact.createElement
        v3 = {
            Active = true,
            BackgroundTransparency = 1,
            AnchorPoint = u33,
            Image = Assets.Images.RoundedRect.Image,
            ImageColor3 = a1_2.Theme.BackgroundUIDefault.Color,
            ImageTransparency = a1_2.Theme.BackgroundUIDefault.Transparency,
            Position = u38,
            ScaleType = Assets.Images.RoundedRect.ScaleType,
            Size = UDim2.fromOffset(u13.X, u13.Y),
            SliceCenter = Assets.Images.RoundedRect.SliceCenter,
        }
        local v4 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_5 = Roact.createElement
        local v5 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 48)}
        local v6 = {}
        local headerBar = props.headerBar
            or Roact.createElement(
                HeaderBar,
                {
                    backgroundTransparency = 1,
                    barHeight = 48,
                    renderLeft = a1:renderHeaderBarLeft(),
                    renderRight = a1:renderHeaderBarRight(),
                    title = props.titleText,
                }
            )
                or nil
        v6.Bar = headerBar
        v4.HeaderBar = createElement_5("Frame", v5, v6)
        v4.Divider = Roact.createElement(
            Divider,
            {LayoutOrder = 2}
        )
        v4.Content = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                ZIndex = 10,
                Size = UDim2.new(1, 0, 0, u48),
            },
            {Contents = props.contents}
        )
        local v7 = props.actionButtons
            and Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 96)},
                {
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 24),
                            PaddingBottom = UDim.new(0, 24),
                            PaddingLeft = UDim.new(0, 24),
                            PaddingRight = UDim.new(0, 24),
                        }
                    ),
                    ActionButtons = props.actionButtons,
                }
            )
            or nil
        v4.ActionBar = v7
        v2.Dialog = createElement_3(ImageSetButton, v3, v4)

        return createElement("Frame", v1, v2)
    end))
end

function v1.bindActions(a1) -- Line: 181; upvalues: ContextActionService (val)
    local Escape = Enum.KeyCode.Escape
    ContextActionService:BindCoreAction(
        "ModalDialogDismiss",
        function(a1_2, a2, a3) -- Line: 182; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1.props.onDismiss()
            end
        end,
        false,
        Escape
    )
end

function v1.unbindActions(a1) -- Line: 190; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("ModalDialogDismiss")
end

function v1.didMount(a1) -- Line: 194
    if a1.props.visible then
        a1:bindActions()
    end
end

function v1.didUpdate(a1) -- Line: 200
    if a1.props.visible then
        a1:bindActions()
        return
    end

    a1:unbindActions()
end

function v1.willUnmount(a1) -- Line: 208
    a1:unbindActions()
end

return v1