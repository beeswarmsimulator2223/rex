-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ScrollingAppCarousel.ScrollingAppCarousel
-- Decompile time: 14.11 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("AppBlox").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local Otter = require(Parent.Otter)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local ArgCheck = require(Parent.ArgCheck)
local AppCarousel = require(script.Parent.AppCarousel)
local ScrollButton = require(script.Parent.ScrollButton)
local Images = UIBlox.App.ImageSet.Images
local u48 = game:DefineFastFlag("AXFixScrollingCarouselShowRightButton", false)
local u49 = Images["icons/actions/cycleLeft"]
local u50 = Images["icons/actions/cycleRight"]
local u51 = {frequency = 2, dampingRatio = 0.9, restingPositionLimit = 0.5, restingVelocityLimit = 0.1}
local u56 = Roact.PureComponent:extend("ScrollingAppCarousel")
u56.defaultProps = {carouselMargin = 0}
u56.validateProps = t.strictInterface({
    items = t.table,
    index = t.numberMin(1),
    itemCount = t.number,
    itemWidth = t.numberMin(1),
    itemPadding = t.number,
    carouselMargin = t.number,
    carouselHeight = t.number,
    canvasWidth = t.number,
    styleProps = t.optional(t.table),
    isScrollingDisabled = t.optional(t.boolean),
    onChangeCanvasPosition = t.callback,
    onRefCallback = t.optional(t.callback),
    shouldExpandToFitContentHeight = t.optional(t.boolean),
})

function u56.getScrollState(a1, a2, a3) -- Line: 76
    local v1 = a1 + a2
    return {maxNumOfItemsVisible = math.floor((a3 + a2) / v1)}
end

function u56:handleMouseEvent(a2, a3) -- Line: 85
    if a2.UserInputType == Enum.UserInputType.MouseMovement then
        self:setState({hoveringCarousel = a3})
    end
end

function u56:handleScroll(a2) -- Line: 93
    if self.state.animationActive then
        return
    end

    local index = self.props.index
    local maxNumOfItemsVisible = self.state.maxNumOfItemsVisible

    self:scrollToIndex(index, index + (a2 and maxNumOfItemsVisible or -maxNumOfItemsVisible))
end

function u56:handleResize(a2) -- Line: 104; upvalues: Cryo (val)
    if self._isMounted then
        local v1 = a2.AbsoluteSize.X - 2 * self.props.carouselMargin
        self:setState(
            (Cryo.Dictionary.join(
                {absoluteWidth = a2.AbsoluteSize.X, carouselWidth = v1},
                (self.getScrollState(self.props.itemWidth, self.props.itemPadding, v1))
            ))
        )
    end
end

function u56:scrollToIndex(a2, a3)
    -- Line: 115
    -- upvalues: ArgCheck (val), UserGameSettings (val), Otter (val), u51 (val)
    ArgCheck.assert(not self.props.isScrollingDisabled, "scrolling should be disabled")

    local itemCount = self.props.itemCount
    local v1 = self.props.itemWidth + self.props.itemPadding
    local v2 = math.max(math.min(a3, itemCount - self.state.maxNumOfItemsVisible + 1), 1)
    local v3 = (a2 - 1) * v1
    local v4 = (v2 - 1) * v1

    self:destroyMotor()
    self:createMotor(v3)

    if UserGameSettings.ReducedMotion then
        self.carouselMotor:setGoal((Otter.instant(v4)))
        return
    end

    self.carouselMotor:setGoal((Otter.spring(v4, u51)))
end

function u56:createMotor(a2) -- Line: 137; upvalues: Otter (val)
    self.carouselMotor = Otter.createSingleMotor(a2)
    self.carouselMotor:onStep(function(a1) -- Line: 139; upvalues: self (val)
        self:setState({animationActive = true, canvasPosition = Vector2.new(a1, 0)})
    end)

    self.carouselMotor:onComplete(function() -- Line: 145; upvalues: self (val)
        self:destroyMotor()
        self:setState({animationActive = false})
    end)
end

function u56:destroyMotor() -- Line: 153
    if self.carouselMotor then
        self.carouselMotor:destroy()

        self.carouselMotor = nil
    end
end

function u56.init(a1) -- Line: 160; upvalues: Roact (val)
    a1:setState({
        carouselWidth = 0,
        hoveringCarousel = false,
        animationActive = false,
        maxNumOfItemsVisible = 0,
        absoluteWidth = 0,
        canvasPosition = Vector2.new(0, 0),
    })

    a1.carouselMotor = nil

    function a1.onMouseEnter(a1_2, a2) -- Line: 172; upvalues: a1 (val)
        if a1._isMounted then
            a1:handleMouseEvent(a2, true)
        end
    end

    function a1.onMouseLeave(a1_2, a2) -- Line: 178; upvalues: a1 (val)
        if a1._isMounted then
            a1:handleMouseEvent(a2, false)
        end
    end

    a1.frameRef = Roact.createRef()

    function a1.onResize(a1_2) -- Line: 186; upvalues: a1 (val)
        if a1._isMounted then
            a1:handleResize(a1_2)

            if a1.props.onResize then
                a1.props.onResize(a1_2)
            end
        end
    end

    function a1.scrollLeft() -- Line: 195; upvalues: a1 (val)
        if a1._isMounted then
            a1:handleScroll(false)
        end
    end

    function a1.scrollRight() -- Line: 201; upvalues: a1 (val)
        if a1._isMounted then
            a1:handleScroll(true)
        end
    end
end

function u56.getDerivedStateFromProps(a1, a2) -- Line: 208; upvalues: Cryo (val), u56 (val)
    local v1 = math.max(0, a2.absoluteWidth - 2 * a1.carouselMargin)
    return Cryo.Dictionary.join(
        {carouselWidth = v1},
        u56.getScrollState(a1.itemWidth, a1.itemPadding, v1)
    )
end

function u56.didMount(a1) -- Line: 215
    a1._isMounted = true
    a1:handleResize((a1.frameRef:getValue()))
end

function u56.didUpdate(a1, a2, a3) -- Line: 221
    local v1 = a1.props.itemCount < a2.itemCount
    local v2 = a1.props.itemWidth ~= a2.itemWidth
    local v3 = a1.props.itemPadding ~= a2.itemPadding
    local v4 = a1.state.maxNumOfItemsVisible ~= a3.maxNumOfItemsVisible

    if not a1.props.isScrollingDisabled and (v1 or v2 or v3 or v4) then
        a1:scrollToIndex(a1.props.index, a2.index)
    end
end

function u56.willUnmount(a1) -- Line: 233
    a1._isMounted = false
    a1:destroyMotor()
end

function u56.render(a1)
    -- Line: 238
    -- upvalues: u48 (val), Roact (val), ScrollButton (val), u49 (val), u50 (val), AppCarousel (val)
    local v1
    local carouselMargin = a1.props.carouselMargin
    local carouselHeight = a1.props.carouselHeight
    local v2 = nil
    local v3 = nil

    if a1.state.hoveringCarousel then
        local isScrollingDisabled = a1.props.isScrollingDisabled
        v1 = false

        if 1 < a1.props.index then
            v1 = not isScrollingDisabled
        end

        local v4 = if not u48 then
            a1.props.index + a1.state.maxNumOfItemsVisible < a1.props.itemCount
        else
            a1.props.index + a1.state.maxNumOfItemsVisible < a1.props.itemCount
                and not isScrollingDisabled

        if v1 then
            v2 = Roact.createElement(
                ScrollButton,
                {icon = u49, callback = a1.scrollLeft}
            )
        end

        if v4 then
            v3 = Roact.createElement(
                ScrollButton,
                {icon = u50, callback = a1.scrollRight}
            )
        end
    end

    local v5 = if not a1.props.styleProps then
        UDim2.fromScale(0, 0)
    else
        if not a1.props.styleProps.leftPosition then
            UDim2.fromScale(0, 0)
        else
            UDim2.new(0, a1.props.styleProps.leftPosition, 0, 0)
    v1 = if not a1.props.styleProps then
        UDim2.fromScale(1, 0)
    else
        if not a1.props.styleProps.rightPosition then
            UDim2.fromScale(1, 0)
        else
            UDim2.new(1, a1.props.styleProps.rightPosition, 0, 0)
    local createElement_3 = Roact.createElement
    local v6 = {
        Size = UDim2.new(1, carouselMargin, 0, carouselHeight),
        AutomaticSize = if not a1.props.shouldExpandToFitContentHeight then nil else Enum.AutomaticSize.Y,
        Position = UDim2.fromOffset(-carouselMargin, 0),
        BackgroundTransparency = 1,
    }
    v6[Roact.Event.InputBegan] = a1.onMouseEnter
    v6[Roact.Event.InputEnded] = a1.onMouseLeave
    v6[Roact.Change.AbsoluteSize] = a1.onResize
    v6[Roact.Ref] = a1.frameRef

    return createElement_3(
        "Frame",
        v6,
        {
            LeftMargin = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = v5,
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.new(0, carouselMargin, 1, 0),
                },
                {ScrollLeftButton = v2}
            ),
            Carousel = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -2 * carouselMargin, 1, 0),
                    AutomaticSize = if not a1.props.shouldExpandToFitContentHeight then
                        nil
                    else
                        Enum.AutomaticSize.Y,
                    Position = UDim2.fromOffset(carouselMargin, 0),
                },
                {
                    InnerCarouselContent = Roact.createElement(
                        AppCarousel,
                        {
                            carouselHeight = carouselHeight,
                            canvasWidth = a1.props.canvasWidth,
                            items = a1.props.items,
                            onChangeCanvasPosition = a1.props.onChangeCanvasPosition,
                            onRefCallback = a1.props.onRefCallback,
                            canvasPosition = a1.state.canvasPosition,
                            scrollingAnimationActive = if not a1.props.isScrollingDisabled then
                                a1.state.animationActive
                            else
                                true,
                            shouldExpandToFitContentHeight = a1.props.shouldExpandToFitContentHeight,
                        }
                    ),
                }
            ),
            RightMargin = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = v1,
                    AnchorPoint = Vector2.new(1, 0),
                    Size = UDim2.new(0, carouselMargin, 1, 0),
                },
                {ScrollRightButton = v3}
            ),
        }
    )
end

return u56