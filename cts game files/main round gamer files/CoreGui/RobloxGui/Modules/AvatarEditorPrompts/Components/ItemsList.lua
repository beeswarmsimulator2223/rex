-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.ItemsList
-- Decompile time: 11.77 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Skeleton = (require(CorePackages.Packages.Foundation)).Skeleton
local VerticalScrollViewWithMargin = UIBlox.App.Container.VerticalScrollViewWithMargin
local withStyle = UIBlox.Style.withStyle
local EmptyState = UIBlox.App.Indicator.EmptyState
local ListSection = require(script.ListSection)
local Parent = script.Parent.Parent
local GetAssetsDifference = require(Parent.GetAssetsDifference)
local AddAnalyticsInfo = require(Parent.Actions.AddAnalyticsInfo)

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local v1 = Roact.PureComponent:extend("ItemsList")
v1.validateProps = t.strictInterface({
    humanoidDescription = t.optional(t.instanceOf("HumanoidDescription")),
    loadingFailed = t.boolean,
    retryLoadDescription = t.callback,
    itemListScrollableUpdated = t.optional(t.callback),
    addAnalyticsInfo = t.callback,
})

function v1.init(a1) -- Line: 42; upvalues: Roact (val), GetAssetsDifference (val)
    a1:setState({canvasSizeY = 0, loading = true})

    a1.mounted = false
    a1.frameRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(false)
    a1.topGradientVisibleBinding = v1
    a1.updateTopGradientVisibleBinding = v2
    v1, v2 = Roact.createBinding(false)
    a1.bottomGradientVisibleBinding = v1
    a1.updateBottomGradientVisibleBinding = v2
    a1.addedSectionRef = Roact.createRef()
    a1.removedSectionRef = Roact.createRef()
    a1.noChangedAssetsRef = Roact.createRef()
    a1.lastWasScrollable = nil

    function a1.checkIsScrollable() -- Line: 61; upvalues: a1 (val)
        local v1 = a1.frameRef:getValue()

        if not v1 or not a1.props.itemListScrollableUpdated then
            return
        end

        local v2 = v1.AbsoluteSize.Y < a1.state.canvasSizeY

        if v2 ~= a1.lastWasScrollable then
            a1.lastWasScrollable = v2
            a1.props.itemListScrollableUpdated(v2, v1.AbsoluteSize.Y)
        end
    end

    function a1.onContentSizeChanged(a1_2) -- Line: 79; upvalues: a1 (val)
        a1:setState({canvasSizeY = a1_2.AbsoluteContentSize.Y})
    end

    function a1.firstEntryPositionChanged(a1_2) -- Line: 85; upvalues: a1 (val)
        local v1 = a1.frameRef:getValue()

        if not v1 then
            return
        end

        if a1_2.AbsolutePosition.Y < v1.AbsolutePosition.Y then
            a1.updateTopGradientVisibleBinding(true)
            return
        end

        a1.updateTopGradientVisibleBinding(false)
    end

    function a1.lastEntryPositionChanged(a1_2) -- Line: 98; upvalues: a1 (val)
        local v1 = a1.frameRef:getValue()

        if not v1 then
            return
        end

        local v2 = a1_2.AbsolutePosition.Y + a1_2.AbsoluteSize.Y

        if v1.AbsolutePosition.Y + v1.AbsoluteSize.Y < v2 then
            a1.updateBottomGradientVisibleBinding(true)
            return
        end

        a1.updateBottomGradientVisibleBinding(false)
    end

    function a1.loadAssetNames() -- Line: 113; upvalues: GetAssetsDifference (upval), a1 (val)
        coroutine.wrap(function() -- Line: 114; upvalues: GetAssetsDifference (upval), a1 (upval)
            (GetAssetsDifference(a1.props.humanoidDescription)):andThen(
                function(a1_2) -- Line: 115; upvalues: a1 (upval)
                    if a1.mounted then
                        a1.props.addAnalyticsInfo(a1_2.addedAssetIds, a1_2.removedAssetIds)

                        a1:setState({
                            loading = false,
                            addedAssetNames = a1_2.addedNames,
                            removedAssetNames = a1_2.removedNames,
                        })
                    end
                end,
                function(a1_2) -- Line: 125; upvalues: a1 (upval)
                    if a1.mounted then
                        a1:setState({loading = false})
                    end
                end
            )
        end)()
    end

    function a1.onRetryLoading() -- Line: 135; upvalues: a1 (val)
        a1:setState({loading = true})

        if a1.props.humanoidDescription then
            a1.loadAssetNames()
            return
        end

        a1.props.retryLoadDescription()
    end
end

function v1:createEntriesList()
    -- Line: 148
    -- upvalues: RobloxTranslator (val), Roact (val), RoactGamepad (val), ListSection (val)
    local v1, v2
    local v3 = {}
    local v4 = #self.state.addedAssetNames

    if v4 > 0 then
        v4 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.Adding")
        local createElement = Roact.createElement
        v1 = RoactGamepad.Focusable[ListSection]
        v2 = {
            headerText = v4,
            items = self.state.addedAssetNames,
            layoutOrder = 1,
            isFirstSection = true,
            isLastSection = #self.state.removedAssetNames == 0,
            NextSelectionDown = self.removedSectionRef,
        }
        v2[Roact.Ref] = self.addedSectionRef

        table.insert(v3, (createElement(v1, v2)))

        if #self.state.removedAssetNames > 0 then
            table.insert(
                v3,
                (Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, 20),
                    }
                ))
            )
        end
    end

    v4 = #self.state.removedAssetNames

    if v4 > 0 then
        v4 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.Removing")
        local createElement_3 = Roact.createElement
        v1 = RoactGamepad.Focusable[ListSection]
        v2 = {
            headerText = v4,
            items = self.state.removedAssetNames,
            layoutOrder = 3,
            isFirstSection = #self.state.addedAssetNames == 0,
            isLastSection = true,
            NextSelectionUp = self.addedSectionRef,
        }
        v2[Roact.Ref] = self.removedSectionRef

        table.insert(v3, (createElement_3(v1, v2)))
    end

    v4 = false

    if #self.state.addedAssetNames == 0 then
        v4 = #self.state.removedAssetNames == 0
    end

    if v4 then
        local v5 = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.NoChangedAssets")
        local createElement_4 = Roact.createElement
        v2 = RoactGamepad.Focusable[ListSection]
        local v6 = {
            headerText = v5,
            items = {},
            layoutOrder = 1,
            isFirstSection = true,
            isLastSection = true,
        }
        v6[Roact.Ref] = self.noChangedAssetsRef

        table.insert(v3, (createElement_4(v2, v6)))
    end

    return v3
end

function v1.renderItemsList(a1)
    -- Line: 217
    -- upvalues: withStyle (val), Roact (val), RoactGamepad (val), VerticalScrollViewWithMargin (val)
    return withStyle(function(a1_2)
        -- Line: 218
        -- upvalues: a1 (val), Roact (upval), RoactGamepad (upval), VerticalScrollViewWithMargin (upval)
        local Theme = a1_2.Theme
        local v1 = a1:createEntriesList()
        local createElement = Roact.createElement
        local v2 = {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        v2[Roact.Change.AbsoluteContentSize] = a1.onContentSizeChanged
        v1.Layout = createElement("UIListLayout", v2)
        local createElement_2 = Roact.createElement
        local Frame = RoactGamepad.Focusable.Frame
        v2 = {
            defaultChild = a1.addedSectionRef,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
        }
        v2[Roact.Ref] = a1.frameRef

        return createElement_2(
            Frame,
            v2,
            {
                TopGradient = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Visible = a1.topGradientVisibleBinding,
                        Size = UDim2.new(1, 0, 0, 30),
                        Position = UDim2.fromScale(0, 0),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                    },
                    {
                        UIGradient = Roact.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Color),
                                    (ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)),
                                }),
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    (NumberSequenceKeypoint.new(1, 1)),
                                }),
                            }
                        ),
                    }
                ),
                ScrollView = Roact.createElement(
                    VerticalScrollViewWithMargin,
                    {
                        size = UDim2.fromScale(1, 1),
                        canvasSizeY = UDim.new(0, a1.state.canvasSizeY),
                    },
                    v1
                ),
                BottomGradient = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Visible = a1.bottomGradientVisibleBinding,
                        Size = UDim2.new(1, 0, 0, 30),
                        Position = UDim2.fromScale(0, 1),
                        AnchorPoint = Vector2.new(0, 1),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                    },
                    {
                        UIGradient = Roact.createElement(
                            "UIGradient",
                            {
                                Rotation = 90,
                                Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Color),
                                    (ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)),
                                }),
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    (NumberSequenceKeypoint.new(1, 0)),
                                }),
                            }
                        ),
                    }
                ),
            }
        )
    end)
end

function v1.renderLoading(a1) -- Line: 294; upvalues: Roact (val), Skeleton (val)
    return Roact.createElement(
        Skeleton,
        {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
    )
end

function v1:renderFailed() -- Line: 302; upvalues: Roact (val), EmptyState (val), RobloxTranslator (val)
    return Roact.createElement(
        EmptyState,
        {
            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.ItemsListLoadingFailed"),
            size = UDim2.fromScale(1, 1),
            onActivated = self.onRetryLoading,
        }
    )
end

function v1.render(a1) -- Line: 310
    local loading = a1.state.loading and not a1.props.loadingFailed

    if loading then
        return a1:renderLoading()
    end

    if a1.state.addedAssetNames then
        return a1:renderItemsList()
    end

    return a1:renderFailed()
end

function v1.didMount(a1) -- Line: 322
    a1.mounted = true

    if a1.props.humanoidDescription then
        a1.loadAssetNames()
    end

    a1.checkIsScrollable()
end

function v1.didUpdate(a1, a2, a3) -- Line: 331; upvalues: Roact (val)
    a1.checkIsScrollable()

    if a2.humanoidDescription ~= a1.props.humanoidDescription then
        a1:setState({loading = true, addedAssetNames = Roact.None, removedAssetNames = Roact.None})
        a1.loadAssetNames()
    end
end

function v1.willUnmount(a1) -- Line: 345
    a1.mounted = false
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 349; upvalues: AddAnalyticsInfo (val)
        return {
            addAnalyticsInfo = function(a1_2) -- Line: 351; upvalues: a1 (val), AddAnalyticsInfo (upval)
                return a1(AddAnalyticsInfo(a1_2))
            end,
        }
    end
)(v1)