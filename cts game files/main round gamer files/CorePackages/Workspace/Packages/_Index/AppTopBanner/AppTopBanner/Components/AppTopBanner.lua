-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTopBanner.AppTopBanner.Components.AppTopBanner
-- Decompile time: 5.51 ms

local AppTopBanner = script:FindFirstAncestor("AppTopBanner")
local Parent = AppTopBanner.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagUseSignalsForAppTopBanner = require(Parent.SharedFlags).FFlagUseSignalsForAppTopBanner
local useSignalState = if not FFlagUseSignalsForAppTopBanner then
    nil
else
    require(Parent.SignalsReact).useSignalState
local GetAppTopBannerStore = if not FFlagUseSignalsForAppTopBanner then
    nil
else
    require(AppTopBanner.Stores.GetAppTopBannerStore)
local useTokens = Foundation.Hooks.useTokens
local AppTopBannerType = require(AppTopBanner.Enums.AppTopBannerType)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u53 = {deviceStatusBarHeight = 0, contentMaps = {}}

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: Cryo (val), u53 (val), useTokens (val), React (val), FFlagUseSignalsForAppTopBanner (val)
    -- upvalues: GetAppTopBannerStore (val), useSignalState (val), useSelector (val), AppTopBannerType (val)
    -- upvalues: Foundation (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local callback, u55, u82, u91, v1
    local u7 = Cryo.Dictionary.join(u53, a1)
    local v2 = useTokens()
    local v3, u14 = React.useState(0)
    local v4 = if not FFlagUseSignalsForAppTopBanner then nil else GetAppTopBannerStore(false)

    if not FFlagUseSignalsForAppTopBanner then
        u55 = useSelector(
            (React.useCallback(
                function(a1) -- Line: 61
                    if a1.AppTopBanner then
                        return a1.AppTopBanner.expanded
                    end

                    return false
                end,
                {}
            ))
        )
        v1 = useSelector(
            (React.useCallback(
                function(a1) -- Line: 65
                    return a1.AppTopBanner and a1.AppTopBanner.appTopBannerContentProps
                end,
                {}
            ))
        )
        callback = useSelector(
            (React.useCallback(
                function(a1) -- Line: 69
                    return a1.AppTopBanner and a1.AppTopBanner.onAppTopBannerClick
                end,
                {}
            ))
        )
        u82 = useSelector(
            (React.useCallback(
                function(a1) -- Line: 73
                    return a1.AppTopBanner and a1.AppTopBanner.appTopBannerContentHeight
                end,
                {}
            ))
        )
        u91 = useSelector(
            (React.useCallback(
                function(a1) -- Line: 77
                    if a1.AppTopBanner then
                        return a1.AppTopBanner.isDisabled
                    end

                    return false
                end,
                {}
            ))
        )
    else
        u55 = useSignalState(v4.getExpanded)
        v1 = useSignalState(v4.getAppTopBannerContentProps)
        callback = useSignalState(v4.getOnAppTopBannerClick).callback
        u82 = useSignalState(v4.getAppTopBannerContentHeight)
        u91 = useSignalState(v4.getIsDisabled)
    end

    local useEffect = React.useEffect
    local v5 = {u82, u55, u7.deviceStatusBarHeight, u91}

    useEffect(
        function() -- Line: 85; upvalues: u55 (ref), u91 (ref), u14 (val), u82 (ref), u7 (ref)
            if u55 and not u91 then
                u14(u82 + u7.deviceStatusBarHeight)
                return
            end

            u14(0)
        end,
        v5
    )

    local v6 = if not FFlagUseSignalsForAppTopBanner then
        useSelector(
            (React.useCallback(
                function(a1) -- Line: 105; upvalues: AppTopBannerType (upval)
                    if a1.AppTopBanner then
                        return a1.AppTopBanner.appTopBannerType
                    end

                    return AppTopBannerType.None
                end,
                {}
            ))
        )
    else
        useSignalState(v4.getAppTopBannerType)
    local v7 = u7.contentMaps[v6]
    v5 = React.createElement(
        Foundation.View,
        {
            Size = UDim2.new(1, 0, 0, v3),
            backgroundStyle = v2.Color.Extended.Green.Green_800,
            onActivated = callback,
            padding = {
                left = UDim.new(0, v2.Padding.XLarge),
                right = UDim.new(0, v2.Padding.XLarge),
                top = UDim.new(0, u7.deviceStatusBarHeight),
            },
        },
        {content = if not v7 then nil else React.createElement(v7, v1)}
    )

    return if not (v3 > 0) or u91 then
        nil
    else
        React.createElement(
            FocusRoot,
            {surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.Auxiliary},
            v5
        )
end)