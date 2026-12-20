-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgeDetailsPage.BadgeDetailsPage
-- Decompile time: 6.12 ms

local Parent = script:FindFirstAncestor("Badges").Parent
local fetchBadgeDetailsPage = require(script.Parent.fetchBadgeDetailsPage)
local getBadgeDetailsPageKey = require(script.Parent.getBadgeDetailsPageKey)
local BadgeDetailsSheetState = require(script.Parent.BadgeDetailsSheetState)

require(Parent.Navigation)

local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useRouteName = require(Parent.Navigation).useRouteName
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local CompositionTags = require(Parent.AppComposition).CompositionTags
local setIsBadgeDetailsSheetOpen = BadgeDetailsSheetState.setIsBadgeDetailsSheetOpen
local FFlagSduiPageEntryUseSharedHooks = (require(Parent.SharedFlags)).FFlagSduiPageEntryUseSharedHooks

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 40; types: a1: table, a2: string
    local navigation = a1.navigation and a1.navigation.getParam("extraProps")
    return a1[a2] or navigation and navigation[a2]
end

local function v1(a1, a2) -- Line: 52; types: a1: string, a2: string
    return a1 .. "_" .. a2
end

return React.memo(function(a1)
    -- Line: 56
    -- upvalues: useTokens (val), getBadgeDetailsPageKey (val), React (val), SduiLoadTimer (val), useNavigation (val)
    -- upvalues: useRouteName (val), useNavigationFocus (val), useBreakpointXOrSmaller (val), Responsive (val)
    -- upvalues: fetchBadgeDetailsPage (val), setIsBadgeDetailsSheetOpen (val), SduiFeatureEntryPoint (val)
    -- upvalues: SduiPageEntryPoint (val), FFlagSduiPageEntryUseSharedHooks (val), CompositionTags (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local navigation = a1.navigation and a1.navigation.getParam("extraProps")
    local badgeId = a1.badgeId

    if not badgeId then
        badgeId = navigation

        if badgeId then
            badgeId = navigation.badgeId
        end
    end

    local u16 = getBadgeDetailsPageKey(badgeId)
    local u22 = React.useMemo(
        function() -- Line: 62; upvalues: a1 (val), SduiLoadTimer (upval)
            local v1 = a1
            local navigation = v1.navigation and v1.navigation.getParam("extraProps")

            return v1.pageTimer or navigation and navigation.pageTimer
                or SduiLoadTimer.createLoadTimer("BadgeDetails")
        end,
        {}
    )
    local u24 = useNavigation()
    local u26 = useRouteName()
    local u28 = useNavigationFocus()
    local u33 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v2 = {u24, u26, u28}
    local v3 = React.useCallback(
        function() -- Line: 71; upvalues: u26 (val), u28 (val), u24 (val)
            if u26 == "BadgeDetails" and u28 then
                u24.goBack()
            end
        end,
        v2
    )
    local v4 = {badgeId, u22}

    React.useEffect(
        function() -- Line: 77; upvalues: badgeId (val), fetchBadgeDetailsPage (upval), u22 (val)
            if badgeId then
                fetchBadgeDetailsPage(badgeId, u22)
            end
        end,
        v4
    )

    v4 = {u33, u28}
    React.useEffect(
        function() -- Line: 83; upvalues: u33 (val), u28 (val), setIsBadgeDetailsSheetOpen (upval)
            setIsBadgeDetailsSheetOpen(not u33 and u28)
            return function() -- Line: 87; upvalues: setIsBadgeDetailsSheetOpen (upval)
                setIsBadgeDetailsSheetOpen(false)
            end
        end,
        v4
    )

    local v5 = React.useRef(nil)
    local v6 = {u16, u22}
    v2 = React.useCallback(
        function() -- Line: 96; upvalues: React (upval), SduiFeatureEntryPoint (upval), u16 (val), u22 (val)
            return React.createElement(
                SduiFeatureEntryPoint,
                {
                    appPage = "BadgeDetails",
                    identifier = "badge_details_context_menu",
                    shouldDisplayError = false,
                    shouldDisplayLoading = false,
                    configKey = u16,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    pageTimer = u22,
                }
            )
        end,
        v6
    )

    if badgeId == nil then
        return nil
    end

    if u33 then
        return React.createElement(
            SduiPageEntryPoint,
            {
                appPage = "BadgeDetails",
                includeNavigationHeaderBar = true,
                configKey = u16,
                identifier = if not FFlagSduiPageEntryUseSharedHooks then
                    u16 .. "_badge_details_feed"
                else
                    "badge_details_feed",
                pageTimer = u22,
                renderUtilities = v2,
                contentTag = CompositionTags.ContentRegion.Body,
            }
        )
    end

    return React.createElement(
        Foundation.Sheet.Root,
        {
            snapPoints = {1},
            isOpen = u28,
            displaySize = Foundation.Enums.DialogSize.Large,
            onClose = v3,
        },
        {
            Header = React.createElement(
                Foundation.Sheet.Header,
                {hasCloseAffordance = true},
                {
                    ContextMenu = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, 0),
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            ),
                            ContextMenuEntryPoint = React.createElement(
                                "Frame",
                                {
                                    LayoutOrder = 1,
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                },
                                {EntryPoint = v2()}
                            ),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Foundation.Sheet.Content,
                {scrollingFrameRef = v5},
                React.createElement(
                    SduiPageEntryPoint,
                    {
                        appPage = "BadgeDetails",
                        includeNavigationHeaderBar = false,
                        disableRootPadding = true,
                        snackbarPortalLayoutOrder = 2147483647,
                        configKey = u16,
                        identifier = if not FFlagSduiPageEntryUseSharedHooks then
                            u16 .. "_badge_details_feed"
                        else
                            "badge_details_feed",
                        pageTimer = u22,
                        backgroundStyle = v1.Color.None,
                        scrollingFrameRef = v5,
                    }
                )
            ),
        }
    )
end)