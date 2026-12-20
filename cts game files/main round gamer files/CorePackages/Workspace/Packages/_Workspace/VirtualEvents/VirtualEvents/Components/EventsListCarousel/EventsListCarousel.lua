-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventsListCarousel.EventsListCarousel
-- Decompile time: 22.82 ms

local HttpService = game:GetService("HttpService")
local VirtualEvents = script:FindFirstAncestor("VirtualEvents")

require(VirtualEvents.Parent.GraphQLServer)

local React = require(VirtualEvents.Parent.React)
local Responsive = require(VirtualEvents.Parent.Responsive)
local CollectionViews = require(VirtualEvents.Parent.CollectionViews)
local sortEventsByStartDate = require(VirtualEvents.Common.sortEventsByStartDate)
local useGetGameTileHeight = require(VirtualEvents.Parent.GameCollections).useGetGameTileHeight
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local Style = require(VirtualEvents.Parent.Style)
local useTextSizeOffset = require(VirtualEvents.Parent.UIBlox).Core.Style.useTextSizeOffset
local useDesignTokens = Style.useDesignTokens
local FrameBoundsImpressionsTracker = (require(VirtualEvents.Parent.Impressions)).FrameBoundsImpressionsTracker
local CollectionCarousel = CollectionViews.CollectionCarousel
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local DiscoveryEventErrorLogger = require(VirtualEvents.Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local EventTile = require(script.Parent.EventTile)
local useCallback = React.useCallback
local useEffect = React.useEffect
local FFlagLuaAppSduiEventDetailsEnabled = (require(VirtualEvents.Parent.SharedFlags)).FFlagLuaAppSduiEventDetailsEnabled

return function(a1)
    -- Line: 49
    -- upvalues: useTextSizeOffset (val), useDesignTokens (val), Responsive (val), React (val), HttpService (val)
    -- upvalues: useCallback (val), EventTile (val), FFlagLuaAppSduiEventDetailsEnabled (val)
    -- upvalues: useGetGameTileHeight (val), useLocalization (val), sortEventsByStartDate (val)
    -- upvalues: DiscoveryEventErrorLogger (val), useCollectionImpressionsSignal (val), useEffect (val)
    -- upvalues: CollectionCarousel (val), FrameBoundsImpressionsTracker (val)
    -- types: a1: table
    local v1
    local v2 = useTextSizeOffset()
    local v3 = useDesignTokens()
    local u12 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local useMemo = React.useMemo
    local v4 = {a1.universeId}
    local u19 = useMemo(
        function() -- Line: 54; upvalues: a1 (val), HttpService (upval)
            return (("EventsListCarousel_%*%*"):format(a1.universeId, (HttpService:GenerateGUID())))
        end,
        v4
    )
    local Surface_200 = if not a1.peekViewFormat then nil else v3.Color.Surface.Surface_200
    local v5 = {
        a1.defaultThumbnail,
        a1.onJoinEvent,
        a1.onRsvpChanged,
        a1.onTileActivated,
        if not FFlagLuaAppSduiEventDetailsEnabled then
            nil
        else
            a1.suppressRsvpReminderToastBecauseEventDetailsFocused,
        u19,
        u12,
        Surface_200,
    }
    v4 = useCallback(
        function(a1_2, a2, a3, a4)
            -- Line: 64
            -- upvalues: React (upval), EventTile (upval), a1 (val), Surface_200 (val), u19 (val), u12 (val)
            -- upvalues: FFlagLuaAppSduiEventDetailsEnabled (upval)
            -- types: a2: number, a3: userdata, a4: number?
            local createElement = React.createElement
            local v1 = {
                Event = a1_2,
                DefaultThumbnail = a1.defaultThumbnail,
                backgroundStyle = Surface_200,
                onJoinEvent = a1.onJoinEvent,
                onRsvpChanged = a1.onRsvpChanged,
                onTileActivated = a1.onTileActivated,
                impressionsTag = u19,
                layoutOrder = a2,
                size = a3,
                disableButtons = u12,
                suppressRsvpReminderToastBecauseEventDetailsFocused = if not FFlagLuaAppSduiEventDetailsEnabled then
                    nil
                else
                    a1.suppressRsvpReminderToastBecauseEventDetailsFocused,
            }

            return (createElement(EventTile, v1)), a1_2.id
        end,
        v5
    )
    local v6 = useGetGameTileHeight(false, "Event", true, false, false, v2, if u12 then 0 else v3.Size.Size_700 + v3.Size.Size_200)
    v5 = useLocalization({title = "Feature.VirtualEvents.EventsListTitle"})
    local u90 = sortEventsByStartDate(a1.virtualEvents)
    local u94 = React.useRef({})
    local v7 = {a1.onEventImpression, u90, a1.referralSource}
    local v8 = useCallback(
        function(a1_2) -- Line: 113; upvalues: u90 (val), u94 (val), a1 (val), DiscoveryEventErrorLogger (upval)
            local referralSource, reportError, v1

            for i, j in a1_2 do
                v1 = u90[j]

                if v1 == nil then
                    reportError = DiscoveryEventErrorLogger.reportError
                    referralSource = a1.referralSource

                    reportError(
                        "EventsListCarouselNilViewedEvent",
                        ("Viewed event at index %* was nil when sending Event Tile impressions with referral source %*"):format(j, referralSource),
                        {index = j, referralSource = a1.referralSource}
                    )
                elseif not u94.current[v1.id] then
                    u94.current[v1.id] = true
                    a1.onEventImpression(v1)
                end
            end
        end,
        v7
    )
    local v9 = React.useRef(nil)
    v7, v1 = useCollectionImpressionsSignal()
    local v10, u114 = React.useState(os.clock())
    local v11 = {a1.virtualEvents}

    useEffect(
        function() -- Line: 144; upvalues: u114 (val)
            u114(os.clock())
        end,
        v11
    )

    if #a1.virtualEvents == 0 then
        return nil
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ClipsDescendants = not a1.peekViewFormat,
            LayoutOrder = a1.layoutOrder,
        },
        {
            EventsCarousel = React.createElement(
                CollectionCarousel,
                {
                    hideHeaderButton = true,
                    fractionalItemAmount = 0.33,
                    sideMargin = 0,
                    scrollingFrameRef = v9,
                    title = v5.title,
                    items = u90,
                    renderItem = v4,
                    getItemHeight = v6,
                    onViewableItemsChanged = v1,
                    onChangeCanvasPosition = v1,
                    numColumns = if not a1.peekViewFormat then 2 else 1,
                    columnGap = v3.Size.Size_300,
                }
            ),
            FrameBoundsImpressionsTracker = React.createElement(
                FrameBoundsImpressionsTracker,
                {
                    pageContext = a1.referralSource,
                    parentRef = v9,
                    impressionsTag = u19,
                    scrollViewPositionChangedSignal = v7,
                    sendImpressions = v8,
                    dataUpdatedTimestamp = v10,
                }
            ),
        }
    )
end