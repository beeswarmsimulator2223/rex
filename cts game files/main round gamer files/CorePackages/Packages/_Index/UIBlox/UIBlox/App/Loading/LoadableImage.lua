-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Loading.LoadableImage
-- Decompile time: 17.90 ms

local u0 = nil
pcall(function() -- Line: 5; upvalues: u0 (ref)
    u0 = game:GetService("RbxAnalyticsService")
end)

local Parent_3 = script.Parent
local Parent_4 = Parent_3.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Core = Parent.Core
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local Skeleton = (require(Parent_2.Foundation)).Skeleton
local DebugProps = require(Parent_3.Enum.DebugProps)
local LoadingStrategy = require(Parent_3.Enum.LoadingStrategy)
local withStyle = require(Parent.Core.Style.withStyle)
local getClosestRadius = require(Parent_4.Loading.getClosestRadius)
local Images = require(Parent.App.ImageSet.Images)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local validateImageSetData = require(Core.ImageSet.Validator.validateImageSetData)
local ContentProvider = require(Parent.App.Context.ContentProvider)
local u64 = Roact.PureComponent:extend("LoadableImage")
local strictInterface = t.strictInterface
local v1 = {
    AnchorPoint = t.optional(t.Vector2),
    BackgroundColor3 = t.optional(t.Color3),
    BackgroundTransparency = t.optional(t.number),
    cornerRadius = t.optional(t.UDim),
    Image = t.optional(t.union(t.string, validateImageSetData)),
    ImageColor3 = t.optional(t.Color3),
    ImageTransparency = t.optional(t.number),
    ImageRectOffset = t.optional(t.union(t.Vector2, t.table)),
    ImageRectSize = t.optional(t.union(t.Vector2, t.table)),
    LayoutOrder = t.optional(t.integer),
    loadingImage = t.optional(t.union(t.string, t.table)),
    loadingStrategy = t.optional(LoadingStrategy.isEnumValue),
    loadingTimeout = t.optional(t.numberPositive),
    renderOnLoading = t.optional(t.callback),
    renderOnFailed = t.optional(t.callback),
    MaxSize = t.optional(t.Vector2),
    MinSize = t.optional(t.Vector2),
    onLoaded = t.optional(t.callback),
    Position = t.optional(t.UDim2),
    ScaleType = t.optional(t.enum(Enum.ScaleType)),
    Size = t.UDim2,
    TileSize = t.optional(t.UDim2),
    useShimmerAnimationWhileLoading = t.optional(t.boolean),
    showFailedStateWhenLoadingFailed = t.optional(t.boolean),
    ZIndex = t.optional(t.integer),
    shouldHandleReloads = t.optional(t.boolean),
    contentProvider = t.union(t.instanceOf("ContentProvider"), t.table),
}
v1[DebugProps.forceLoading] = (t.optional(t.boolean))
v1[DebugProps.forceFailed] = (t.optional(t.boolean))
u64.validateProps = strictInterface(v1)
u64.defaultProps = {
    BackgroundTransparency = 0,
    useShimmerAnimationWhileLoading = false,
    showFailedStateWhenLoadingFailed = false,
    loadingTimeout = 30,
    shouldHandleReloads = false,
    cornerRadius = UDim.new(0, 0),
    MaxSize = Vector2.new((1 / 0), (1 / 0)),
    MinSize = Vector2.new(0, 0),
    loadingStrategy = LoadingStrategy.Default,
}

function u64.init(a1) -- Line: 114; upvalues: Roact (val)
    a1.currentImageLoadIndex = 0
    a1:setState({eagerRetrying = false})

    a1.imageRef = Roact.createRef()
    a1._isMounted = false
end

function u64:renderShimmer(a2, a3, a4) -- Line: 124; upvalues: Roact (val), Skeleton (val), getClosestRadius (val)
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = self.props.AnchorPoint,
            BackgroundColor3 = a2.PlaceHolder.Color,
            BackgroundTransparency = a2.PlaceHolder.Transparency,
            LayoutOrder = self.props.LayoutOrder,
            Position = self.props.Position,
            Size = self.props.Size,
            ZIndex = self.props.ZIndex,
        },
        {
            Shimmer = Roact.createElement(
                Skeleton,
                {
                    Size = UDim2.fromScale(1, 1),
                    radius = getClosestRadius(
                        {
                            None = a4.Radius.None,
                            Small = a4.Radius.Small,
                            Medium = a4.Radius.Medium,
                            Large = a4.Size.Size_300,
                            XLarge = a4.Radius.Large,
                            Circle = a4.Radius.Circle,
                        },
                        self.props.cornerRadius
                    ),
                }
            ),
            UISizeConstraint = a3,
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = self.props.cornerRadius}
            ) or nil,
        }
    )
end

function u64:defaultRenderOnFail(a2, a3) -- Line: 153; upvalues: Images (val), Roact (val), ImageSetComponent (val)
    local cornerRadius = self.props.cornerRadius
    local v1 = Images["icons/status/imageunavailable"]
    local v2 = v1.ImageRectSize / Images.ImagesResolutionScale
    local createElement = Roact.createElement
    local v3 = {
        BorderSizePixel = 0,
        AnchorPoint = self.props.AnchorPoint,
        BackgroundColor3 = a2.PlaceHolder.Color,
        BackgroundTransparency = a2.PlaceHolder.Transparency,
        LayoutOrder = self.props.LayoutOrder,
        Position = self.props.Position,
        Size = self.props.Size,
        ZIndex = self.props.ZIndex,
    }
    local v4 = {}
    local createElement_2 = Roact.createElement
    local Label = ImageSetComponent.Label
    local v5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = v1,
        ImageColor3 = a2.UIDefault.Color,
        ImageTransparency = a2.UIDefault.Transparency,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, v2.X, 0, v2.Y),
    }
    local v6 = {}
    local v7 = cornerRadius ~= UDim.new(0, 0)
        and Roact.createElement(
            "UICorner",
            {CornerRadius = cornerRadius}
        )
        or nil
    v6.UICorner = v7
    v4.EmptyIcon = createElement_2(Label, v5, v6)
    v4.UISizeConstraint = a3
    local v8 = cornerRadius ~= UDim.new(0, 0)
        and Roact.createElement(
            "UICorner",
            {CornerRadius = cornerRadius}
        )
        or nil
    v4.UICorner = v8

    return createElement("Frame", v3, v4)
end

function u64:isImageNonNil() -- Line: 189; upvalues: Roact (val)
    local v1 = false

    if self.props.Image ~= Roact.None then
        v1 = self.props.Image ~= nil
    end

    return v1
end

function u64:getCurrentImageAssetFetchStatus(a2) -- Line: 193
    local None = a2[self:getAssetFetchStatusStateKey(self.currentImageLoadIndex)]

    if None == nil then
        None = Enum.AssetFetchStatus.None
    end

    return None
end

function u64:isLoadingComplete(a2) -- Line: 203
    local v1 = self:getCurrentImageAssetFetchStatus(a2)

    if v1 ~= Enum.AssetFetchStatus.None and v1 ~= Enum.AssetFetchStatus.Loading then
        if v1 ~= Enum.AssetFetchStatus.Failure and v1 ~= Enum.AssetFetchStatus.TimedOut then
            return true
        end

        if a2.eagerRetrying then
            return false
        end

        return true
    end

    return false
end

function u64.render(a1)
    -- Line: 216
    -- upvalues: DebugProps (val), Roact (val), withStyle (val), LoadingStrategy (val), ImageSetComponent (val)
    local AnchorPoint = a1.props.AnchorPoint
    local LayoutOrder = a1.props.LayoutOrder
    local Size = a1.props.Size
    local Position = a1.props.Position
    local BackgroundColor3 = a1.props.BackgroundColor3
    local BackgroundTransparency = a1.props.BackgroundTransparency
    local cornerRadius = a1.props.cornerRadius
    local ScaleType = a1.props.ScaleType
    local ZIndex = a1.props.ZIndex
    local Image = a1.props.Image
    local ImageTransparency = a1.props.ImageTransparency
    local ImageRectOffset = a1.props.ImageRectOffset
    local ImageRectSize = a1.props.ImageRectSize
    local ImageColor3 = a1.props.ImageColor3
    local MaxSize = a1.props.MaxSize
    local MinSize = a1.props.MinSize
    local renderOnLoading = a1.props.renderOnLoading
    local renderOnFailed = a1.props.renderOnFailed
    local loadingImage = a1.props.loadingImage
    local loadingStrategy = a1.props.loadingStrategy
    local useShimmerAnimationWhileLoading = a1.props.useShimmerAnimationWhileLoading
    local showFailedStateWhenLoadingFailed = a1.props.showFailedStateWhenLoadingFailed
    local u51 = a1:isImageNonNil()

    if u51 then
        u51 = a1:isLoadingComplete(a1.state)
    end

    local v1 = a1:getCurrentImageAssetFetchStatus(a1.state)
    local u59 = v1 ~= Enum.AssetFetchStatus.None
    local u63 = v1 == Enum.AssetFetchStatus.Failure
    local v2 = false

    if a1.props[DebugProps.forceLoading] then
        u51 = false
    end

    if a1.props[DebugProps.forceFailed] then
        u63 = true
    end

    if MaxSize.X ~= (1 / 0) or MaxSize.Y ~= (1 / 0) or MinSize.X ~= 0 or MinSize.Y ~= 0 then
        v2 = true
    end

    local u105 = v2

    if u105 then
        u105 = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = MaxSize, MinSize = MinSize}
        )
    end

    return (withStyle(function(a1_2)
        -- Line: 264
        -- upvalues: u63 (ref), renderOnFailed (val), showFailedStateWhenLoadingFailed (val), a1 (val), u105 (val)
        -- upvalues: u51 (ref), renderOnLoading (val), loadingStrategy (val), LoadingStrategy (upval)
        -- upvalues: useShimmerAnimationWhileLoading (val), u59 (val), Roact (upval), ImageSetComponent (upval)
        -- upvalues: AnchorPoint (val), BackgroundColor3 (val), BackgroundTransparency (val), Image (val)
        -- upvalues: loadingImage (val), ImageTransparency (val), ImageRectOffset (val), ImageRectSize (val)
        -- upvalues: ImageColor3 (val), LayoutOrder (val), Position (val), ScaleType (val), Size (val), ZIndex (val)
        -- upvalues: cornerRadius (val)
        local Theme = a1_2.Theme
        local Tokens = a1_2.Tokens

        if u63 and renderOnFailed then
            return renderOnFailed()
        end

        if u63 and showFailedStateWhenLoadingFailed then
            return a1:defaultRenderOnFail(Theme, u105)
        end

        if not u51 and renderOnLoading and loadingStrategy ~= LoadingStrategy.Default then
            return renderOnLoading()
        end

        if not u51 and useShimmerAnimationWhileLoading and loadingStrategy ~= LoadingStrategy.Default then
            return a1:renderShimmer(Theme, u105, Tokens)
        end

        local v1 = u51 or loadingStrategy == LoadingStrategy.Default
        local v2 = nil

        if not u51 and renderOnLoading and loadingStrategy == LoadingStrategy.Default then
            v2 = renderOnLoading()
        end

        local v3 = nil

        if not u51
            and useShimmerAnimationWhileLoading
            and loadingStrategy == LoadingStrategy.Default
            and u59 then
            v3 = a1:renderShimmer(Theme, u105, Tokens)
        end

        local createElement = Roact.createElement
        local Label = ImageSetComponent.Label
        local v4 = {AnchorPoint = AnchorPoint}
        v4.BackgroundColor3 = BackgroundColor3 or Theme.PlaceHolder.Color
        v4.BackgroundTransparency = BackgroundTransparency or Theme.PlaceHolder.Transparency
        v4.BorderSizePixel = 0
        v4.Image = v1 and Image or loadingImage
        v4.ImageTransparency = ImageTransparency
        v4.ImageRectOffset = ImageRectOffset
        v4.ImageRectSize = ImageRectSize
        v4.ImageColor3 = v1 and ImageColor3 or nil
        v4.LayoutOrder = LayoutOrder
        v4.Position = Position
        v4.ScaleType = ScaleType
        v4.TileSize = a1.props.TileSize
        v4.Size = Size
        v4.ZIndex = ZIndex
        v4[Roact.Ref] = a1.imageRef
        local v5 = {UISizeConstraint = u105}
        local v6 = cornerRadius ~= UDim.new(0, 0)
            and Roact.createElement(
                "UICorner",
                {CornerRadius = cornerRadius}
            )
            or nil
        v5.UICorner = v6
        v5.OnLoading = v2
        v5.Shimmer = v3

        return createElement(Label, v4, v5)
    end))
end

function u64:maybeCallOnLoaded(a2) -- Line: 328
    if self.props.onLoaded then
        local v1 = self:isLoadingComplete(a2)
        local v2 = self:isLoadingComplete(self.state)

        if not v1 and v2 then
            self.props.onLoaded()
        end
    end
end

function u64.didUpdate(a1, a2, a3) -- Line: 338
    if a2.Image ~= a1.props.Image then
        a1:loadImage()
    end

    a1:maybeCallOnLoaded(a3)
end

function u64.didMount(a1) -- Line: 345
    a1._isMounted = true
    a1:loadImage()
end

function u64.willUnmount(a1) -- Line: 353
    a1._isMounted = false
    a1:dropConnections()
end

function u64.isTerminalStatus(a1, a2) -- Line: 358
    local v1 = true

    if a2 ~= Enum.AssetFetchStatus.Success then
        v1 = true

        if a2 ~= Enum.AssetFetchStatus.Failure then
            v1 = a2 == Enum.AssetFetchStatus.TimedOut
        end
    end

    return v1
end

function u64:getImageUri() -- Line: 368
    if not self.props.Image then
        return nil
    end

    if typeof(self.props.Image) == "string" then
        return self.props.Image
    end

    return self.props.Image.Image
end

function u64:awaitImageLoaded(a2, a3) -- Line: 382
    if self:isTerminalStatus(a3) then
        return
    end

    local u9 = self:getImageUri()

    if u9 ~= "" then
        self.awaitImageLoadedConnection = self.props.contentProvider:GetAssetFetchStatusChangedSignal(u9):Connect(function(a1)
            -- Line: 393
            -- upvalues: self (val), a2 (val), u9 (val)
            self:updateAssetFetchStatusForImageLoadIndex(a1, a2, u9)
            self:maybeReportCounter("Await", a1)

            if self:isTerminalStatus(a1) and self.awaitImageLoadedConnection then
                self.awaitImageLoadedConnection:Disconnect()

                self.awaitImageLoadedConnection = nil
            end
        end)
        return
    end

    local Success = Enum.AssetFetchStatus.Success
    self:updateAssetFetchStatusForImageLoadIndex(Success, a2, u9)
    self:maybeReportCounter("Await", Success)

    if self:isTerminalStatus(Success) and self.awaitImageLoadedConnection then
        self.awaitImageLoadedConnection:Disconnect()

        self.awaitImageLoadedConnection = nil
    end
end

function u64.maybeReportCounter(a1, a2, a3) -- Line: 411; upvalues: u0 (ref)
    pcall(function() -- Line: 414; upvalues: a2 (val), a3 (val), u0 (upval)
        local v1 = "UIBlox_LoadableImage_" .. a2 .. "_" .. tostring(a3)
        u0:ReportCounter(v1)
    end)
end

function u64:preloadImageWithRetryLogic(a2) -- Line: 426
    local v1
    local u55 = self:getImageUri()
    local v2 = 0
    local None = Enum.AssetFetchStatus.None

    while self._isMounted do
        if v2 > 0 then
            task.wait(math.pow(2, v2 - 1) * 1.5)
        end

        self.props.contentProvider:PreloadAsync(
            {u55},
            function(a1, a2_2) -- Line: 441; upvalues: self (val), u55 (val), None (ref), a2 (val)
                local v1 = self:getImageUri()

                if self._isMounted and v1 == u55 then
                    self:maybeReportCounter("PreloadAsync", a2_2)

                    None = a2_2
                    self:updateAssetFetchStatusForImageLoadIndex(a2_2, a2, u55)
                end
            end
        )

        v1 = self:getImageUri()

        if self._isMounted and v1 == u55 then
            if None == Enum.AssetFetchStatus.Success then
                self:setState({eagerRetrying = false})
                return
            end

            v2 = v2 + 1

            if None == Enum.AssetFetchStatus.Failure and v2 > 3 then
                self:setState({eagerRetrying = false})
                return
            end

            if None == Enum.AssetFetchStatus.TimedOut and v2 > 5 then
                self:setState({eagerRetrying = false})
                return
            end

            self:setState({eagerRetrying = true})
            continue
        end

        return
    end
end

function u64.getAssetFetchStatusStateKey(a1, a2) -- Line: 488
    return "assetFetchStatus_" .. tostring(a2)
end

function u64:updateAssetFetchStatusForImageLoadIndex(a2, a3, a4) -- Line: 492
    self:setState({[self:getAssetFetchStatusStateKey(a3)] = a2})
end

function u64:dropConnections() -- Line: 499
    if self.listenForReloadsConnection then
        self.listenForReloadsConnection:Disconnect()

        self.listenForReloadsConnection = nil
    end

    if self.awaitImageLoadedConnection then
        self.awaitImageLoadedConnection:Disconnect()

        self.awaitImageLoadedConnection = nil
    end
end

function u64:loadImage() -- Line: 510; upvalues: LoadingStrategy (val)
    local u2 = self.currentImageLoadIndex + 1
    self.currentImageLoadIndex = u2
    local u5 = self:getImageUri()
    local loadingStrategy = self.props.loadingStrategy

    self:dropConnections()

    if u5 == nil then
        self:updateAssetFetchStatusForImageLoadIndex(Enum.AssetFetchStatus.Success, u2, u5)
        self:setState({eagerRetrying = false})

        return
    end

    local AssetFetchStatus = self.props.contentProvider:GetAssetFetchStatus(u5)
    self:maybeReportCounter("InitialStatus", AssetFetchStatus)
    self:updateAssetFetchStatusForImageLoadIndex(AssetFetchStatus, u2, u5)

    if self.props.shouldHandleReloads then
        self.listenForReloadsConnection = self.props.contentProvider:GetAssetFetchStatusChangedSignal(u5):Connect(function(a1, a2)
            -- Line: 541
            -- upvalues: self (val), u2 (val), u5 (val)
            self:maybeReportCounter("Reloads", a1)
            self:updateAssetFetchStatusForImageLoadIndex(a1, u2, u5)
        end)
    end

    if loadingStrategy == LoadingStrategy.Eager then
        task.spawn(function() -- Line: 550; upvalues: self (val), u2 (val)
            self:preloadImageWithRetryLogic(u2)
        end)
        return
    end

    if loadingStrategy == LoadingStrategy.Default then
        self:awaitImageLoaded(u2, AssetFetchStatus)
    end
end

return function(a1) -- Line: 558; upvalues: Roact (val), ContentProvider (val), Cryo (val), u64 (val)
    return Roact.createElement(
        ContentProvider.Consumer,
        {
            render = function(a1_2) -- Line: 560; upvalues: Cryo (upval), a1 (val), Roact (upval), u64 (upval)
                return Roact.createElement(
                    u64,
                    (Cryo.Dictionary.join(
                        a1,
                        {contentProvider = a1_2}
                    ))
                )
            end,
        }
    )
end