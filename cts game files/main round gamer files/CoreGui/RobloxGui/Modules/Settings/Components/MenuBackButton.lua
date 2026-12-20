-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.MenuBackButton
-- Decompile time: 9.25 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local Utility = require(RobloxGui.Modules.Settings.Utility)
local BackButtonController = require(RobloxGui.Modules.Settings.BackButtonController)
local v1 = Roact.PureComponent:extend("MenuBackButton")
local u76 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u76 then
    u76 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local Theme = require(RobloxGui.Modules.Settings.Theme)
v1.validateProps = t.strictInterface({
    HubBar = t.instanceOf("ImageLabel"),
    backEnabled = t.boolean,
    BackBarRef = t.optional(t.table),
    LayoutOrder = t.optional(t.integer),
})
v1.defaultProps = {backEnabled = BackButtonController.hasReturnUniverse()}

function v1.init(a1) -- Line: 39; upvalues: BackButtonController (val), Roact (val)
    a1:setState({text = BackButtonController.getMenuText()})

    local v1, v2 = Roact.createBinding(nil)
    a1.sizeBinding = v1
    a1.updateSizeBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.sizeConstraintBinding = v1
    a1.updateSizeConstraintBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.visibleBinding = v1
    a1.updateVisibleBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.buttonHeightBinding = v1
    a1.updateButtonHeightBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.textSizeBinding = v1
    a1.updateTextSizeBinding = v2
    v1, v2 = Roact.createBinding(nil)
    a1.textSizeConstraintBinding = v1
    a1.updateTextSizeConstraintBinding = v2
    a1.textLabelRef = Roact.createRef()
end

function v1.didMount(a1) -- Line: 53
    a1.updateSizeBinding(a1.props.HubBar.Size)
    a1.updateVisibleBinding(a1.props.HubBar.Visible)
    a1:updateViewport()
end

function v1.didUpdate(a1, a2) -- Line: 59
    if a1.props.HubBar ~= a2.HubBar then
        a1.updateSizeBinding(a1.props.HubBar.Size)
        a1.updateVisibleBinding(a1.props.HubBar.Visible)
    end
end

function v1:updateViewport() -- Line: 66; upvalues: Theme (val), Utility (val), u76 (val)
    local v1 = Theme.textSize(24)

    if Utility:IsSmallTouchScreen() then
        v1 = Theme.textSize(18)
    elseif u76 then
        v1 = Theme.textSize(36)
    end

    self.updateTextSizeConstraintBinding(v1)

    local v2 = Utility:IsPortrait()
    local LargeButtonHeight = if not u76 then Theme.LargeButtonHeight else 120

    if v2 or Utility:IsSmallTouchScreen() then
        LargeButtonHeight = Theme.ButtonHeight
        v1 = v2 and Theme.textSize(16) or Theme.textSize(24)
    end

    self.updateTextSizeBinding(v1)
    self.updateButtonHeightBinding(LargeButtonHeight)

    if self.textLabelRef:getValue() and self.props.BackBarRef:getValue() then
        local v3 = self.textLabelRef:getValue().AbsolutePosition.X
            - self.props.BackBarRef:getValue().AbsolutePosition.X
        self.updateSizeConstraintBinding(Vector2.new(self.props.BackBarRef:getValue().AbsoluteSize.X - v3, (1 / 0)))
    end
end

function v1.render(a1)
    -- Line: 94
    -- upvalues: Roact (val), ExternalEventConnection (val), Theme (val), BackButtonController (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Foundation (val), ImageSetLabel (val), Images (val)
    local createElement = Roact.createElement
    local v1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0, 0, 0, 0),
        LayoutOrder = a1.props.LayoutOrder,
        Visible = (Roact.joinBindings({a1.state.text, a1.visibleBinding})):map(function(a1_2) -- Line: 104; upvalues: a1 (val)
            local backEnabled = a1.props.backEnabled

            if backEnabled then
                backEnabled = false

                if a1_2[1] ~= nil then
                    backEnabled = a1_2[2]
                end
            end

            return backEnabled
        end),
        Size = Roact.joinBindings({a1.sizeBinding, a1.buttonHeightBinding}):map(function(a1) -- Line: 107
            local v1 = a1[1]
            local v2 = a1[2]

            if v1 and v2 then
                return UDim2.new(UDim.new(v1.X.Scale * 0.5, v1.X.Offset * 0.5), UDim.new(0, v2 + 6))
            end

            return UDim2.new()
        end),
    }
    v1[Roact.Ref] = a1.props.BackBarRef
    local v2 = {
        SizeConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = a1.props.HubBar:GetPropertyChangedSignal("Size"),
                callback = function() -- Line: 123; upvalues: a1 (val)
                    a1.updateSizeBinding(a1.props.HubBar.Size)
                end,
            }
        ),
        VisibleConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = a1.props.HubBar:GetPropertyChangedSignal("Visible"),
                callback = function() -- Line: 129; upvalues: a1 (val)
                    a1.updateVisibleBinding(a1.props.HubBar.Visible)
                end,
            }
        ),
        ViewportSizeChangedConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
                callback = function() -- Line: 135; upvalues: a1 (val)
                    a1:updateViewport()
                end,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {PaddingBottom = UDim.new(0, 6), PaddingTop = UDim.new(0, 10)}
        ),
    }
    local createElement_6 = Roact.createElement
    local v3 = {
        Image = "",
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.color("DefaultButton"),
        BackgroundTransparency = Theme.transparency("DefaultButton", 1),
        Position = UDim2.new(0, 0, 0, 0),
        Size = a1.buttonHeightBinding:map(function(a1) -- Line: 149
            if a1 then
                return UDim2.new(0, 0, 0, a1)
            end

            return UDim2.new()
        end),
        AutomaticSize = Enum.AutomaticSize.X,
        ScaleType = Enum.ScaleType.Stretch,
        SliceCenter = Rect.new(8, 6, 46, 44),
    }

    v3[Roact.Event.MouseEnter] = function(a1) -- Line: 159; upvalues: Theme (upval)
        a1.BackgroundColor3 = Theme.color("DefaultButtonHover")
        a1.BackgroundTransparency = Theme.transparency("DefaultButtonHover")
    end

    v3[Roact.Event.MouseLeave] = function(a1) -- Line: 163; upvalues: Theme (upval)
        a1.BackgroundColor3 = Theme.color("DefaultButton")
        a1.BackgroundTransparency = Theme.transparency("DefaultButton")
    end

    v3[Roact.Event.Activated] = function(a1) -- Line: 167; upvalues: BackButtonController (upval)
        BackButtonController.initiateBackButtonTeleport(Enum.AdTeleportMethod.InGameMenuBackButton)
    end

    local v4 = {
        UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = Theme.DefaultCornerRadius}
        ),
        UIStroke = Roact.createElement(
            "UIStroke",
            {
                Color = Theme.color("DefaultButtonStroke"),
                Transparency = Theme.transparency("DefaultButtonStroke"),
                Thickness = Theme.DefaultStokeThickness,
            }
        ),
    }
    local createElement_9 = Roact.createElement
    local v5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 4, 0, 0),
    }
    local v6 = {
        UIPadding = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 12)}
        ),
        Container = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v7 = if not FFlagCoreUiMigrateUIBloxToFoundation then
        Roact.createElement(
            ImageSetLabel,
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = Images["icons/actions/cycleLeft"],
                Size = UDim2.new(1, 0, 0.75, 0),
            },
            {
                UIAspectRatioConstraint = Roact.createElement(
                    "UIAspectRatioConstraint",
                    {}
                ),
            }
        )
    else
        Roact.createElement(
            Foundation.Icon,
            {
                name = "icons/actions/cycleLeft",
                LayoutOrder = 1,
                size = Foundation.Enums.IconSize.Large,
            }
        )
    v6.ImageLabel = v7
    local createElement_14 = Roact.createElement
    local v8 = {
        Text = a1.state.text,
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextYAlignment = Enum.TextYAlignment.Center,
        Font = Theme.font(Enum.Font.SourceSansBold, "Bold"),
        TextSize = a1.textSizeBinding,
        TextScaled = true,
        TextWrapped = true,
        LayoutOrder = 2,
    }
    v8[Roact.Ref] = a1.textLabelRef
    v6.TextLabel = createElement_14(
        "TextLabel",
        v8,
        {
            UITextSizeConstraint = Roact.createElement(
                "UITextSizeConstraint",
                {MaxTextSize = a1.textSizeConstraintBinding}
            ),
            UISizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = a1.sizeConstraintBinding}
            ),
        }
    )
    v4.Frame = createElement_9("Frame", v5, v6)
    v2.ImageButton = createElement_6("ImageButton", v3, v4)

    return createElement("Frame", v1, v2)
end

return v1