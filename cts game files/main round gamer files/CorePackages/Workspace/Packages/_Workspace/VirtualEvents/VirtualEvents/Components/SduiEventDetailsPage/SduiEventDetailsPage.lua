-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.SduiEventDetailsPage
-- Decompile time: 34.00 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local IXPService = game:GetService("IXPService")
local fireEventDetailsPageVisit = require(VirtualEvents.Analytics.fireEventDetailsPageVisit)
local fetchEventDetailsPage = require(script.Parent.fetchEventDetailsPage)
local getEventDetailsPageKey = require(script.Parent.getEventDetailsPageKey)
local EventDetailsFeedSkeleton = require(script.Parent.EventDetailsFeedSkeleton)
local EventDetailsFullBleedSkeleton = require(script.Parent.EventDetailsFullBleedSkeleton)
local EventDetailsActionBarSkeleton = require(script.Parent.EventDetailsActionBarSkeleton)

require(Parent.Navigation)

local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useRouteName = require(Parent.Navigation).useRouteName
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DeviceType = RobloxAppEnums.DeviceType
local FFlagLuaAppSduiEventDetailsLogExposure = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsLogExposure
local FFlagLuaAppSduiEventDetailsCenterSheet = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsCenterSheet
local FFlagLuaAppSduiEventDetailsActionBarInFeed = require(Parent.SharedFlags).FFlagLuaAppSduiEventDetailsActionBarInFeed
local FStringLuaAppSduiEventDetailsIxpLayer = require(Parent.SharedFlags).FStringLuaAppSduiEventDetailsIxpLayer
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagLuaAppSduiEventDetailsSheetFocusNavigation = (require(Parent.SharedFlags)).FFlagLuaAppSduiEventDetailsSheetFocusNavigation

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 49; types: a1: table, a2: string
    local navigation = a1.navigation and a1.navigation.getParam("extraProps")
    return a1[a2] or navigation and navigation[a2]
end

local function v1(a1, a2) -- Line: 59; types: a1: string, a2: string
    return a1 .. "_" .. a2
end

return React.memo(function(a1)
    -- Line: 66
    -- upvalues: useTokens (val), getEventDetailsPageKey (val), React (val), SduiLoadTimer (val), AppPage (val)
    -- upvalues: useNavigation (val), useRouteName (val), useNavigationFocus (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsCenterSheet (val), useDeviceType (val), DeviceType (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsSheetFocusNavigation (val), Parent (val), fetchEventDetailsPage (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsLogExposure (val), IXPService (val)
    -- upvalues: FStringLuaAppSduiEventDetailsIxpLayer (val), fireEventDetailsPageVisit (val), Foundation (val)
    -- upvalues: SduiFeatureEntryPoint (val), EventDetailsFullBleedSkeleton (val), SduiPageEntryPoint (val)
    -- upvalues: FFlagSduiPageEntryUseSharedHooks (val), EventDetailsFeedSkeleton (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsActionBarInFeed (val), EventDetailsActionBarSkeleton (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local navigation = a1.navigation and a1.navigation.getParam("extraProps")
    local eventId = a1.eventId

    if not eventId then
        eventId = navigation

        if eventId then
            eventId = navigation.eventId
        end
    end

    if not eventId then
        eventId = a1.navigation

        if eventId then
            eventId = a1.navigation.getParam("detail")
        end
    end

    local navigation_2 = a1.navigation and a1.navigation.getParam("extraProps")
    local universeId = a1.universeId

    if not universeId then
        universeId = navigation_2

        if universeId then
            universeId = navigation_2.universeId
        end
    end

    local navigation_3 = a1.navigation and a1.navigation.getParam("extraProps")
    local referralSource = a1.referralSource

    if not referralSource then
        referralSource = navigation_3

        if referralSource then
            referralSource = navigation_3.referralSource
        end
    end

    local v5 = getEventDetailsPageKey(eventId)
    local u55 = React.useMemo(
        function() -- Line: 76; upvalues: a1 (val), SduiLoadTimer (upval), AppPage (upval)
            local v1 = a1
            local navigation = v1.navigation and v1.navigation.getParam("extraProps")

            return v1.pageTimer or navigation and navigation.pageTimer
                or SduiLoadTimer.createLoadTimer(AppPage.EventDetails)
        end,
        {}
    )
    local u57 = useNavigation()
    local u59 = useRouteName()
    local u61 = useNavigationFocus()
    local v6 = nil

    if FFlagLuaAppSduiEventDetailsCenterSheet then
        local v7 = useDeviceType()
        v1 = true

        if v7 ~= DeviceType.Desktop then
            v1 = v7 == DeviceType.Tablet
        end

        v6 = v1
    end

    local v8 = {u57, u59, u61}
    local u88 = React.useCallback(
        function() -- Line: 89; upvalues: u59 (val), AppPage (upval), u61 (val), u57 (val)
            if u59 == AppPage.EventDetails and u61 then
                u57.goBack()
            end
        end,
        v8
    )
    v1 = false
    v8 = u88
    local v9 = nil
    local v10 = nil

    if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
        local u98
        v2, u98 = React.useState(false)
        v1 = v2
        v3 = React.useCallback(
            function() -- Line: 104; upvalues: u98 (val)
                u98(true)
            end,
            {}
        )
        v9 = v3
        local v11 = {u61}

        React.useEffect(
            function() -- Line: 108; upvalues: u61 (val), u98 (val)
                if not u61 then
                    u98(false)
                end
            end,
            v11
        )

        v11 = {u88}
        v8 = React.useCallback(
            function() -- Line: 113; upvalues: u98 (val), u88 (val)
                u98(false)
                u88()
            end,
            v11
        )
        local v12 = require(script.Parent.useEventDetailsSheetFocusNavigation)(v3, u61)
        local u131 = React.useRef(nil)
        local v13 = React.useCallback(
            function(a1) -- Line: 120; upvalues: u131 (val), u98 (val); types: a1: userdata?
                if a1 and u131.current and a1 ~= u131.current then
                    u98(false)
                end

                if a1 then
                    u131.current = a1
                end
            end,
            {}
        )
        v10 = require(Parent.ReactUtils).useComposedRef(v12, v13)
    end

    v3 = {eventId, u55}
    React.useEffect(
        function() -- Line: 132; upvalues: eventId (val), fetchEventDetailsPage (upval), u55 (val)
            if eventId then
                fetchEventDetailsPage(eventId, u55)
            end
        end,
        v3
    )

    v3 = {eventId}
    React.useEffect(
        function()
            -- Line: 138
            -- upvalues: eventId (val), FFlagLuaAppSduiEventDetailsLogExposure (upval), IXPService (upval)
            -- upvalues: FStringLuaAppSduiEventDetailsIxpLayer (upval)
            if eventId and FFlagLuaAppSduiEventDetailsLogExposure then
                IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppSduiEventDetailsIxpLayer)
            end
        end,
        v3
    )

    v3 = {eventId}
    React.useEffect(
        function()
            -- Line: 144
            -- upvalues: eventId (val), fireEventDetailsPageVisit (upval), universeId (val), referralSource (val)
            if eventId then
                fireEventDetailsPageVisit({
                    virtualEventId = eventId,
                    universeId = tostring(universeId or ""),
                    channel = referralSource or "link",
                })
            end
        end,
        v3
    )

    v2 = React.useRef(nil)

    if eventId == nil then
        return nil
    end

    return React.createElement(
        Foundation.Sheet.Root,
        {
            isOpen = if not FFlagLuaAppSduiEventDetailsSheetFocusNavigation then u61 else u61 and not v1,
            snapPoints = {1},
            displaySize = Foundation.Enums.DialogSize.Large,
            preferCenterSheet = v6,
            centerSheetHeight = if not FFlagLuaAppSduiEventDetailsCenterSheet then nil else 1,
            onClose = v8,
            ref = v10,
        },
        {
            FullBleed = React.createElement(
                Foundation.Sheet.FullBleed,
                {aspectRatio = 1.7777777777777777},
                {
                    FullBleedContent = React.createElement(
                        SduiFeatureEntryPoint,
                        {
                            identifier = "event_details_sheet_full_bleed",
                            shouldDisplayError = false,
                            appPage = AppPage.EventDetails,
                            configKey = v5,
                            loadingSlot = React.createElement(EventDetailsFullBleedSkeleton),
                            Size = UDim2.fromScale(1, 1),
                            AutomaticSize = Enum.AutomaticSize.None,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Foundation.Sheet.Content,
                {scrollingFrameRef = v2},
                React.createElement(
                    SduiPageEntryPoint,
                    {
                        includeNavigationHeaderBar = false,
                        disableRootPadding = true,
                        snackbarPortalLayoutOrder = 2147483647,
                        appPage = AppPage.EventDetails,
                        configKey = v5,
                        identifier = if not FFlagSduiPageEntryUseSharedHooks then
                            v5 .. "_event_details_feed"
                        else
                            "event_details_feed",
                        onCloseActivated = if not FFlagLuaAppSduiEventDetailsSheetFocusNavigation then nil else v9,
                        pageTimer = u55,
                        backgroundStyle = v4.Color.None,
                        scrollingFrameRef = v2,
                        loadingSlot = React.createElement(EventDetailsFeedSkeleton),
                    }
                )
            ),
            Actions = if not FFlagLuaAppSduiEventDetailsActionBarInFeed then
                React.createElement(
                    Foundation.Sheet.Actions,
                    nil,
                    React.createElement(
                        SduiFeatureEntryPoint,
                        {
                            identifier = "event_details_action_bar",
                            shouldDisplayError = false,
                            appPage = AppPage.EventDetails,
                            configKey = v5,
                            loadingSlot = React.createElement(EventDetailsActionBarSkeleton),
                        }
                    )
                )
            else
                nil,
        }
    )
end)