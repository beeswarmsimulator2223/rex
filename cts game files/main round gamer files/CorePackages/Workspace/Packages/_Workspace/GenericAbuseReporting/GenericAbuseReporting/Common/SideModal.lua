-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.SideModal
-- Decompile time: 11.75 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useTokens = Foundation.Hooks.useTokens
local u29 = {
    stiffness = 400,
    damping = 40,
    mass = 1,
    restingPositionLimit = 0.5,
    restingVelocityLimit = 0.1,
}

local function isFullWidth(a1) -- Line: 53; types: a1: number
    return a1 < 540
end

local function getAnchorPoint(a1) -- Line: 57; types: a1: userdata
    if a1.X < 540 then
        return Vector2.new(0.5, 1)
    end

    return Vector2.new(0, 0)
end

local function getSize(a1, a2, a3) -- Line: 65; types: a1: userdata, a2: number, a3: number
    if a1.X < 540 then
        return UDim2.new(0, a1.X, 0, a3)
    end

    return UDim2.new(0, a2, 0, a1.Y)
end

local function getPosition(a1, a2) -- Line: 73; types: a1: userdata, a2: number
    if a1.X < 540 then
        return UDim2.new(0.5, 0, 1, 0)
    end

    return UDim2.new(1, -a2, 0, 0)
end

return function(a1)
    -- Line: 81
    -- upvalues: useTokens (val), React (val), getAnchorPoint (val), getSize (val), getPosition (val), ReactOtter (val)
    -- upvalues: u29 (val), View (val), IconButton (val), IconSize (val), Text (val), Button (val), ButtonVariant (val)
    -- upvalues: ButtonSize (val), FillBehavior (val)
    -- types: a1: table
    local u53
    local v1 = useTokens()
    local v2, u9 = React.useState(getAnchorPoint(a1.screenSize))
    local v3, u18 = React.useState(getSize(a1.screenSize, a1.width, a1.height))
    local v4, u26 = React.useState(getPosition(a1.screenSize, a1.width))
    local u30, u31 = React.useState(true)
    local u35, u36 = React.useState(false)
    local useMemo = React.useMemo
    local v5 = {a1.footerContent}
    local v6 = useMemo(
        function() -- Line: 90; upvalues: a1 (val)
            if a1.footerContent then
                return (a1.footerContent())
            end

            return nil
        end,
        v5
    )
    local v7 = if not v6 then 0 else 35
    v5, u53 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 95; upvalues: u30 (val), u35 (val), a1 (val)
            if not u30 then
                if not u35 then
                    if a1.onAbandon then
                        a1.onAbandon()
                    end
                elseif a1.buttonProps then
                    a1.buttonProps.onActivated()
                end
            end
        end
    )
    local v8 = {u30}
    local u59 = React.useMemo(
        function() -- Line: 110; upvalues: u30 (val)
            if u30 then
                return 0
            end

            return 1
        end,
        v8
    )
    local useEffect = React.useEffect
    local v9 = {a1.closeWithAnimation}

    useEffect(
        function() -- Line: 114; upvalues: a1 (val), u31 (val)
            if a1.closeWithAnimation then
                u31(false)
            end
        end,
        v9
    )

    v9 = {u59}
    React.useEffect(
        function() -- Line: 120; upvalues: u53 (val), ReactOtter (upval), u59 (val), u29 (upval)
            u53(ReactOtter.spring(u59, u29))
        end,
        v9
    )

    local useEffect_3 = React.useEffect
    v9 = {a1.screenSize}

    useEffect_3(
        function()
            -- Line: 124
            -- upvalues: u9 (val), getAnchorPoint (upval), a1 (val), u18 (val), getSize (upval), u26 (val)
            -- upvalues: getPosition (upval)
            u9(getAnchorPoint(a1.screenSize))
            u18(getSize(a1.screenSize, a1.width, a1.height))
            u26(getPosition(a1.screenSize, a1.width))
        end,
        v9
    )

    v9 = {u31}
    local v10 = React.useCallback(
        function() -- Line: 130; upvalues: u31 (val)
            u31(false)
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v11 = {u31, u36, a1.buttonProps}
    v8 = useCallback_2(
        function() -- Line: 134; upvalues: a1 (val), u36 (val), u31 (val)
            if a1.buttonProps
                and a1.buttonProps.validateState
                and not a1.buttonProps.validateState() then
                return
            end

            u36(true)
            u31(false)
        end,
        v11
    )
    local createElement = React.createElement
    local v12 = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = v5:map(function(a1) -- Line: 148; types: a1: number
            return a1 + 0.3
        end),
        BackgroundColor3 = Color3.fromHex("#000000"),
        Text = "",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [React.Event.Activated] = v10,
    }
    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = {
        tag = "size-full",
        AnchorPoint = Vector2.new(1, 0),
        Position = v5:map(function(a1_2) -- Line: 160; upvalues: a1 (val); types: a1_2: number
            if a1.screenSize.X < 540 then
                return (UDim2.new(1, 0, 0, a1.height * a1_2))
            end

            return (UDim2.new(1, a1.width * a1_2, 0, 0))
        end),
    }
    local v15 = {}
    local createElement_3 = React.createElement
    local v16 = {
        IconRow = React.createElement(
            View,
            {tag = "padding-left-medium", LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 32)},
            {
                IconButton = React.createElement(
                    IconButton,
                    {
                        icon = "icons/navigation/pushBack",
                        tag = "anchor-center-left position-center-left",
                        size = IconSize.Medium,
                        onActivated = v10,
                    }
                ),
            }
        ),
        TitleRow = React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 32)},
            {
                Title = React.createElement(
                    Text,
                    {
                        TextWrapped = true,
                        tag = "auto-xy",
                        fontStyle = v1.Typography.TitleLarge,
                        textStyle = v1.Color.Content.Emphasis,
                        Text = a1.title,
                        Size = UDim2.new(1, 0, 0, 32),
                    }
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v17 = {ClipsDescendants = true, tag = "padding-x-medium", LayoutOrder = 2}
    local v18 = if not a1.buttonProps then
        UDim2.new(1, 0, 1, -84 - v7)
    else
        UDim2.new(1, 0, 1, -116 - v7)
    v17.Size = v18
    v16.Content = createElement_8(
        View,
        v17,
        {
            MiddleContent = React.createElement(
                View,
                {tag = "size-full"},
                a1.children
            ),
        }
    )
    local buttonProps = a1.buttonProps
        and React.createElement(
            View,
            {
                tag = "padding-x-medium padding-bottom-medium",
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, 32),
            },
            {
                Button = React.createElement(
                    Button,
                    {
                        isDisabled = false,
                        text = a1.buttonProps.text,
                        variant = ButtonVariant.Emphasis,
                        onActivated = v8,
                        size = ButtonSize.Small,
                        fillBehavior = FillBehavior.Fill,
                    }
                ),
            }
        )
    v16.ButtonRow = buttonProps
    v16.BottomFrame = if not a1.footerContent then
        nil
    else
        React.createElement(
            View,
            {
                tag = "padding-x-medium padding-bottom-medium",
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 32),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {FooterContent = v6}
        )
    v15.SideModal = createElement_3(
        View,
        {tag = "bg-surface-300 radius-medium col", AnchorPoint = v2, Position = v4, Size = v3},
        v16
    )
    v13.SideModalContainer = createElement_2(View, v14, v15)

    return createElement("TextButton", v12, v13)
end