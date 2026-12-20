-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CarouselIndicator.CarouselIndicator
-- Decompile time: 11.05 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useRefCache = (require(Parent.ReactUtils)).useRefCache

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local Dot = require(script.Parent.Dot)
local getCarouselIndicatorDotsConfig = require(script.Parent.getCarouselIndicatorDotsConfig)

local function getDotCenter(a1, a2, a3) -- Line: 26; types: a1: table, a2: number, a3: number
    local v1 = math.max(#a1 - 1, 0) * a3
    local v2 = 0

    for i, j in a1 do
        v1 = v1 + j.size

        if i < a2 then
            v2 = v2 + (j.size + a3)
        elseif i == a2 then
            v2 = v2 + j.size / 2
        end
    end

    return v2 - v1 / 2
end

local u51 = {page = 1, count = 5, testId = "--foundation-carousel-indicator"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 51
        -- upvalues: withDefaults (val), u51 (val), useTokens (val), React (val), getCarouselIndicatorDotsConfig (val)
        -- upvalues: ReactOtter (val), useRefCache (val), getDotCenter (val), Dot (val), View (val)
        -- upvalues: withCommonProps (val)
        local NextSelectionLeft, NextSelectionRight, createElement_3, v1, v2, v3, v4, v5, v6
        local u191 = withDefaults(a1, u51)
        local u7 = useTokens()
        local count = u191.count
        local Size_100 = u7.Size.Size_100
        local Size_200 = u7.Size.Size_200
        local Size_100_2 = u7.Size.Size_100
        local v7 = math.min(5, count)
        local useMemo = React.useMemo
        local v8 = {Size_200, Size_100_2, u191.page, count}
        local u295 = useMemo(
            function()
                -- Line: 61
                -- upvalues: getCarouselIndicatorDotsConfig (upval), Size_200 (val), Size_100_2 (val), u191 (val)
                -- upvalues: count (val)
                return getCarouselIndicatorDotsConfig(Size_200, Size_100_2, u191.page, count)
            end,
            v8
        )
        local u35 = React.useRef(nil)
        local u302, u40 = ReactOtter.useAnimatedBinding(0)
        local u240 = useRefCache()
        local v9 = {u7}
        local u48 = React.useMemo(
            function() -- Line: 70; upvalues: u7 (val)
                return {easingStyle = u7.Ease.StandardOut, duration = u7.Time.Time_200}
            end,
            v9
        )
        local v10 = {u295, Size_100, u48}

        React.useEffect(
            function()
                -- Line: 77
                -- upvalues: u35 (val), u295 (val), getDotCenter (upval), Size_100 (val), u40 (val), ReactOtter (upval)
                -- upvalues: u48 (val), u302 (val)
                local current = u35.current
                u35.current = u295

                if current
                    and current.count == u295.count
                    and current.page ~= u295.page then
                    local v1 = math.clamp(current.activeVisibleIndex + (u295.page - current.page), 1, #current.dots)
                    local v2 = (getDotCenter(current.dots, v1, Size_100))
                        - (getDotCenter(u295.dots, u295.activeVisibleIndex, Size_100))

                    u40(
                        ReactOtter.ease(
                            0,
                            {
                                easingStyle = u48.easingStyle,
                                duration = u48.duration,
                                startingValue = u302:getValue() + v2,
                            }
                        )
                    )

                    return
                end

                u40((ReactOtter.instant(0)))
            end,
            v10
        )

        v10 = {u7}
        local v11 = React.useMemo(
            function() -- Line: 99; upvalues: u7 (val)
                return {easingStyle = u7.Ease.Linear, duration = u7.Time.Time_100}
            end,
            v10
        )
        local v12 = {u7}
        v9 = React.useMemo(
            function() -- Line: 106; upvalues: u7 (val)
                return {easingStyle = u7.Ease.StandardOut, duration = u7.Time.Time_300}
            end,
            v12
        )
        local useImperativeHandle = React.useImperativeHandle
        local v13 = {u240, u295.dots, u191.onActivated}

        useImperativeHandle(
            a2,
            function() -- Line: 113; upvalues: u191 (val), u295 (val), u240 (val)
                if not u191.onActivated then
                    return nil
                end

                local page = nil

                for i, j in u295.dots do
                    if not j.isActive then
                        page = j.page
                        break
                    end
                end

                if page then
                    return u240[page].current
                end

                return nil
            end,
            v13
        )

        v10 = {}
        local v14 = nil
        v13 = nil

        for i, j in u295.dots, v14, v13 do
            v1 = u295.dots[i - 1]
            v2 = u295.dots[i + 1]
            v3 = if not v1 then v1 else if not v1.isActive then v1 else u295.dots[i - 2]
            v4 = if not v2 then v2 else if not v2.isActive then v2 else u295.dots[i + 2]
            v5 = ("Page%*"):format(j.page)
            createElement_3 = React.createElement
            v6 = {
                LayoutOrder = i,
                scale = j.size / Size_200,
                isActive = j.isActive,
                maxSize = Size_200,
                page = j.page,
                scaleEaseConfig = v9,
                colorEaseConfig = v11,
                onActivated = if not j.isActive then u191.onActivated else nil,
                Selectable = not j.isActive and u191.onActivated ~= nil,
                NextSelectionUp = u191.NextSelectionUp,
                NextSelectionDown = u191.NextSelectionDown,
            }
            NextSelectionLeft = if v3 ~= nil then u240[v3.page] else u191.NextSelectionLeft
            v6.NextSelectionLeft = NextSelectionLeft
            NextSelectionRight = if v4 ~= nil then u240[v4.page] else u191.NextSelectionRight
            v6.NextSelectionRight = NextSelectionRight
            v6.ref = u240[j.page]
            v6.testId = ("%*--page-%*"):format(u191.testId, j.page)
            v10[v5] = (createElement_3(Dot, v6))
        end

        return React.createElement(
            View,
            withCommonProps(
                u191,
                {tag = "auto-xy"}
            ),
            {
                Dots = React.createElement(
                    View,
                    {
                        tag = "auto-y",
                        Size = UDim2.fromOffset(v7 * Size_200 + (v7 - 1) * Size_100, 0),
                        layout = React.useMemo(
                            function() -- Line: 162; upvalues: Size_100 (val)
                                return {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    Padding = UDim.new(0, Size_100),
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                }
                            end,
                            {Size_100}
                        ),
                        Position = u302:map(function(a1) -- Line: 182
                            return UDim2.fromOffset(a1, 0)
                        end),
                        testId = ("%*--dots"):format(u191.testId),
                    },
                    v10
                ),
            }
        )
    end)
)