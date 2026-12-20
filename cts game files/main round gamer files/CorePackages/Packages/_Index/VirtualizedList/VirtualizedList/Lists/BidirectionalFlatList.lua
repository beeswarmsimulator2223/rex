-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.BidirectionalFlatList
-- Decompile time: 13.68 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Object = (require(Parent.LuauPolyfill)).Object
local Promise = require(Parent.Promise)
local v1 = {}
local React = require(Parent.React)
local useRef = React.useRef
local useState = React.useState
local View = require(Parent_2.Components.View.View)
local FlatList = require(script.Parent.FlatList)

local function _getLength(a1) -- Line: 81; types: a1: boolean?
    return function(a1_2) -- Line: 82; upvalues: a1 (val); types: a1_2: userdata
        if a1 then
            return a1_2.X
        end

        return a1_2.Y
    end
end

v1.BidirectionalFlatList = React.forwardRef(function(a1, a2)
    -- Line: 98
    -- upvalues: Promise (val), useState (val), useRef (val), React (val), FlatList (val), Object (val), View (val)
    local function promiseFn() -- Line: 99; upvalues: Promise (upval)
        return Promise.resolve()
    end

    if a1.activityIndicatorColor ~= nil then
        local activityIndicatorColor = a1.activityIndicatorColor
    end

    local autoscrollToTopThreshold = if a1.autoscrollToTopThreshold ~= nil then
        a1.autoscrollToTopThreshold
    else
        100
    local data = a1.data
    local enableAutoscrollToTop = a1.enableAutoscrollToTop
    local FooterLoadingIndicator = a1.FooterLoadingIndicator
    local HeaderLoadingIndicator = a1.HeaderLoadingIndicator
    local ListHeaderComponent = a1.ListHeaderComponent
    local ListFooterComponent = a1.ListFooterComponent
    local onEndReached = if a1.onEndReached ~= nil then a1.onEndReached else promiseFn
    local onEndReachedThreshold = if a1.onEndReachedThreshold ~= nil then
        a1.onEndReachedThreshold
    else
        10
    local onScroll = a1.onScroll
    local onStartReached = if a1.onStartReached ~= nil then a1.onStartReached else promiseFn
    local onStartReachedThreshold = if a1.onStartReachedThreshold ~= nil then
        a1.onStartReachedThreshold
    else
        10
    local showDefaultLoadingIndicators = if a1.showDefaultLoadingIndicators ~= nil then
        a1.showDefaultLoadingIndicators
    else
        true
    local enableRetryOnStartReached = if a1.enableRetryOnStartReached ~= nil then
        a1.enableRetryOnStartReached
    else
        false
    local enableRetryOnEndReached = if a1.enableRetryOnEndReached ~= nil then
        a1.enableRetryOnEndReached
    else
        false
    local u51, u52 = useState(false)
    local u55, u56 = useState(false)
    local u59, u60 = useState(0)
    local u63 = useRef({})
    local u66 = useRef({})
    local u69 = useRef(nil)
    local u72 = useRef(nil)

    local function maybeCallOnStartReached()
        -- Line: 133
        -- upvalues: data (val), u63 (val), a1 (val), u59 (val), u52 (val), Promise (upval), u69 (val), u72 (val)
        -- upvalues: onStartReached (val)
        local v1

        if data and #data > 0 and u63.current[#data] then
            return
        end

        if not (if not a1.inverted then u59 >= 1 else u59 >= 3) then
            return
        end

        if data and #data > 0 and v1 then
            u63.current[#data] = true
        end

        u52(true)

        local function p() -- Line: 151; upvalues: Promise (upval), u69 (upval), u52 (upval)
            return Promise.new(function(a1) -- Line: 152; upvalues: u69 (upval), u52 (upval)
                u69.current = nil
                u52(false)
                a1()
            end)
        end

        if u72.current then
            u72.current:andThen(function() -- Line: 160; upvalues: u69 (upval), onStartReached (upval), p (val)
                u69.current = onStartReached():andThen(p)
            end)
            return
        end

        u69.current = onStartReached():andThen(p)
    end

    local function maybeCallOnEndReached()
        -- Line: 168
        -- upvalues: data (val), u66 (val), a1 (val), u59 (val), u56 (val), Promise (upval), u72 (val), u69 (val)
        -- upvalues: onEndReached (val)
        local v1

        if data and #data > 0 and u66.current[#data] then
            return
        end

        if not (if not a1.inverted then u59 >= 1 else u59 >= 3) then
            return
        end

        if data and #data > 0 and v1 then
            u66.current[#data] = true
        end

        u56(true)

        local function p() -- Line: 186; upvalues: Promise (upval), u72 (upval), u56 (upval)
            return Promise.new(function(a1) -- Line: 187; upvalues: u72 (upval), u56 (upval)
                u72.current = nil
                u56(false)
                a1()
            end)
        end

        if u69.current then
            u69.current:andThen(function() -- Line: 195; upvalues: u72 (upval), onEndReached (upval), p (val)
                u72.current = onEndReached():andThen(p)
            end)
            return
        end

        u72.current = onEndReached():andThen(p)
    end

    return React.createElement(
        React.Fragment,
        nil,
        React.createElement(
            FlatList,
            Object.assign(
                table.clone(a1),
                {
                    renderItem = function(a1_2)
                        -- Line: 314
                        -- upvalues: React (upval), View (upval), a2 (val), a1 (val), enableAutoscrollToTop (val)
                        -- upvalues: autoscrollToTopThreshold (val)
                        local item = a1_2.item
                        local createElement = React.createElement
                        local v1 = View
                        local v2 = {
                            BorderSizePixel = 0,
                            name = "resize",
                            onLayout = function(a1_2)
                                -- Line: 317
                                -- upvalues: a2 (upval), a1 (upval), item (val), enableAutoscrollToTop (upval)
                                -- upvalues: autoscrollToTopThreshold (upval)
                                local current = if not a2 then
                                    nil
                                else
                                    if not a2.current then
                                        nil
                                    else
                                        a2.current._listRef._scrollRef.getNativeScrollRef()._nativeRef.current
                                local horizontal = a1.horizontal

                                local function v1(a1) -- Line: 82; upvalues: horizontal (val); types: a1: userdata
                                    if horizontal then
                                        return a1.X
                                    end

                                    return a1.Y
                                end

                                if item.shouldResizeOnMount and current then
                                    local v2 = v1(a1_2.AbsoluteSize)

                                    if not (v2 <= 0) and current ~= nil then
                                        local v3
                                        local CanvasPosition = current.CanvasPosition
                                        local AbsoluteSize = current.AbsoluteSize
                                        local AbsoluteCanvasSize = current.AbsoluteCanvasSize
                                        local v4 = if not enableAutoscrollToTop then
                                            nil
                                        else
                                            autoscrollToTopThreshold

                                        if v4 then
                                            v3 = if not a1.inverted then
                                                v1(CanvasPosition)
                                            else
                                                (v1(AbsoluteCanvasSize)) - v1(CanvasPosition)
                                                    - v1(AbsoluteSize)

                                            if v3 < v4 then
                                                item.shouldResizeOnMount = false
                                                local v5 = if not a1.inverted then
                                                    if not a1.horizontal then
                                                        Vector2.new(current.CanvasPosition.X, 0)
                                                    else
                                                        Vector2.new(0, current.CanvasPosition.Y)
                                                else
                                                    if not a1.horizontal then
                                                        Vector2.new(current.CanvasPosition.X, (v1(AbsoluteCanvasSize)) - v1(AbsoluteSize))
                                                    else
                                                        Vector2.new((v1(AbsoluteCanvasSize)) - v1(AbsoluteSize), current.CanvasPosition.Y)
                                                current.CanvasPosition = v5

                                                return
                                            end
                                        end

                                        v3 = if not a1.inverted then
                                            if not a1.horizontal then
                                                Vector2.new(CanvasPosition.X, CanvasPosition.Y + v2)
                                            else
                                                Vector2.new(CanvasPosition.X + v2, CanvasPosition.Y)
                                        else
                                            if not a1.horizontal then
                                                Vector2.new(CanvasPosition.X, CanvasPosition.Y - v2)
                                            else
                                                Vector2.new(CanvasPosition.X - v2, CanvasPosition.Y)
                                        item.shouldResizeOnMount = false
                                        current.CanvasPosition = v3

                                        return
                                    end

                                    item.shouldResizeOnMount = false
                                end
                            end,
                            AutomaticSize = if not a1.horizontal then
                                Enum.AutomaticSize.Y
                            else
                                Enum.AutomaticSize.X,
                        }
                        local v3 = if not a1.horizontal then
                            UDim2.new(1, 0, 0, 0)
                        else
                            UDim2.new(0, 0, 1, 0)
                        v2.Size = v3

                        return createElement(
                            v1,
                            v2,
                            {child = a1.renderItem(a1_2)}
                        )
                    end,
                    ref = a2,
                    ListHeaderComponent = function()
                        -- Line: 247
                        -- upvalues: showDefaultLoadingIndicators (val), ListHeaderComponent (val), React (upval)
                        -- upvalues: u51 (val), HeaderLoadingIndicator (val)
                        if not showDefaultLoadingIndicators then
                            if ListHeaderComponent then
                                return React.createElement(ListHeaderComponent, nil)
                            end

                            return nil
                        end

                        if not u51 then
                            return nil
                        end

                        if HeaderLoadingIndicator then
                            return React.createElement(HeaderLoadingIndicator, nil)
                        end

                        if _G.__DEV__ then
                            warn("default activity indicator not available")
                        end

                        return nil
                    end,
                    ListFooterComponent = function()
                        -- Line: 277
                        -- upvalues: showDefaultLoadingIndicators (val), ListFooterComponent (val), React (upval)
                        -- upvalues: u55 (val), FooterLoadingIndicator (val)
                        if not showDefaultLoadingIndicators then
                            if ListFooterComponent then
                                return React.createElement(ListFooterComponent, nil)
                            end

                            return nil
                        end

                        if not u55 then
                            return nil
                        end

                        if FooterLoadingIndicator then
                            return React.createElement(FooterLoadingIndicator, nil)
                        end

                        if _G.__DEV__ then
                            warn("default activity indicator not available")
                        end

                        return nil
                    end,
                    onEndReached = Object.None,
                    onScroll = function(a1_2)
                        -- Line: 204
                        -- upvalues: u60 (val), onScroll (val), a1 (val), onStartReachedThreshold (val)
                        -- upvalues: onEndReachedThreshold (val), maybeCallOnStartReached (val)
                        -- upvalues: enableRetryOnStartReached (val), data (val), u63 (val), maybeCallOnEndReached (val)
                        -- upvalues: enableRetryOnEndReached (val), u66 (val)
                        -- types: a1_2: userdata
                        u60(function(a1) -- Line: 206
                            return a1 + 1
                        end)

                        if onScroll then
                            onScroll(a1_2)
                        end

                        local v1 = a1_2:GetChildren()[1]
                        local horizontal = a1.horizontal

                        local function v2(a1) -- Line: 82; upvalues: horizontal (val); types: a1: userdata
                            if horizontal then
                                return a1.X
                            end

                            return a1.Y
                        end

                        local v3 = v2(a1_2.AbsoluteSize)
                        local v4 = v2(v1.AbsoluteSize)
                        local v5 = if not a1.inverted then
                            v2(a1_2.CanvasPosition)
                        else
                            (v2(a1_2.AbsoluteCanvasSize)) - v2(a1_2.CanvasPosition) - v3
                        local v6 = v5 < onStartReachedThreshold
                        local v7 = v4 - v3 - v5 < onEndReachedThreshold

                        if v6 then
                            maybeCallOnStartReached()
                        elseif enableRetryOnStartReached
                            and data
                            and #data > 0
                            and u63.current[#data] then
                            u63.current[#data] = false
                        end

                        if v7 then
                            maybeCallOnEndReached()
                            return
                        end

                        if enableRetryOnEndReached
                            and data
                            and #data > 0
                            and u66.current[#data] then
                            u66.current[#data] = false
                        end
                    end,
                    maintainVisibleContentPosition = {
                        minIndexForVisible = 1,
                        autoscrollToTopThreshold = if not enableAutoscrollToTop then nil else autoscrollToTopThreshold,
                    },
                }
            )
        )
    )
end)

return v1