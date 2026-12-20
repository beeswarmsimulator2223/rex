-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.Carousel.FreeFlowCarousel
-- Decompile time: 3.14 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local FitFrameOnAxis = (require(Parent_2.FitFrame)).FitFrameOnAxis
local isCallable = require(Parent.Utility.isCallable)
local CarouselHeader = require(Parent_3.CarouselHeader)
local HorizontalCarousel = require(Parent_3.HorizontalCarousel)
local v1 = Roact.PureComponent:extend("FreeFlowCarousel")
v1.validateProps = t.strictInterface({
    identifier = t.optional(t.callback),
    headerText = t.optional(t.string),
    onSeeAll = t.optional(t.callback),
    itemList = t.array(t.any),
    renderItem = t.callback,
    itemSize = t.optional(t.Vector2),
    itemPadding = t.optional(t.number),
    carouselMargin = t.optional(t.number),
    innerPadding = t.optional(t.number),
    layoutOrder = t.optional(t.integer),
    loadNext = t.optional(t.callback),
    maxNumOfItemsVisible = t.optional(t.integer),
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
v1.defaultProps = {headerText = "", innerPadding = 12, itemPadding = 12, carouselMargin = 24}

function v1.render(a1)
    -- Line: 77
    -- upvalues: Roact (val), FitFrameOnAxis (val), CarouselHeader (val), HorizontalCarousel (val)
    local innerPadding = a1.props.innerPadding
    local carouselMargin = a1.props.carouselMargin

    return Roact.createElement(
        FitFrameOnAxis,
        {
            BackgroundTransparency = 1,
            axis = FitFrameOnAxis.Axis.Vertical,
            minimumSize = UDim2.fromScale(1, 0),
            LayoutOrder = a1.props.layoutOrder,
            contentPadding = UDim.new(0, innerPadding),
        },
        {
            CarouselHeader = Roact.createElement(
                CarouselHeader,
                {
                    layoutOrder = 1,
                    headerText = a1.props.headerText,
                    onSeeAll = a1.props.onSeeAll,
                    carouselMargin = carouselMargin,
                }
            ),
            Carousel = Roact.createElement(
                HorizontalCarousel,
                {
                    layoutOrder = 2,
                    identifier = a1.props.identifier,
                    itemList = a1.props.itemList,
                    renderItem = a1.props.renderItem,
                    itemSize = a1.props.itemSize,
                    itemPadding = innerPadding,
                    carouselMargin = carouselMargin,
                    loadNext = a1.props.loadNext,
                    maxNumOfItemsVisible = a1.props.maxNumOfItemsVisible,
                    viewabilityConfigCallbackPairs = a1.props.viewabilityConfigCallbackPairs,
                }
            ),
        }
    )
end

return v1