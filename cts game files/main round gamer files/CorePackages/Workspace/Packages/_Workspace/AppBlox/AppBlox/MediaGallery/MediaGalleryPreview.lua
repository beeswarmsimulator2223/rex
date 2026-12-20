-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.MediaGalleryPreview
-- Decompile time: 31.41 ms

local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("AppBlox").Parent
local EventConnection = require(Parent.ReactUtils).EventConnection
local Otter = require(Parent.Otter)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local getIconSize = UIBlox.App.ImageSet.getIconSize
local withStyle = UIBlox.Core.Style.withStyle
local t = require(Parent.t)
local ThumbnailButton = require(script.Parent.ThumbnailButton)
local calcMediaGallerySizesFromHeight = require(script.Parent.calcMediaGallerySizesFromHeight)
local calcMediaGallerySizesFromWidth = require(script.Parent.calcMediaGallerySizesFromWidth)
local getShowItems = require(script.Parent.getShowItems)
local u65 = getIconSize(IconSize.Medium)
local u66 = {frequency = 4, dampingRatio = 1}
local v1 = Roact.Component:extend("MediaGalleryPreview")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    size = t.optional(t.UDim2),
    fullWidth = t.optional(t.boolean),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    items = t.array(
        t.strictInterface({imageId = t.string, isYouTubeVideo = t.optional(t.boolean)})
    ),
    numberOfThumbnails = t.optional(t.integer),
    onPreviewActivated = t.optional(t.callback),
    onThumbnailActivated = t.optional(t.callback),
    onVideoPlayActivated = t.optional(t.callback),
})
v1.defaultProps = {numberOfThumbnails = 5, fullWidth = false, size = UDim2.fromScale(1, 1)}

function v1.getDerivedStateFromProps(a1, a2) -- Line: 77; upvalues: getShowItems (val)
    if a2.items == a1.items and a2.numberOfThumbnails == a1.numberOfThumbnails then
        return
    end

    local v1, v2, v3 = getShowItems(a1)

    return {
        items = a1.items,
        numberOfThumbnails = a1.numberOfThumbnails,
        itemsToShow = v1,
        youTubeVideoItemsSize = v2,
        imageItemsSize = v3,
        animationOn = v3 > 1,
        animatedIndex = v2 + 1,
        selectedIndex = v2 + 1,
    }
end

function v1.init(a1) -- Line: 95; upvalues: Otter (val), Roact (val)
    a1.state = {
        numberOfThumbnails = 1,
        youTubeVideoItemsSize = 0,
        imageItemsSize = 0,
        animationOn = false,
        animatedIndex = 1,
        selectedIndex = 1,
        showArrows = false,
        focusIndex = 1,
    }
    a1.animationTime = 0
    a1.scrolling = false
    a1.scrollMotor = Otter.createSingleMotor(0)
    local v1, v2 = Roact.createBinding(UDim2.fromScale(1, 1))
    a1.contentSize = v1
    a1.updateContentSize = v2
    v1, v2 = Roact.createBinding(UDim2.fromScale(1, 0.5))
    a1.previewSize = v1
    a1.updatePreviewSize = v2
    v1, v2 = Roact.createBinding(UDim2.fromScale(1, 0.5))
    a1.paginationSize = v1
    a1.updatePaginationSize = v2
    v1, v2 = Roact.createBinding(UDim2.fromScale(0, 0))
    a1.thumbnailSize = v1
    a1.updateThumbnailSize = v2
    v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.canvasPosition = v1
    a1.updateCanvasPosition = v2
    v1, v2 = Roact.createBinding(0)
    a1.progress = v1
    a1.updateProgress = v2
    v1, v2 = Roact.createBinding(0)
    a1.previewTransparency = v1
    a1.updatePreviewTransparency = v2

    function a1.onResize(a1_2) -- Line: 122; upvalues: a1 (val)
        a1:updateSizes(a1_2)
        a1.updateCanvasPosition(Vector2.new(a1:getCanvasPositionX(), 0))
    end

    function a1.onMouseLeave(a1_2, a2) -- Line: 127; upvalues: a1 (val)
        if a2.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        a1.resetAnimation()

        a1:setState(function(a1_2) -- Line: 133; upvalues: a1 (upval)
            local selectedIndex = a1_2.selectedIndex
            local v1 = a1.getNextFocusIndex(selectedIndex)

            return {
                animationOn = 1 < a1_2.imageItemsSize,
                animatedIndex = selectedIndex,
                focusIndex = v1,
            }
        end)
    end

    function a1.onPreviewActivated() -- Line: 145; upvalues: a1 (val)
        a1.resetAnimation()
        a1:setState({animationOn = false})

        if a1.props.onPreviewActivated then
            a1.props.onPreviewActivated(a1.state.itemsToShow[a1.state.selectedIndex].originalIndex)
        end
    end

    function a1.onMouseEnterPagination(a1_2, a2) -- Line: 160; upvalues: a1 (val)
        if a2.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        a1:setState(function(a1) -- Line: 165
            if a1.showArrows then
                return
            end

            return {showArrows = true}
        end)
    end

    function a1.onMouseLeavePagination(a1_2, a2) -- Line: 176; upvalues: a1 (val)
        if a2.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        a1:setState(function(a1) -- Line: 181
            if not a1.showArrows then
                return
            end

            return {showArrows = false}
        end)
    end

    function a1.onCycleLeftActivated() -- Line: 192; upvalues: a1 (val)
        if a1.scrolling then
            return
        end

        local v1 = math.max(a1.state.focusIndex - 1, 1)
        a1.resetAnimation()
        a1:setState({animationOn = false, focusIndex = v1})
    end

    function a1.onCycleRightActivated() -- Line: 206; upvalues: a1 (val)
        if a1.scrolling then
            return
        end

        local v1 = #a1.props.items
        local v2 = math.min(a1.state.focusIndex + 1, v1)

        a1.resetAnimation()
        a1:setState({animationOn = false, focusIndex = v2})
    end

    function a1.onItemActivated(a1_2) -- Line: 221; upvalues: a1 (val)
        local isYouTubeVideo = a1.state.itemsToShow[a1_2].isYouTubeVideo
        local selectedIndex = a1.state.selectedIndex

        a1.resetAnimation()
        a1:setState({animationOn = false, selectedIndex = not isYouTubeVideo and a1_2 or nil})

        if isYouTubeVideo then
            a1.onVideoPlayActivated(a1_2)
        end

        if a1.props.onThumbnailActivated then
            a1.props.onThumbnailActivated(selectedIndex, a1_2)
        end
    end

    function a1.onItemPlayActivated(a1_2) -- Line: 241; upvalues: a1 (val)
        a1.resetAnimation()
        a1:setState({animationOn = false})
        a1.onVideoPlayActivated(a1_2)
    end

    function a1.onVideoPlayActivated(a1_2) -- Line: 250; upvalues: a1 (val)
        if a1.props.onVideoPlayActivated then
            a1.props.onVideoPlayActivated(a1.state.itemsToShow[a1_2].originalIndex)
        end
    end

    function a1.getNextFocusIndex(a1_2) -- Line: 259; upvalues: a1 (val)
        local focusIndex = a1.state.focusIndex
        local numberOfThumbnails = a1.props.numberOfThumbnails

        if a1_2 < focusIndex then
            return a1_2
        end

        if focusIndex + numberOfThumbnails <= a1_2 then
            return a1_2 - numberOfThumbnails + 1
        end

        return focusIndex
    end

    function a1.resetAnimation() -- Line: 274; upvalues: a1 (val)
        a1.animationTime = 0
        a1.updateProgress(0)
        a1.updatePreviewTransparency(0)
    end

    function a1.renderSteppedCallback(a1_2) -- Line: 280; upvalues: a1 (val)
        a1.animationTime = a1.animationTime + a1_2
        local v1 = a1.animationTime - 4.5

        if not (5 < a1.animationTime) then
            a1.updateProgress(a1.animationTime / 5)

            if v1 > 0 then
                a1.updatePreviewTransparency(v1 / 0.5)
            end

            return
        end

        a1.animationTime = 0
        a1.updateProgress(0)

        local animatedIndex = a1.state.animatedIndex
        local youTubeVideoItemsSize = a1.state.youTubeVideoItemsSize
        local imageItemsSize = a1.state.imageItemsSize
        local v2 = (animatedIndex - youTubeVideoItemsSize) % imageItemsSize + 1 + youTubeVideoItemsSize

        a1:setState({animatedIndex = v2, selectedIndex = v2, focusIndex = a1.getNextFocusIndex(v2)})
    end

    function a1.scrollMotorOnStep(a1_2) -- Line: 310; upvalues: a1 (val)
        a1.updateCanvasPosition(Vector2.new(a1_2, 0))
    end

    function a1.scrollMotorOnComplete() -- Line: 314; upvalues: a1 (val)
        a1.scrolling = false
    end

    a1.scrollMotor:onStep(a1.scrollMotorOnStep)
    a1.scrollMotor:onComplete(a1.scrollMotorOnComplete)
end

function v1.render(a1)
    -- Line: 322
    -- upvalues: withStyle (val), Roact (val), IconButton (val), u65 (val), Images (val), EventConnection (val)
    -- upvalues: RunService (val)
    local u39
    local layoutOrder = a1.props.layoutOrder
    local anchorPoint = a1.props.anchorPoint
    local position = a1.props.position
    local size = a1.props.size
    local numberOfThumbnails = a1.props.numberOfThumbnails
    local v1 = #a1.props.items
    local itemsToShow = a1.state.itemsToShow
    local showArrows = a1.state.showArrows
    local focusIndex = a1.state.focusIndex
    local selectedIndex = a1.state.selectedIndex
    local animationOn = a1.state.animationOn
    local youTubeVideoItemsSize = a1.state.youTubeVideoItemsSize
    local imageItemsSize = a1.state.imageItemsSize
    local u30 = false

    if v1 > 1 then
        u30 = not animationOn
    end

    if not animationOn then
        u39 = nil
    else
        u39 = (selectedIndex - youTubeVideoItemsSize) % imageItemsSize + 1 + youTubeVideoItemsSize

        if not u39 then
            u39 = nil
        end
    end

    local u47 = numberOfThumbnails < v1
    local u54 = focusIndex <= 1
    local v2 = focusIndex + numberOfThumbnails
    local u66 = #itemsToShow < v2

    return withStyle(function(a1_2)
        -- Line: 346
        -- upvalues: Roact (upval), layoutOrder (val), size (val), anchorPoint (val), position (val), a1 (val)
        -- upvalues: u30 (val), animationOn (val), u39 (val), itemsToShow (val), selectedIndex (val), u47 (val)
        -- upvalues: showArrows (val), IconButton (upval), u65 (upval), Images (upval), u54 (val), u66 (val)
        -- upvalues: EventConnection (upval), RunService (upval)
        local v1
        local createElement = Roact.createElement
        local v2 = {
            LayoutOrder = layoutOrder,
            Size = size,
            AnchorPoint = anchorPoint,
            Position = position,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
        }
        v2[Roact.Change.AbsoluteSize] = a1.onResize
        local InputEnded = Roact.Event.InputEnded
        v2[InputEnded] = u30 and a1.onMouseLeave or nil
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = a1.contentSize}
        local v5 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 24),
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v6 = {LayoutOrder = 1, BackgroundTransparency = 1, Size = a1.previewSize}
        local v7 = {}

        if not animationOn then
            v1 = nil
        else
            local createElement_5 = Roact.createElement
            v1 = createElement_5(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ZIndex = -1,
                    Size = UDim2.fromScale(1, 1),
                    Image = u39 and itemsToShow[u39].imageId,
                },
                {
                    Corner = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 8)}
                    ),
                }
            )
                or nil
        end

        v7.AnimationLabel = v1
        local createElement_7 = Roact.createElement
        local v8 = {
            Size = UDim2.fromScale(1, 1),
            Image = itemsToShow[selectedIndex].imageId,
            ImageTransparency = a1.previewTransparency,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            ZIndex = 1,
        }
        v8[Roact.Event.Activated] = a1.onPreviewActivated
        v7.Button = createElement_7(
            "ImageButton",
            v8,
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
            }
        )
        v5.Preview = createElement_4("Frame", v6, v7)
        local createElement_9 = Roact.createElement
        v6 = {
            LayoutOrder = 2,
            Size = a1.paginationSize,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
        }
        local InputBegan = Roact.Event.InputBegan
        v6[InputBegan] = u47 and a1.onMouseEnterPagination or nil
        local InputEnded_2 = Roact.Event.InputEnded
        v6[InputEnded_2] = u47 and a1.onMouseLeavePagination or nil
        v7 = {}
        v1 = showArrows
            and Roact.createElement(
                IconButton,
                {
                    size = UDim2.new(0, u65, 1, 0),
                    anchorPoint = Vector2.new(0, 0.5),
                    position = UDim2.fromScale(0, 0.5),
                    icon = Images["icons/actions/cycleLeft"],
                    isDisabled = u54,
                    onActivated = a1.onCycleLeftActivated,
                }
            )
            or nil
        v7.LeftArrow = v1
        v7.Scroller = a1:renderScroller(a1_2)
        v1 = showArrows
            and Roact.createElement(
                IconButton,
                {
                    size = UDim2.new(0, u65, 1, 0),
                    anchorPoint = Vector2.new(1, 0.5),
                    position = UDim2.fromScale(1, 0.5),
                    icon = Images["icons/actions/cycleRight"],
                    isDisabled = u66,
                    onActivated = a1.onCycleRightActivated,
                }
            )
            or nil
        v7.RightArrow = v1
        v5.Pagination = createElement_9("Frame", v6, v7)
        v3.Content = createElement_2("Frame", v4, v5)
        local v9 = animationOn
            and Roact.createElement(
                EventConnection,
                {event = RunService.RenderStepped, callback = a1.renderSteppedCallback}
            )
            or nil
        v3.EventConnection = v9

        return createElement("Frame", v2, v3)
    end)
end

function v1:renderScroller(a2) -- Line: 432; upvalues: Roact (val), u65 (val)
    return Roact.createElement(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            ScrollBarThickness = 0,
            ClipsDescendants = true,
            Selectable = false,
            Size = UDim2.new(1, -u65 * 2, 1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            CanvasPosition = self.canvasPosition,
        },
        self:renderThumbnails(a2)
    )
end

function v1:renderThumbnails(a2) -- Line: 447; upvalues: Roact (val), ThumbnailButton (val)
    local createElement_2, createElement_3, imageId, v1, v2, v3, v4, v5, v6, v7, v8
    local selectedIndex = self.state.selectedIndex
    local animationOn = self.state.animationOn
    local animatedIndex = self.state.animatedIndex
    local v9 = {
        ListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
            }
        ),
    }

    for i, v in ipairs(self.state.itemsToShow) do
        v3 = i == selectedIndex
        v4 = animationOn and i == animatedIndex
        imageId = v.imageId and v.imageId ~= ""
        v5 = "item" .. i
        createElement_2 = Roact.createElement
        v6 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = i,
            Size = v1.thumbnailSize,
        }
        v7 = {}
        createElement_3 = Roact.createElement
        v8 = {
            useScaledPlayButton = true,
            itemKey = i,
            imageId = v.imageId,
            isVideo = v.isYouTubeVideo,
            isSelected = v3,
        }
        v8.onActivated = imageId and v1.onItemActivated or nil
        v8.onPlayActivated = v.isYouTubeVideo and v1.onItemPlayActivated or nil
        v7.Thumbnail = createElement_3(ThumbnailButton, v8)
        v7.TimerBar = v4 and v1:renderTimerBar(v2) or nil
        v9[v5] = (createElement_2("Frame", v6, v7))
    end

    return v9
end

function v1:renderTimerBar(a2) -- Line: 488; upvalues: Roact (val)
    local UIDefault = a2.Theme.UIDefault
    local SecondaryContent = a2.Theme.SecondaryContent

    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 100,
            Size = UDim2.new(1, 0, 0, 2),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
        },
        {
            Background = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = self.thumbnailSize,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    BackgroundColor3 = UIDefault.Color,
                    BackgroundTransparency = UIDefault.Transparency,
                },
                {
                    Corner = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 8)}
                    ),
                    Progress = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            ClipsDescendants = true,
                            Size = self.progress:map(function(a1) -- Line: 513
                                return UDim2.fromScale(a1, 1)
                            end),
                        },
                        {
                            Foreground = Roact.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    Size = self.thumbnailSize,
                                    BackgroundColor3 = SecondaryContent.Color,
                                    BackgroundTransparency = SecondaryContent.Transparency,
                                },
                                {
                                    Corner = Roact.createElement(
                                        "UICorner",
                                        {CornerRadius = UDim.new(0, 8)}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

function v1.didUpdate(a1, a2, a3) -- Line: 535
    if a1.state.focusIndex ~= a3.focusIndex then
        a1:scrollToNewIndex()
    end

    if a1.state.selectedIndex ~= a3.selectedIndex then
        a1.updatePreviewTransparency(0)
    end
end

function v1:updateSizes(a2)
    -- Line: 545
    -- upvalues: calcMediaGallerySizesFromWidth (val), calcMediaGallerySizesFromHeight (val)
    local X = a2.AbsoluteSize.X
    local Y = a2.AbsoluteSize.Y
    local numberOfThumbnails = self.props.numberOfThumbnails
    local v1 = calcMediaGallerySizesFromWidth(X, numberOfThumbnails, self.props.fullWidth)

    if Y < v1.contentSize.Y.Offset then
        v1 = calcMediaGallerySizesFromHeight(Y, numberOfThumbnails, self.props.fullWidth)
    end

    self.updateContentSize(v1.contentSize)
    self.updatePreviewSize(v1.previewSize)
    self.updatePaginationSize(v1.paginationSize)
    self.updateThumbnailSize(v1.thumbnailSize)
end

function v1:getCanvasPositionX() -- Line: 561
    local focusIndex = self.state.focusIndex
    local Offset = (self.thumbnailSize:getValue()).X.Offset

    return (focusIndex - 1) * (Offset + 12)
end

function v1:scrollToNewIndex() -- Line: 567; upvalues: Otter (val), u66 (val)
    local X = (self.canvasPosition:getValue()).X
    local v1 = self:getCanvasPositionX()

    self.scrollMotor:setGoal((Otter.instant(X)))
    self.scrollMotor:setGoal((Otter.spring(v1, u66)))

    self.scrolling = true
end

return v1