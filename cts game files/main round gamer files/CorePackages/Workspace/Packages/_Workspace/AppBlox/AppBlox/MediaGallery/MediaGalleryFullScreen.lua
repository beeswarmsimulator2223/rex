-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.MediaGalleryFullScreen
-- Decompile time: 11.39 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AppBlox").Parent
local EventConnection = require(Parent.ReactUtils).EventConnection
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local UIBlox = require(Parent.UIBlox)
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Core.Style.withStyle
local ThumbnailButton = require(script.Parent.ThumbnailButton)
local getShowItems = require(script.Parent.getShowItems)
local v1 = Roact.Component:extend("MediaGalleryFullScreen")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    size = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    items = t.array(
        t.interface({imageId = t.string, isYouTubeVideo = t.optional(t.boolean)})
    ),
    showIndex = t.optional(t.integer),
    onVideoPlayActivated = t.optional(t.callback),
})
v1.defaultProps = {showIndex = 1, size = UDim2.fromScale(1, 1)}

function v1.getDerivedStateFromProps(a1, a2) -- Line: 53; upvalues: getShowItems (val)
    local v1 = nil

    if a2.items ~= a1.items then
        local v2 = getShowItems(a1)
        v1 = {
            items = a1.items,
            itemsToShow = v2,
            showArrows = #v2 > 1,
            focusIndex = math.min(a2.focusIndex or 1, #v2),
        }
    end

    if a2.showIndex ~= a1.showIndex then
        v1 = v1 or {}
        v1.showIndex = a1.showIndex
        v1.focusIndex = math.min(a1.showIndex, #a1.items)
    end

    return v1
end

function v1.init(a1) -- Line: 76; upvalues: Roact (val)
    a1.state = {showArrows = true, focusIndex = 1, showIndex = 1}
    local v1, v2 = Roact.createBinding(UDim2.fromScale(1, 1))
    a1.itemFrameSize = v1
    a1.updateItemFrameSize = v2
    v1, v2 = Roact.createBinding(UDim2.new(0, 96, 1, 0))
    a1.arrowButtonSize = v1
    a1.updateArrowButtonSize = v2
    v1, v2 = Roact.createBinding(UDim2.new(0.5, 0, 0.5, 0))
    a1.leftArrowPosition = v1
    a1.updateLeftArrowPosition = v2
    v1, v2 = Roact.createBinding(UDim2.new(0.5, 0, 0.5, 0))
    a1.rightArrowPosition = v1
    a1.updateRightArrowPosition = v2

    function a1.onResize(a1_2) -- Line: 90; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X
        local v1 = a1_2.AbsoluteSize.Y
        local v2 = math.floor(v1 * 1.7777777777777777)

        if X < v2 then
            v1 = math.floor(X / 1.7777777777777777)
        end

        a1.updateItemFrameSize(UDim2.new(0, v2, 0, v1))
    end

    function a1.onImageResize(a1_2) -- Line: 104; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X
        local Y = a1_2.AbsoluteSize.Y

        a1.updateLeftArrowPosition(UDim2.new(0.5, -X / 2, 0.5, 0))
        a1.updateRightArrowPosition(UDim2.new(0.5, X / 2, 0.5, 0))
        a1.updateArrowButtonSize(UDim2.new(0, 96, 0, Y))
    end

    function a1.onUserInputBegan(a1_2) -- Line: 113; upvalues: a1 (val)
        if a1_2.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end

        local focusIndex = a1.state.focusIndex
        local v1 = #a1.props.items

        if a1_2.KeyCode == Enum.KeyCode.Left and focusIndex > 1 then
            a1.showPreviousItem()
            return
        end

        if a1_2.KeyCode == Enum.KeyCode.Right and focusIndex < v1 then
            a1.showNextItem()
        end
    end

    function a1.showPreviousItem() -- Line: 128; upvalues: a1 (val)
        local v1 = a1.state.focusIndex - 1

        if v1 < 1 then
            v1 = 1
        end

        a1:setState({focusIndex = v1})
    end

    function a1.showNextItem() -- Line: 139; upvalues: a1 (val)
        local v1 = #a1.props.items
        local v2 = a1.state.focusIndex + 1

        if v1 < v2 then
            v2 = v1
        end

        a1:setState({focusIndex = v2})
    end

    function a1.cycleNext() -- Line: 151; upvalues: a1 (val)
        local v1 = #a1.props.items
        local v2 = a1.state.focusIndex + 1

        if v1 < v2 then
            v2 = 1
        end

        a1:setState({focusIndex = v2})
    end

    function a1.onVideoPlayActivated(a1_2) -- Line: 163; upvalues: a1 (val)
        if a1.props.onVideoPlayActivated then
            a1.props.onVideoPlayActivated(a1.state.itemsToShow[a1_2].originalIndex)
        end
    end
end

local function renderArrowButton(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 172
    -- upvalues: Roact (val), IconButton (val), Images (val)
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 100,
            Size = a6,
            AnchorPoint = a4,
            Position = a5,
        },
        {
            ArrowButton = Roact.createElement(
                IconButton,
                {
                    showBackground = true,
                    backgroundTransparency = 1,
                    size = UDim2.fromScale(1, 1),
                    icon = Images[a2],
                    isDisabled = a3,
                    onActivated = a7,
                }
            ),
        }
    )
end

function v1.render(a1) -- Line: 192; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 193; upvalues: a1 (val)
        return a1:renderWithProvider(a1_2)
    end)
end

function v1:renderWithProvider(a2)
    -- Line: 198
    -- upvalues: Roact (val), renderArrowButton (val), ThumbnailButton (val), EventConnection (val)
    -- upvalues: UserInputService (val)
    local layoutOrder = self.props.layoutOrder
    local anchorPoint = self.props.anchorPoint
    local position = self.props.position
    local size = self.props.size
    local itemsToShow = self.state.itemsToShow
    local showArrows = self.state.showArrows
    local focusIndex = self.state.focusIndex
    local v1 = itemsToShow[focusIndex]
    local v2 = focusIndex <= 1
    local v3 = #itemsToShow <= focusIndex
    local createElement = Roact.createElement
    local v4 = {
        LayoutOrder = layoutOrder,
        Size = size,
        AnchorPoint = anchorPoint,
        Position = position,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }
    v4[Roact.Change.AbsoluteSize] = self.onResize
    local v5 = {
        LeftArrow = if not showArrows then
            nil
        else
            renderArrowButton(a2, "icons/actions/cycleLeft", v2, Vector2.new(1, 0.5), self.leftArrowPosition, self.arrowButtonSize, self.showPreviousItem),
    }
    local createElement_2 = Roact.createElement
    local v6 = {
        Size = UDim2.new(1, -192, 1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
    }
    v6[Roact.Change.AbsoluteSize] = self.onImageResize
    local v7 = {
        UIAspectRatioConstraint = Roact.createElement(
            "UIAspectRatioConstraint",
            {AspectRatio = 1.7777777777777777}
        ),
    }
    local createElement_3 = Roact.createElement
    local v8 = {
        userInteractionEnabled = true,
        itemKey = focusIndex,
        imageId = v1.imageId,
        isVideo = v1.isYouTubeVideo,
        onActivated = self.cycleNext,
    }
    v8.onPlayActivated = v1.isYouTubeVideo and self.onVideoPlayActivated or nil
    v7.Item = createElement_3(ThumbnailButton, v8)
    v5.FullScreenItemFrame = createElement_2("Frame", v6, v7)
    v5.RightArrow = if not showArrows then
        nil
    else
        renderArrowButton(a2, "icons/actions/cycleRight", v3, Vector2.new(0, 0.5), self.rightArrowPosition, self.arrowButtonSize, self.showNextItem)
    local v9 = showArrows
        and Roact.createElement(
            EventConnection,
            {event = UserInputService.InputBegan, callback = self.onUserInputBegan}
        )
        or nil
    v5.EventConnection = v9

    return createElement("Frame", v4, v5)
end

return v1