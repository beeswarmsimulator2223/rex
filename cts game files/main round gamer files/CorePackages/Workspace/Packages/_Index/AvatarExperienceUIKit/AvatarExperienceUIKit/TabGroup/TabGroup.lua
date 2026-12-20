-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.TabGroup.TabGroup
-- Decompile time: 10.88 ms

local GamepadService = game:GetService("GamepadService")
local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local ScrollingFrameWithIndicators = require(AvatarExperienceUIKit.ScrollingFrameWithIndicators.ScrollingFrameWithIndicators)
local makeOtterSpringValue = require(AvatarExperienceUIKit.Utils.makeOtterSpringValue)
local getCenterScrollOffset = require(AvatarExperienceUIKit.Utils.getCenterScrollOffset)
local getRevealScrollOffset = require(AvatarExperienceUIKit.Utils.getRevealScrollOffset)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXScrollHighlightedTabIntoView = AvatarExperienceFlags.FFlagAXScrollHighlightedTabIntoView
local FFlagAXTabGroupScrollOnlyWhenClipped = AvatarExperienceFlags.FFlagAXTabGroupScrollOnlyWhenClipped
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local u50 = {Transparency = 1}
local TabGroupTab = require(script.Parent.TabGroupTab)
local u56 = {
    FillDirection = Enum.FillDirection.Horizontal,
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalFlex = Enum.UIFlexAlignment.None,
}
local u60 = {Transparency = 1}
local u61 = {dampingRatio = 1, frequency = 5}

local function getActiveTabPosition(a1) -- Line: 74; types: a1: number
    return UDim2.new(0, a1, 1, 0)
end

local function getActiveTabSize(a1) -- Line: 78; types: a1: number
    return UDim2.new(0, a1, 0, 3)
end

return React.forwardRef(function(a1, a2)
    -- Line: 82
    -- upvalues: useTokens (val), useAnimatedBinding (val), React (val), FFlagAXTabGroupScrollOnlyWhenClipped (val)
    -- upvalues: FFlagAXCategoryMenuVisualFixes (val), makeOtterSpringValue (val), u61 (val), ReactOtter (val)
    -- upvalues: getRevealScrollOffset (val), FFlagAXScrollHighlightedTabIntoView (val), getCenterScrollOffset (val)
    -- upvalues: GamepadService (val), TabGroupTab (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: getActiveTabPosition (val), getActiveTabSize (val), View (val), u60 (val), u56 (val)
    -- upvalues: ScrollingFrameWithIndicators (val), u50 (val)
    -- types: a1: table
    local id, v1
    local v2 = useTokens()
    local u279, u7 = useAnimatedBinding(0)
    local u286, u11 = useAnimatedBinding(0)
    local u292 = React.useRef(nil)
    local u19 = React.useRef(nil)
    local u297 = React.useRef(nil)
    local u30 = nil

    if FFlagAXTabGroupScrollOnlyWhenClipped then
        u30 = React.useRef(nil)
    end

    local u38 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 95
            -- upvalues: FFlagAXCategoryMenuVisualFixes (upval), u286 (val), u7 (val), makeOtterSpringValue (upval)
            -- upvalues: u61 (upval), u11 (val), ReactOtter (upval)
            -- types: a1: number, a2: number, a3: boolean?
            if not a3 and (not FFlagAXCategoryMenuVisualFixes or 0 < (u286:getValue())) then
                u7(makeOtterSpringValue(a1, u61))
                u11(makeOtterSpringValue(a2, u61))

                return
            end

            u7(ReactOtter.instant(a1))
            u11(ReactOtter.instant(a2))
        end,
        {}
    )
    local u47 = React.useCallback(
        function()
            -- Line: 108
            -- upvalues: u297 (val), u292 (val), u19 (val), FFlagAXTabGroupScrollOnlyWhenClipped (upval), u30 (ref)
            -- upvalues: getRevealScrollOffset (upval)
            local current = u297.current
            local current_2 = u292.current
            local current_3 = u19.current

            if current and current_2 and current_3 then
                local v1 = current.getScrollingFrame()

                if not v1 then
                    return
                end

                local X = if not FFlagAXTabGroupScrollOnlyWhenClipped then
                    v1.AbsoluteSize.X
                else
                    v1.AbsoluteWindowSize.X

                if X <= 0 then
                    return
                end

                local X_2 = v1.CanvasPosition.X
                local v2 = if not FFlagAXTabGroupScrollOnlyWhenClipped then
                    current_3.AbsolutePosition.X - current_2.AbsolutePosition.X
                else
                    current_3.AbsolutePosition.X - v1.AbsolutePosition.X + X_2

                if FFlagAXTabGroupScrollOnlyWhenClipped and u30 then
                    local X_3 = current_3.AbsoluteSize.X
                    local X_4 = v1.AbsoluteCanvasSize.X
                    local v3 = current.getObscuredEdgeInset()
                    local v4 = getRevealScrollOffset(v2, X_3, X_2, X, X_4, v3)

                    if v4 ~= nil then
                        u30.current = v4
                        current.scrollToOffset(v4)

                        return
                    end

                    local v5 = current.getScrollTarget()

                    if v5 ~= nil
                        and v5 == u30.current
                        and getRevealScrollOffset(v2, X_3, v5, X, X_4, v3) ~= nil then
                        current.setOffset(X_2)
                    end

                    return
                end

                local v6 = v2 + current_3.AbsoluteSize.X

                if v2 < X_2 then
                    current.scrollToOffset(v2)
                    return
                end

                if X_2 + X < v6 then
                    current.scrollToOffset(v6 - X)
                end
            end
        end,
        {}
    )
    local u55 = nil

    if FFlagAXScrollHighlightedTabIntoView then
        u55 = React.useCallback(
            function(a1) -- Line: 186; upvalues: u297 (val), getCenterScrollOffset (upval); types: a1: userdata?
                local current = u297.current

                if not current then
                    return
                end

                local v1 = current.getScrollingFrame()

                if not v1 then
                    return
                end

                if a1 and a1:IsDescendantOf(game) and a1:IsDescendantOf(v1) then
                    local X = v1.AbsoluteWindowSize.X
                    local X_2 = v1.CanvasPosition.X
                    local v2 = a1.AbsolutePosition.X - v1.AbsolutePosition.X + X_2
                    local v3 = getCenterScrollOffset(v2, a1.AbsoluteSize.X, X_2, X)

                    if v3 == nil then
                        return
                    end

                    current.scrollToOffset(v3)
                end
            end,
            {}
        )
    end

    local useCallback_4 = React.useCallback
    local v3 = {a1.activeTabId, a1.items, u47, u55, u38}
    local v4 = useCallback_4(
        function(a1_2)
            -- Line: 216
            -- upvalues: u292 (val), u19 (val), a1 (val), u38 (val), FFlagAXScrollHighlightedTabIntoView (upval)
            -- upvalues: FFlagAXTabGroupScrollOnlyWhenClipped (upval), u55 (ref), u47 (val)
            -- types: a1_2: userdata?
            local current = u292.current
            u19.current = a1_2

            for i, j in a1.items do
                if j.id == a1.activeTabId and j.ref then
                    j.ref.current = a1_2
                end
            end

            if a1_2 and current then
                u38(a1_2.AbsolutePosition.X - current.AbsolutePosition.X, a1_2.AbsoluteSize.X)

                if FFlagAXScrollHighlightedTabIntoView and not FFlagAXTabGroupScrollOnlyWhenClipped and u55 then
                    u55(a1_2)
                    return
                end

                u47()
            end
        end,
        v3
    )
    local v5 = {u47, u55, u38}

    React.useEffect(
        function()
            -- Line: 251
            -- upvalues: u292 (val), u19 (val), u38 (val), FFlagAXCategoryMenuVisualFixes (upval)
            -- upvalues: FFlagAXScrollHighlightedTabIntoView (upval), FFlagAXTabGroupScrollOnlyWhenClipped (upval)
            -- upvalues: u55 (ref), u47 (val)
            local current = u292.current
            local current_2 = u19.current

            if current_2 and current then
                u38(current_2.AbsolutePosition.X - current.AbsolutePosition.X, current_2.AbsoluteSize.X, FFlagAXCategoryMenuVisualFixes)

                if FFlagAXScrollHighlightedTabIntoView and not FFlagAXTabGroupScrollOnlyWhenClipped and u55 then
                    u55(current_2)
                    return
                end

                u47()
            end
        end,
        v5
    )

    if FFlagAXScrollHighlightedTabIntoView then
        React.useEffect(
            function() -- Line: 277; upvalues: u297 (val), GamepadService (upval), u55 (ref)
                local current = u297.current

                if not current then
                    return
                end

                local v1 = current.getScrollingFrame()

                if not v1 then
                    return
                end

                local u8 = v1.SelectionChanged:Connect(function(a1, a2, a3)
                    -- Line: 289
                    -- upvalues: GamepadService (upval), u55 (upval)
                    -- types: a1: boolean, a2: userdata?, a3: userdata?
                    if GamepadService.GamepadCursorEnabled then
                        return
                    end

                    if u55 then
                        u55(a3)
                    end
                end)

                return function() -- Line: 301; upvalues: u8 (val)
                    u8:Disconnect()
                end
            end,
            {}
        )
    end

    if FFlagAXCategoryMenuVisualFixes then
        local useEffect_3 = React.useEffect
        v5 = {a1.activeTabId, a1.items}

        useEffect_3(
            function() -- Line: 314; upvalues: a1 (val), u19 (val), u7 (val), ReactOtter (upval), u11 (val)
                local v1 = false

                if a1.activeTabId ~= nil then
                    for i, j in a1.items do
                        if j.id == a1.activeTabId then
                            v1 = true
                            break
                        end
                    end
                end

                if not v1 then
                    u19.current = nil
                    u7(ReactOtter.instant(0))
                    u11(ReactOtter.instant(0))
                end
            end,
            v5
        )

        React.useImperativeHandle(
            a1.controllerRef,
            function() -- Line: 333; upvalues: u297 (val)
                return {
                    scrollToOffset = function(a1) -- Line: 335; upvalues: u297 (upval); types: a1: number
                        local current = u297.current

                        if current then
                            current.scrollToOffset(a1)
                        end
                    end,
                    setOffset = function(a1) -- Line: 341; upvalues: u297 (upval); types: a1: number
                        local current = u297.current

                        if current then
                            current.setOffset(a1)
                        end
                    end,
                    getScrollingFrame = function() -- Line: 347; upvalues: u297 (upval)
                        local current = u297.current

                        if current then
                            return (current.getScrollingFrame())
                        end

                        return nil
                    end,
                    getScrollTarget = function() -- Line: 351; upvalues: u297 (upval)
                        local current = u297.current

                        if current then
                            return (current.getScrollTarget())
                        end

                        return nil
                    end,
                    getObscuredEdgeInset = function() -- Line: 355; upvalues: u297 (upval)
                        local current = u297.current

                        if current then
                            return (current.getObscuredEdgeInset())
                        end

                        return 0
                    end,
                }
            end,
            {}
        )
    end

    local v6 = {}
    v5 = nil
    local v7 = nil

    for i, j in a1.items, v5, v7 do
        v1 = a1.activeTabId == j.id
        id = j.id
        v6[id] = (React.createElement(
            TabGroupTab,
            {
                ref = if not v1 then j.ref else v4,
                text = j.text,
                onActivated = if not a1.onTabActivated then
                    nil
                else
                    function() -- Line: 370; upvalues: a1 (val), j (val)
                        a1.onTabActivated(j.id)
                    end,
                isActive = v1,
                fontStyle = a1.tabFontStyle,
                padding = a1.tabPadding,
                textStyle = a1.tabTextStyle,
                activeTextStyle = a1.tabActiveTextStyle,
                LayoutOrder = i,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else j.testId,
            }
        ))
    end

    v3 = React.useMemo(
        function() -- Line: 384; upvalues: u279 (val), getActiveTabPosition (upval)
            return u279:map(getActiveTabPosition)
        end,
        {}
    )
    v5 = React.useMemo(
        function() -- Line: 388; upvalues: u286 (val), getActiveTabSize (upval)
            return u286:map(getActiveTabSize)
        end,
        {}
    )
    v7 = React.createElement(
        View,
        {
            ZIndex = -1,
            ref = u292,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            backgroundStyle = u60,
            layout = u56,
        },
        v6
    )
    local v8 = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Position = v3,
            Size = v5,
            BackgroundColor3 = v2.Color.Content.Emphasis.Color3,
            AnchorPoint = Vector2.new(0, 1),
        }
    )

    return (React.createElement(
        ScrollingFrameWithIndicators,
        {
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = a1.BackgroundTransparency,
            BackgroundColor3 = a1.BackgroundColor3,
            LayoutOrder = a1.LayoutOrder,
            Position = a1.Position,
            ZIndex = a1.ZIndex,
            ref = a2,
            controllerRef = u297,
        },
        if not FFlagAXCategoryMenuVisualFixes then
            {InnerNavigation = v7, ActiveTabIndicator = v8}
        else
            {
                Content = React.createElement(
                    View,
                    {
                        Size = UDim2.fromScale(0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        backgroundStyle = u50,
                    },
                    {InnerNavigation = v7, ActiveTabIndicator = v8}
                ),
            }
    ))
end)