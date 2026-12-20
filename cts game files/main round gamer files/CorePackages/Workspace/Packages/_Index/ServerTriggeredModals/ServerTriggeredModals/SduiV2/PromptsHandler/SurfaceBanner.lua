-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.PromptsHandler.SurfaceBanner
-- Decompile time: 6.07 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AppNavBar = require(Parent.AppNavBar)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SignalsReact = require(Parent.SignalsReact)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local View = Foundation.View
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local useStatusBarHeight = RobloxAppHooks.useStatusBarHeight
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local VisibilityControl = AppNavBar.VisibilityControl
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)

local function noopGetter() -- Line: 31
    return nil
end

return React.memo(function(a1)
    -- Line: 35
    -- upvalues: useStatusBarHeight (val), useTopBarHeight (val), React (val), VisibilityControl (val)
    -- upvalues: useComponentConfig (val), noopGetter (val), SignalsReact (val), View (val), SduiFeatureEntryPoint (val)
    -- upvalues: FFlagPromptsActionEventLogging (val)
    -- types: a1: table
    local v1
    local u2 = useStatusBarHeight()
    local u4 = useTopBarHeight()
    local v2, u9 = React.useState(0)
    local v3 = VisibilityControl.getHeaderBinding()
    local v4 = a1.identifier ~= nil
    local v5 = useComponentConfig(a1.configKey, a1.identifier)
    local v6 = if not v4 then nil else v5
    local backgroundStyle = if not v6 then
        nil
    else
        if not v6.props then nil else v6.props.backgroundStyle
    local v7 = SignalsReact.useSignalState(if not v6 then noopGetter else if not v6.propSignals then noopGetter else if not v6.propSignals.backgroundStyle then noopGetter else v6.propSignals.backgroundStyle)
    local data = if backgroundStyle == nil then
        if v7 == nil then nil else v7.data
    else
        backgroundStyle
    local v8 = v3:map(function(a1) -- Line: 71; upvalues: u2 (val), u4 (val); types: a1: number
        return UDim2.new(0, 0, 0, (math.max(u2, a1 * u4)))
    end)
    local v9 = v3:map(function(a1) -- Line: 81; upvalues: u2 (val), u4 (val); types: a1: number
        return UDim2.new(1, 0, 0, (math.max(0, u2 - a1 * u4)))
    end)
    local surfaceBannerContent = a1.surfaceBannerContent
    local canvasTopPadding = surfaceBannerContent
        and surfaceBannerContent.props and surfaceBannerContent.props.canvasTopPadding
        or 0
    local v10 = if not surfaceBannerContent then
        nil
    else
        React.cloneElement(
            surfaceBannerContent,
            {canvasTopPadding = canvasTopPadding + v2}
        )
    local createElement = React.createElement
    local v11 = {Content = v10}
    v11.Filler = if not v4 then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 2,
                backgroundStyle = data,
                AnchorPoint = Vector2.new(0, 1),
                Position = v8,
                Size = v9,
            }
        )
    local createElement_3 = React.createElement
    local v12 = {
        ZIndex = 2,
        Position = v8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        onAbsoluteSizeChanged = function(a1) -- Line: 111; upvalues: u9 (val); types: a1: userdata
            u9(a1.AbsoluteSize.Y)
        end,
    }
    local v13 = {}

    if not v4 then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local v14 = {
            shouldDisplayLoading = false,
            shouldDisplayError = false,
            configKey = a1.configKey,
            identifier = a1.identifier,
            appPage = a1.appPage,
        }
        v14.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
            nil
        else
            {promptInstanceId = if not a1.identifier then nil else a1.identifier}
        v1 = createElement_4(SduiFeatureEntryPoint, v14)
    end

    v13.SurfaceBanner = v1
    v11.Banner = createElement_3(View, v12, v13)

    return createElement(
        View,
        {tag = "size-full"},
        v11
    )
end)