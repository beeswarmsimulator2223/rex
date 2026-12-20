-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.ContextualMenu
-- Decompile time: 9.30 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Otter = require(Parent_2.Otter)
local withStyle = require(Parent.Core.Style.withStyle)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local BaseMenu = require(script.Parent.BaseMenu)
local MenuDirection = require(script.Parent.MenuDirection)
local validateButtonProps = require(script.Parent.validateButtonProps)
local validateMotorOptionProps = require(script.Parent.validateMotorOptionProps)
local u52 = {
    open = {targetValue = 1, springParams = {frequency = 4, dampingRatio = 1}},
    close = {targetValue = 0, springParams = {frequency = 2.6, dampingRatio = 1}},
}
local v1 = Roact.PureComponent:extend("ContextualMenu")
v1.validateProps = t.strictInterface({
    buttonProps = validateButtonProps,
    zIndex = t.optional(t.integer),
    open = t.boolean,
    menuDirection = t.optional(MenuDirection.isEnumValue),
    openPositionY = t.UDim,
    closeBackgroundVisible = t.optional(t.boolean),
    screenSize = t.Vector2,
    stayOnActivated = t.optional(t.boolean),
    onDismiss = t.optional(t.callback),
    setFrameRef = t.optional(t.union(t.callback, t.table)),
    setFirstItemRef = t.optional(t.union(t.callback, t.table)),
    motorOverrideOptions = t.optional(
        t.strictInterface({
            motorCallback = t.callback,
            open = validateMotorOptionProps,
            close = validateMotorOptionProps,
        })
    ),
    horizontalAlignment = t.optional(t.enum(Enum.HorizontalAlignment)),
    openPositionX = t.optional(t.UDim),
    contextMenuWidthOverride = t.optional(t.UDim),
    anchorPointOverride = t.optional(t.Vector2),
    topElementRounded = t.optional(t.boolean),
    bottomElementRounded = t.optional(t.boolean),
    isElementBackgroundVisible = t.optional(t.boolean),
    isElementDividerVisible = t.optional(t.boolean),
    elementHeight = t.optional(t.number),
    borderCornerRadius = t.optional(t.integer),
    background = t.optional(validateColorInfo),
    enableTokenOverride = t.optional(t.boolean),
    renderHeader = t.optional(t.callback),
    headerHeight = t.optional(t.number),
    showDropShadow = t.optional(t.boolean),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
v1.defaultProps = {
    zIndex = 2,
    closeBackgroundVisible = true,
    menuDirection = MenuDirection.Up,
    horizontalAlignment = Enum.HorizontalAlignment.Center,
    openPositionX = UDim.new(0, 0),
}

function v1.init(a1) -- Line: 118; upvalues: Roact (val), Otter (val), u52 (val)
    a1.wasDismissed = false
    local v1, v2 = Roact.createBinding(0)
    a1.positionPercentBinding = v1
    a1.positionPercentBindingUpdate = v2
    a1.motor = Otter.createSingleMotor(0)

    a1.motor:onStep(a1.positionPercentBindingUpdate)

    a1.motor:onComplete(function() -- Line: 125; upvalues: a1 (val)
        if a1.wasDismissed then
            a1.wasDismissed = false

            if a1.props.onDismiss then
                a1.props.onDismiss()
            end
        end
    end)

    a1.motorType = Otter.spring
    a1.motorOptions = u52

    if a1.props.motorOverrideOptions then
        a1.motorType = a1.props.motorOverrideOptions.motorCallback
        a1.motorOptions = a1.props.motorOverrideOptions
    end

    a1.state = {absoluteSize = Vector2.new(0, 0), absolutePosition = Vector2.new(0, 0)}
    a1.visibleBinding = a1.positionPercentBinding:map(function(a1) -- Line: 145
        return a1 ~= 0
    end)
end

function v1.render(a1)
    -- Line: 150
    -- upvalues: withStyle (val), MenuDirection (val), GuiService (val), Roact (val), BaseMenu (val)
    return withStyle(function(a1_2)
        -- Line: 151
        -- upvalues: a1 (val), MenuDirection (upval), GuiService (upval), Roact (upval), BaseMenu (upval)
        local v1 = 0.5
        local v2 = UDim.new(1, -24)
        local openPositionX = UDim.new(0, 0)
        local u16 = 640 < a1.state.absoluteSize.X

        if u16 then
            v2 = UDim.new(0, 300)
            openPositionX = a1.props.openPositionX

            if a1.props.horizontalAlignment == Enum.HorizontalAlignment.Left then
                v1 = 0
            elseif a1.props.horizontalAlignment == Enum.HorizontalAlignment.Right then
                v1 = 1
            end
        end

        local v3 = 0

        if a1.props.menuDirection == MenuDirection.Up then
            v3 = 1
        end

        local Transparency = a1_2.Theme.Overlay.Transparency

        if not a1.props.closeBackgroundVisible then
            Transparency = 1
        end

        v2 = a1.props.contextMenuWidthOverride or v2
        local anchorPointOverride = a1.props.anchorPointOverride or Vector2.new(v1, v3)
        local GuiInset = GuiService:GetGuiInset()
        local v4 = a1.state.absolutePosition + GuiInset
        local createElement = Roact.createElement
        local v5 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Visible = a1.visibleBinding,
            ZIndex = a1.props.zIndex,
        }

        v5[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 192; upvalues: a1 (upval)
            a1:setState({absoluteSize = a1_2.AbsoluteSize})
        end

        v5[Roact.Change.AbsolutePosition] = function(a1_2) -- Line: 198; upvalues: a1 (upval)
            a1:setState({absolutePosition = a1_2.AbsolutePosition})
        end

        local v6 = {}
        local createElement_2 = Roact.createElement
        local v7 = {
            ZIndex = 1,
            Text = "",
            BorderSizePixel = 0,
            BackgroundColor3 = a1_2.Theme.Overlay.Color,
            BackgroundTransparency = Transparency,
            AutoButtonColor = false,
            Selectable = false,
            Position = UDim2.fromOffset(-v4.X, -v4.Y),
            Size = UDim2.fromOffset(a1.props.screenSize.X, a1.props.screenSize.Y),
        }

        v7[Roact.Event.Activated] = function() -- Line: 216; upvalues: a1 (upval)
            if not a1.wasDismissed then
                a1.wasDismissed = true
                a1.motor:setGoal((a1.motorType(a1.motorOptions.close.targetValue, a1.motorOptions.close.springParams)))
            end
        end

        v6.Background = createElement_2("TextButton", v7)
        v6.PositionFrame = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.new(openPositionX.Scale, openPositionX.Offset, a1.props.openPositionY.Scale, a1.props.openPositionY.Offset),
            },
            {
                BaseMenu = Roact.createElement(
                    BaseMenu,
                    {
                        buttonProps = a1.props.buttonProps,
                        setFirstItemRef = a1.props.setFirstItemRef,
                        setFrameRef = a1.props.setFrameRef,
                        width = v2,
                        position = a1.positionPercentBinding:map(function(a1_2)
                            -- Line: 243
                            -- upvalues: u16 (val), a1 (upval), MenuDirection (upval)
                            local v1 = 0.5

                            if u16 or a1.props.anchorPointOverride then
                                if a1.props.horizontalAlignment == Enum.HorizontalAlignment.Left then
                                    v1 = 0
                                elseif a1.props.horizontalAlignment == Enum.HorizontalAlignment.Right then
                                    v1 = 1
                                end
                            end

                            if a1.props.menuDirection == MenuDirection.Down then
                                return UDim2.fromScale(v1, a1_2 - 1)
                            end

                            return UDim2.fromScale(v1, 1 - a1_2)
                        end),
                        anchorPoint = anchorPointOverride,
                        topElementRounded = a1.props.topElementRounded,
                        bottomElementRounded = a1.props.bottomElementRounded,
                        isElementBackgroundVisible = a1.props.isElementBackgroundVisible,
                        isElementDividerVisible = a1.props.isElementDividerVisible,
                        elementHeight = a1.props.elementHeight,
                        borderCornerRadius = a1.props.borderCornerRadius,
                        background = a1.props.background,
                        enableTokenOverride = a1.props.enableTokenOverride,
                        renderHeader = a1.props.renderHeader,
                        headerHeight = a1.props.headerHeight,
                        showDropShadow = a1.props.showDropShadow,
                        isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled,
                    }
                ),
            }
        )

        return createElement("Frame", v5, v6)
    end)
end

function v1.didMount(a1) -- Line: 278
    if a1.props.open then
        a1.wasDismissed = false
        a1.motor:setGoal((a1.motorType(a1.motorOptions.open.targetValue, a1.motorOptions.open.springParams)))
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 285
    if a1.props.open ~= a2.open then
        if a1.props.open then
            a1.wasDismissed = false
            a1.motor:setGoal((a1.motorType(a1.motorOptions.open.targetValue, a1.motorOptions.open.springParams)))

            return
        end

        a1.motor:setGoal((a1.motorType(a1.motorOptions.close.targetValue, a1.motorOptions.close.springParams)))
    end
end

function v1.willUnmount(a1) -- Line: 298
    a1.motor:destroy()
end

return v1