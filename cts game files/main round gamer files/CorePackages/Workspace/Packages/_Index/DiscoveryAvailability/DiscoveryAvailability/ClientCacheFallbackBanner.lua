-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAvailability.DiscoveryAvailability.ClientCacheFallbackBanner
-- Decompile time: 4.03 ms

local Parent = script:FindFirstAncestor("DiscoveryAvailability").Parent
local AppBlox = require(Parent.AppBlox)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CollectionViews = require(Parent.CollectionViews)
local UIBlox = require(Parent.UIBlox)

require(Parent.LuauPolyfill)

local NotificationModalsManager = require(Parent.NotificationModalsManager)
local usePageSideMargin = CollectionViews.usePageSideMargin
local Banner = AppBlox.Banner
local View = Foundation.View
local Enums = Foundation.Enums
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), useLocalization (val), React (val), usePageSideMargin (val), Responsive (val)
    -- upvalues: NotificationModalsManager (val), UIBlox (val), View (val), Banner (val), Enums (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = useLocalization({
        errorTitle = "Feature.Home.ClientCacheFallbackBanner.Label.Error",
        errorMessage = "Feature.Home.ClientCacheFallbackBanner.Label.RefreshPageToLoadContents",
        refreshButton = "Feature.Home.ClientCacheFallbackBanner.Action.Refresh",
        errorRefreshingToastTitle = "Feature.Home.ClientCacheFallbackBanner.Label.ErrorRefreshingToastTitle",
    })
    local v2 = React.useRef(nil)
    local v3 = usePageSideMargin(v2.current)
    local v4 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v5, u23 = React.useState(false)
    local useCallback = React.useCallback
    local v6 = {a1.onRefreshButtonClick, u5.errorRefreshingToastTitle}
    local v7 = useCallback(
        function()
            -- Line: 45
            -- upvalues: u23 (val), a1 (val), NotificationModalsManager (upval), UIBlox (upval), u5 (val)
            u23(true)

            ;((a1.onRefreshButtonClick()):andThen(function(a1) -- Line: 49; upvalues: u23 (upval)
                u23(false)
            end)):catch(function(a1)
                -- Line: 52
                -- upvalues: u23 (upval), NotificationModalsManager (upval), UIBlox (upval), u5 (upval)
                u23(false)

                NotificationModalsManager.SetUIBloxToast({
                    iconImage = UIBlox.App.ImageSet.Images["icons/status/alert"],
                    toastTitle = u5.errorRefreshingToastTitle,
                    sequenceNumber = DateTime.now().UnixTimestamp,
                })
            end)
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {position = a1.Position}
    v8[React.Change.AbsoluteSize] = a1[React.Change.AbsoluteSize]
    v8.ref = v2
    v8.tag = "size-full-0 auto-y"

    return createElement(
        View,
        v8,
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v3),
                    PaddingRight = UDim.new(0, v3),
                    PaddingTop = UDim.new(0, v1.Padding.Large),
                    PaddingBottom = UDim.new(0, if not v4 then v1.Padding.Large else 0),
                }
            ),
            BannerContent = React.createElement(
                Banner,
                {
                    icon = Enums.IconName.CircleX,
                    iconVariant = Enums.IconVariant.Filled,
                    iconStyle = v1.Color.System.Alert,
                    title = u5.errorTitle,
                    body = u5.errorMessage,
                    buttons = {{text = u5.refreshButton, isLoading = v5, onActivated = v7}},
                }
            ),
        }
    )
end