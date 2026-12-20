-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiMuralSection
-- Decompile time: 6.00 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local CollectionViews = require(Parent.CollectionViews)
local useCollectionLayout = CollectionViews.useCollectionLayout
local maybeForceDarkTheme = CollectionViews.maybeForceDarkTheme

require(Parent.SduiCoreSystem)

local FFlagLuaAppCompositionAlways = (require(Parent.SharedFlags)).FFlagLuaAppCompositionAlways

local function MuralArtImage(a1) -- Line: 42; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        "ImageLabel",
        {
            ZIndex = -1,
            Size = UDim2.fromScale(1, 1),
            Image = a1.image,
            ScaleType = Enum.ScaleType.Crop,
            BackgroundColor3 = v1.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v1.Color.Surface.Surface_0.Transparency,
        },
        {
            UICorner = if not (0 < a1.cornerRadius) then
                nil
            else
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: FFlagLuaAppCompositionAlways (val), useCollectionLayout (val), React (val), View (val)
    -- upvalues: MuralArtImage (val), maybeForceDarkTheme (val)
    -- types: a1: table
    local appCompositionEnabled = FFlagLuaAppCompositionAlways

    if not appCompositionEnabled then
        appCompositionEnabled = a1.appCompositionEnabled

        if not appCompositionEnabled then
            appCompositionEnabled = a1.sduiContext.appCompositionEnabled
        end
    end

    local v1 = useCollectionLayout()
    local v2 = false

    if a1.contentTag ~= nil then
        v2 = string.find(a1.contentTag, "padding", 1, true) ~= nil
    end

    local margin = if not a1.fullBleed then
        0
    else
        if not appCompositionEnabled then 0 else v1.margin
    local v3 = a1.cornerRadius or 0
    local v4, u33 = React.useBinding(0)
    local v5 = React.useCallback(
        function(a1) -- Line: 69; upvalues: u33 (val); types: a1: userdata
            u33(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local useMemo = React.useMemo
    local v6 = {
        a1.content,
        appCompositionEnabled,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        a1.startRow,
        a1.numUpdatesToDelayImpressions,
        a1.index,
        a1.selectionOrderBase,
        a1.pageSideMargin,
    }
    local v7 = useMemo(
        function() -- Line: 74; upvalues: a1 (val), React (upval), appCompositionEnabled (val)
            if not a1.content then
                return nil
            end

            return React.cloneElement(
                a1.content,
                {
                    extraLocalProps = {
                        appCompositionEnabled = appCompositionEnabled,
                        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                        verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                        startRow = a1.startRow,
                        numUpdatesToDelayImpressions = a1.numUpdatesToDelayImpressions,
                        index = a1.index,
                        selectionOrderBase = a1.selectionOrderBase,
                        pageSideMargin = a1.pageSideMargin,
                    },
                }
            )
        end,
        v6
    )
    local v8 = {
        Art = if not a1.backgroundMuralUrl then
            nil
        else
            React.createElement(
                View,
                {
                    ZIndex = -1,
                    testId = "--sdui-mural-section-art",
                    Position = UDim2.new(0, -margin, 0, 0),
                    Size = v4:map(function(a1) -- Line: 108; upvalues: margin (val); types: a1: number
                        return UDim2.new(1, 2 * margin, 0, (math.ceil(a1)))
                    end),
                },
                {
                    Image = React.createElement(
                        MuralArtImage,
                        {image = a1.backgroundMuralUrl, cornerRadius = v3}
                    ),
                }
            ),
    }
    local createElement_3 = React.createElement
    local v9 = {testId = "--sdui-mural-section-content"}
    local v10 = {["col size-full-0 auto-y"] = true}
    local v11 = false

    if a1.backgroundMuralUrl ~= nil then
        v11 = not v2
    end

    v10["padding-y-xxlarge"] = v11
    v10[a1.contentTag or ""] = a1.contentTag ~= nil
    v9.tag = v10
    v9.onAbsoluteSizeChanged = v5
    v8.Content = createElement_3(
        View,
        v9,
        {Content = v7}
    )

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "--sdui-mural-section",
        },
        {
            Section = maybeForceDarkTheme(React.createElement(React.Fragment, nil, v8), a1.colorMode == "Dark"),
        }
    )
end)