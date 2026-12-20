-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.Carousel.HorizontalCarousel
-- Decompile time: 12.19 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Images = require(Parent.ImageSet.Images)
local ScrollButton = require(Parent_4.ScrollButton)
local isCallable = require(Parent_2.Utility.isCallable)
local BidirectionalFlatList = (require(Parent_3.VirtualizedList)).BidirectionalFlatList
local Promise = require(Parent_3.Promise)
local LuauPolyfill = require(Parent_3.LuauPolyfill)
local u33 = Images["icons/actions/cycleLeft"]
local u34 = Images["icons/actions/cycleRight"]
local v1 = Roact.PureComponent:extend("HorizontalCarousel")
v1.validateProps = t.strictInterface({
    itemList = t.array(t.any),
    renderItem = t.callback,
    identifier = t.optional(t.callback),
    itemSize = t.optional(t.Vector2),
    itemPadding = t.optional(t.number),
    carouselMargin = t.optional(t.number),
    layoutOrder = t.optional(t.integer),
    loadNext = t.optional(t.callback),
    loadPrevious = t.optional(t.callback),
    animateScrolling = t.optional(t.boolean),
    maxNumOfItemsVisible = t.optional(t.integer),
    onContentSizeChange = t.optional(t.callback),
    viewabilityConfigCallbackPairs = t.optional(
        t.array(
            t.strictInterface({
                viewabilityConfig = t.strictInterface({
                    minimumViewTime = t.optional(t.number),
                    viewAreaCoveragePercentThreshold = t.optional(t.number),
                    itemVisiblePercentThreshold = t.optional(t.number),
                    waitForInteraction = t.optional(t.boolean),
                }),
                onViewableItemsChanged = isCallable,
            })
        )
    ),
})
v1.defaultProps = {itemPadding = 12, maxNumOfItemsVisible = 0, itemSize = Vector2.new(1, 1)}

local function updateScrollState(a1, a2, a3, a4)
    -- Line: 119
    -- types: a1: number?, a2: number, a3: number?, a4: number?
    if a1 == nil then
        return {}
    end

    if a3 ~= nil and a3 ~= 0 then
        local v1 = a1
        local v2 = true
        local v3 = true

        if v1 <= 1 then
            v1 = 1
            v2 = false
        elseif a3 < v1 then
            v1 = a3
            v3 = false
        end

        if a3 < v1 + a2 then
            v3 = false
        end

        return {index = v1, showLeftButton = v2, showRightButton = v3, numOfItems = a3}
    end

    return {showLeftButton = false, showRightButton = false}
end

local function v2(a1) -- Line: 165; upvalues: Promise (val); types: a1: function
    if not a1 then
        return nil
    end

    return Promise.is(a1) and a1 or Promise.promisify(a1)
end

function v1.getDerivedStateFromProps(a1, a2)
    -- Line: 172
    -- upvalues: updateScrollState (val)
    -- types: a1: table, a2: table
    local v1 = #a1.itemList

    if a2.numOfItems ~= v1 then
        return (updateScrollState(a2.index, a2.maxNumOfItemsVisible, v1))
    end

    return nil
end

function v1.init(a1) -- Line: 180; upvalues: Roact (val), LuauPolyfill (val), updateScrollState (val)
    a1.frameRef = Roact.createRef()
    a1.listRef = Roact.createRef()
    local u7 = {anchorIndex = 1}

    a1:setState({
        index = 1,
        hovering = false,
        showLeftButton = false,
        showRightButton = false,
        numOfItems = 0,
        maxNumOfItemsVisible = a1.props.maxNumOfItemsVisible,
    })

    function a1.onMouseEnter(a1_2, a2)
        -- Line: 197
        -- upvalues: a1 (val), u7 (ref), LuauPolyfill (upval), updateScrollState (upval)
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1:setState(function(a1)
                -- Line: 199
                -- upvalues: u7 (upval), LuauPolyfill (upval), updateScrollState (upval)
                return LuauPolyfill.Object.assign(
                    updateScrollState(u7.anchorIndex, a1.maxNumOfItemsVisible, a1.numOfItems),
                    {hovering = true}
                )
            end)
        end
    end

    function a1.onMouseLeave(a1_2, a2) -- Line: 209; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1:setState({hovering = false})
        end
    end

    function a1.onResize(a1_2) -- Line: 217; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X
        a1:setState(function(a1, a2) -- Line: 219; upvalues: X (val)
            return {
                maxNumOfItemsVisible = math.floor(X / (a2.itemSize.X + a2.itemPadding)),
            }
        end)
    end

    function a1.onScrollUpdate(a1_2) -- Line: 225; upvalues: a1 (val), u7 (ref)
        local v1 = a1.props.itemSize.X + a1.props.itemPadding
        u7 = {
            animationActive = false,
            anchorIndex = math.floor((0 < a1_2.CanvasPosition.X and a1_2.CanvasPosition.X or 0) / v1)
                + 1,
        }
    end

    function a1.scrollLeft() -- Line: 237; upvalues: u7 (ref), a1 (val), updateScrollState (upval)
        if u7.animationActive then
            return
        end

        a1:setState(function(a1_2, a2) -- Line: 241; upvalues: u7 (upval), a1 (upval), updateScrollState (upval)
            local v1 = u7.anchorIndex - a1_2.maxNumOfItemsVisible

            if a1.listRef then
                a1.listRef.current:scrollToIndex({
                    animated = true,
                    index = v1 > 1 and v1 or 1,
                    viewOffset = a2.itemSize.X + a2.itemPadding,
                })
            end

            return (updateScrollState(v1, a1_2.maxNumOfItemsVisible, a1_2.numOfItems))
        end)
    end

    function a1.scrollRight() -- Line: 254; upvalues: u7 (ref), a1 (val), updateScrollState (upval)
        if u7.animationActive then
            return
        end

        a1:setState(function(a1_2, a2) -- Line: 258; upvalues: u7 (upval), a1 (upval), updateScrollState (upval)
            local v1 = u7.anchorIndex + a1_2.maxNumOfItemsVisible

            if a1.listRef then
                a1.listRef.current:scrollToIndex({
                    animated = true,
                    index = v1,
                    viewOffset = a2.itemSize.X + a2.itemPadding,
                })
            end

            return (updateScrollState(v1, a1_2.maxNumOfItemsVisible, a1_2.numOfItems))
        end)
    end

    function a1.proxyKeyExtractor(a1_2, a2) -- Line: 271; upvalues: a1 (val)
        local props = a1.props

        if props.identifier then
            return (props.identifier(a1_2, a2))
        end

        return nil
    end

    function a1.proxyRenderItem(a1_2) -- Line: 276; upvalues: a1 (val)
        return a1.props.renderItem(a1_2.item)
    end

    function a1.getItemLayout(a1_2, a2) -- Line: 281; upvalues: a1 (val)
        local props = a1.props
        local v1 = props.itemSize.X + (props.itemPadding or 0)
        local v2 = v1 * (a2 - 1) + (props.carouselMargin or 0)

        return {
            length = if a2 ~= #a1_2 then v1 else props.itemSize.X,
            offset = v2,
            index = a2,
        }
    end
end

function v1.render(a1)
    -- Line: 295
    -- upvalues: Roact (val), ScrollButton (val), u33 (val), u34 (val), BidirectionalFlatList (val), Promise (val)
    local v1
    local props = a1.props
    local state = a1.state
    local itemList = props.itemList
    local itemSize = props.itemSize
    local itemPadding = props.itemPadding
    local carouselMargin = props.carouselMargin
    local layoutOrder = props.layoutOrder
    local loadNext = props.loadNext
    local loadPrevious = props.loadPrevious
    local v2 = nil

    if state.hovering and state.showLeftButton then
        v2 = Roact.createElement(
            ScrollButton,
            {icon = u33, callback = a1.scrollLeft}
        )
    end

    local v3 = nil

    if state.hovering and state.showRightButton then
        v3 = Roact.createElement(
            ScrollButton,
            {icon = u34, callback = a1.scrollRight}
        )
    end

    local createElement_3 = Roact.createElement
    local v4 = {
        Size = UDim2.new(1, 0, 0, itemSize.Y),
        LayoutOrder = layoutOrder,
        BackgroundTransparency = 1,
    }
    v4[Roact.Ref] = a1.frameRef
    v4[Roact.Event.InputBegan] = a1.onMouseEnter
    v4[Roact.Event.InputEnded] = a1.onMouseLeave
    v4[Roact.Change.AbsoluteSize] = a1.onResize
    local v5 = {}
    local createElement_4 = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.new(0, carouselMargin, 1, 0),
    }
    v5.LeftMargin = createElement_4(
        "Frame",
        v6,
        {ScrollLeftButton = v2}
    )

    if not (0 < state.maxNumOfItemsVisible) then
        v1 = nil
    else
        local createElement_5 = Roact.createElement
        v6 = {}
        v6[Roact.Ref] = a1.listRef
        v6.data = itemList
        v6.renderItem = a1.proxyRenderItem
        v6.keyExtractor = a1.proxyKeyExtractor
        v6.horizontal = true
        v6.initialScrollIndex = 1
        v6.initialNumToRender = 10
        v6.windowSize = 5
        v6.onScroll = a1.onScrollUpdate
        v6.onStartReachedThreshold = 1
        v6.onStartReached = if loadPrevious then
            Promise.is(loadPrevious) and loadPrevious or Promise.promisify(loadPrevious)
        else
            nil
        v6.onEndReachedThreshold = 1
        v6.onEndReached = if loadNext then
            Promise.is(loadNext) and loadNext or Promise.promisify(loadNext)
        else
            nil
        v6.overrideAutomaticCanvasSize = true
        v6.getItemLayout = a1.getItemLayout
        v6.viewabilityConfigCallbackPairs = props.viewabilityConfigCallbackPairs
        v6.ItemSeparatorComponent = if not itemPadding then
            nil
        else
            function() -- Line: 368; upvalues: Roact (upval), itemPadding (val)
                return Roact.createFragment({
                    ItemPadding = Roact.createElement(
                        "UIPadding",
                        {PaddingRight = UDim.new(0, itemPadding)}
                    ),
                })
            end
        v6.showDefaultLoadingIndicators = false
        v6.ListHeaderComponent = if not carouselMargin then
            nil
        else
            function() -- Line: 379; upvalues: Roact (upval), carouselMargin (val)
                return Roact.createFragment({
                    LeftCarouselMargin = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Position = UDim2.fromScale(0, 0),
                            AnchorPoint = Vector2.new(0, 0),
                            Size = UDim2.new(0, carouselMargin, 1, 0),
                        }
                    ),
                })
            end
        v6.ListFooterComponent = if not carouselMargin then
            nil
        else
            function() -- Line: 392; upvalues: Roact (upval), carouselMargin (val)
                return Roact.createFragment({
                    RightCarouselMargin = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Position = UDim2.fromScale(0, 0),
                            AnchorPoint = Vector2.new(0, 0),
                            Size = UDim2.new(0, carouselMargin, 1, 0),
                        }
                    ),
                })
            end
        v6.contentContainerStyle = {BackgroundTransparency = 1, ClipsDescendants = false, Size = UDim2.fromScale(0, 1)}
        v6.style = {BackgroundTransparency = 1, ScrollBarThickness = 0}
        v6.onContentSizeChange = props.onContentSizeChange
        v1 = createElement_5(BidirectionalFlatList, v6) or nil
    end

    v5.ScrollerCarousel = v1
    v5.RightMargin = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.new(0, carouselMargin, 1, 0),
        },
        {ScrollRightButton = v3}
    )

    return createElement_3("Frame", v4, v5)
end

return v1