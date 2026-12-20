-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.LoadingOverlay
-- Decompile time: 4.88 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)

require(Parent_2.React)

local Otter = require(Parent_2.Otter)
local UIBlox = require(Parent_2.UIBlox)
local Foundation = require(Parent_2.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Core.Style.withStyle
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local LoadingOverlayState = require(Parent_3.LoadingOverlayState)
local v1 = Roact.Component:extend(script.Name)
local u40 = {dampingRatio = 1, frequency = 1}

function v1.init(a1) -- Line: 37; upvalues: Roact (val), Otter (val), u40 (val)
    local v1, v2 = Roact.createBinding(0)
    a1.motor = Otter.createSingleMotor(0)

    a1.motor:start()
    a1.motor:onStep(v2)

    a1.animationProgress = v1
    a1.motor:setGoal((Otter.spring(if a1.props.loadingState == nil then 0 else 1, u40)))
end

function v1.getLoadingMessage(a1, a2, a3)
    -- Line: 49
    -- upvalues: LoadingOverlayState (val)
    -- types: a1: table, a2: table
    if a3 == LoadingOverlayState.PurchasingItem then
        return a2.PurchasingItem
    end

    if a3 == LoadingOverlayState.PurchasingRobux then
        return a2.PurchasingRobux
    end

    if a3 == LoadingOverlayState.WaitingForPurchase then
        return a2.WaitingForPurchase
    end

    if a3 == LoadingOverlayState.WaitingForRobux then
        return a2.WaitingForRobux
    end

    return nil
end

function v1.didUpdate(a1, a2, a3) -- Line: 62; upvalues: Otter (val), u40 (val); types: a1: table, a2: table
    local props = a1.props

    if a2.loadingState ~= props.loadingState then
        a1.motor:setGoal((Otter.spring(if props.loadingState == nil then 0 else 1, u40)))
    end
end

function v1.willUnmount(a1) -- Line: 70
    a1.motor:destroy()
end

function v1.render(a1) -- Line: 74; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                PurchasingItem = {key = "IAPExperience.Loading.Text.PurchasingItem"},
                PurchasingRobux = {key = "IAPExperience.Loading.Text.PurchasingRobux"},
                WaitingForPurchase = {key = "IAPExperience.Loading.Text.WaitingForPurchase"},
                WaitingForRobux = {key = "IAPExperience.Loading.Text.WaitingForRobux"},
            },
            render = function(a1_2) -- Line: 90; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 96
    -- upvalues: LoadingOverlayState (val), withStyle (val), Roact (val), Loading (val), IconSize (val)
    -- upvalues: normalizeFontFace (val)
    -- types: self: table, a2: table
    local props = self.props
    local u9 = false

    if props.loadingState ~= LoadingOverlayState.None then
        u9 = props.loadingState ~= nil
    end

    local u17 = self:getLoadingMessage(a2, props.loadingState)

    return withStyle(function(a1)
        -- Line: 102
        -- upvalues: Roact (upval), self (val), props (val), u9 (val), Loading (upval), IconSize (upval), u17 (val)
        -- upvalues: normalizeFontFace (upval)
        local Theme = a1.Theme
        local Font = a1.Font
        local createElement = Roact.createElement
        local v1 = {BackgroundColor3 = Theme.BackgroundUIContrast.Color}
        v1.BackgroundTransparency = self.animationProgress:map(function(a1)
            -- Line: 107
            -- upvalues: props (upval), Theme (val)
            if not props.showOverlay then
                return 1
            end

            if props.shouldAnimate then
                return 1 - (1 - Theme.BackgroundUIContrast.Transparency) * a1
            end

            return Theme.BackgroundUIContrast.Transparency
        end)
        v1.Size = UDim2.new(1, 0, 1, 0)
        v1.Visible = props.showOverlay
        local v2 = {
            StopPropagationOverlay = Roact.createElement(
                "TextButton",
                {
                    Active = false,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Selectable = false,
                    Text = "",
                    ZIndex = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v3 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 1, 0),
        }
        local v4 = {}
        local createElement_4 = Roact.createElement
        local v5 = {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20),
        }
        v5[Roact.Change.AbsoluteContentSize] = self.onListLayoutAbsoluteContentSizeChanged
        v4.Layout = createElement_4("UIListLayout", v5)
        local v6 = u9
            and Roact.createElement(
                Loading,
                {
                    size = IconSize.Large,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                }
            )
            or nil
        v4.Spinner = v6
        v6 = u17
            and Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                    Text = u17,
                    TextSize = Font.BaseSize * Font.Body.RelativeSize,
                    TextColor3 = Theme.TextDefault.Color,
                    TextTransparency = Theme.TextDefault.Transparency,
                }
            )
            or nil
        v4.PreText = v6
        v2.MiddleContent = createElement_3("Frame", v3, v4)
        v2.Children = Roact.createElement(
            "Frame",
            {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
            self.props[Roact.Children]
        )

        return createElement("Frame", v1, v2)
    end)
end

return v1