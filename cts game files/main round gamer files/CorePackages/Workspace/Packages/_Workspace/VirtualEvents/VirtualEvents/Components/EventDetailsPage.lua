-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDetailsPage
-- Decompile time: 30.80 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local ApolloClient = require(VirtualEvents.Parent.ApolloClient)

require(VirtualEvents.Parent.GraphQLServer)

local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useDeviceType = require(VirtualEvents.Parent.RobloxAppHooks).useDeviceType

require(VirtualEvents.Parent.RobloxAppEnums)

local useRoactService = require(VirtualEvents.Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(VirtualEvents.Parent.RoactServiceTags).RoactNetworking
local Responsive = require(VirtualEvents.Parent.Responsive)
local ReactFocusNavigation = require(VirtualEvents.Parent.ReactFocusNavigation)
local useCloseWithBackButton = require(VirtualEvents.Parent.AppBlox).useCloseWithBackButton
local getEventTimerStatus = require(VirtualEvents.Common.getEventTimerStatus)
local getGalleryItems = require(VirtualEvents.Common.getGalleryItems)
local fetchEventThumbnailList = require(VirtualEvents.Common.fetchEventThumbnailList)
local fetchEventThumbnail = require(VirtualEvents.Common.fetchEventThumbnail)
local useActionBarProps = require(VirtualEvents.Hooks.useActionBarProps)
local EventTimer = require(VirtualEvents.Components.EventTimer)
local EventDescription = require(VirtualEvents.Components.EventDescription)
local EventHostedBy = require(VirtualEvents.Components.EventHostedBy)
local Attendance = require(VirtualEvents.Components.Attendance)
local requests = require(VirtualEvents.requests)

require(VirtualEvents.Parent.VirtualEventsState)

local FFlagLuaAppLimitEventThumbnailToOne = require(VirtualEvents.Flags.FFlagLuaAppLimitEventThumbnailToOne)
local useMutation = ApolloClient.useMutation
local AppBlox = require(VirtualEvents.Parent.AppBlox)
local DetailsPageTemplate = AppBlox.DetailsPageTemplate
local ContentPosition = AppBlox.ContentPosition
local MediaGalleryPreview = AppBlox.MediaGalleryPreview
local calcMediaGallerySizesFromWidth = AppBlox.calcMediaGallerySizesFromWidth
local ListTable = UIBlox.App.Table.ListTable

local function v1() -- Line: 40
end

local u117 = {onClose = v1, onJoinEvent = v1, onShare = v1}

return function(a1)
    -- Line: 71
    -- upvalues: Cryo (val), u117 (val), React (val), useDeviceType (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: FFlagLuaAppLimitEventThumbnailToOne (val), fetchEventThumbnail (val), getGalleryItems (val)
    -- upvalues: fetchEventThumbnailList (val), useMutation (val), requests (val), getEventTimerStatus (val)
    -- upvalues: calcMediaGallerySizesFromWidth (val), Responsive (val), ReactFocusNavigation (val)
    -- upvalues: useCloseWithBackButton (val), useActionBarProps (val), ContentPosition (val), Attendance (val)
    -- upvalues: MediaGalleryPreview (val), EventDescription (val), ListTable (val), EventHostedBy (val)
    -- upvalues: DetailsPageTemplate (val), EventTimer (val)
    local u6 = Cryo.Dictionary.join(u117, a1)
    local media = a1.virtualEvent.media
    local experienceDetails = a1.virtualEvent.experienceDetails
    local u14, u15 = React.useState(0)
    local v1 = useDeviceType()
    local u21, u22 = React.useState({})
    local imageId = if not u21[1] then nil else u21[1].imageId
    local u29 = useRoactService(RoactNetworking)
    local useEffect = React.useEffect
    local v2 = {a1.virtualEvent.id, media}

    useEffect(
        function()
            -- Line: 86
            -- upvalues: FFlagLuaAppLimitEventThumbnailToOne (upval), fetchEventThumbnail (upval), u29 (val), a1 (val)
            -- upvalues: u22 (val), getGalleryItems (upval), media (val), fetchEventThumbnailList (upval)
            if FFlagLuaAppLimitEventThumbnailToOne then
                (fetchEventThumbnail(u29, a1.virtualEvent.id)):andThen(
                    function(a1) -- Line: 88; upvalues: u22 (upval), getGalleryItems (upval), media (upval)
                        local v1 = {}

                        if a1 then
                            table.insert(
                                v1,
                                {isYouTubeVideo = false, imageId = a1}
                            )
                        end

                        if #v1 > 0 then
                            u22(v1)
                            return
                        end

                        u22(getGalleryItems(media))
                    end,
                    function() -- Line: 105; upvalues: u22 (upval), getGalleryItems (upval), media (upval)
                        u22(getGalleryItems(media))
                    end
                )
                return
            end

            ;(fetchEventThumbnailList(u29, a1.virtualEvent.id)):andThen(
                function(a1) -- Line: 109; upvalues: u22 (upval), getGalleryItems (upval), media (upval)
                    local v1 = {}

                    if a1 then
                        for i, j in a1 do
                            if j.mediaId then
                                table.insert(
                                    v1,
                                    {
                                        isYouTubeVideo = false,
                                        imageId = "rbxassetid://" .. j.mediaId,
                                    }
                                )
                            end
                        end
                    end

                    if #v1 > 0 then
                        u22(v1)
                        return
                    end

                    u22(getGalleryItems(media))
                end,
                function() -- Line: 130; upvalues: u22 (upval), getGalleryItems (upval), media (upval)
                    u22(getGalleryItems(media))
                end
            )
        end,
        v2
    )

    local u49 = useMutation(
        requests.UPDATE_RSVP_STATUS,
        {
            variables = {virtualEventId = a1.virtualEvent.id},
            update = function(a1, a2, a3) -- Line: 140; upvalues: Cryo (upval)
                local virtualEvent = a3.data.virtualEventRsvp.virtualEvent
                a2:modify({
                    id = a2:identify(virtualEvent),
                    fields = {
                        rsvpCounters = function(a1, a2) -- Line: 146; upvalues: virtualEvent (val), Cryo (upval); types: a2: table
                            return Cryo.Dictionary.join(
                                a2,
                                {
                                    going = a2.going
                                        + (if virtualEvent.userRsvpStatus ~= "going" then -1 else 1),
                                }
                            )
                        end,
                    },
                })
            end,
        }
    )
    local useMemo = React.useMemo
    local v3 = {u6.virtualEvent, u6.currentTime}
    local u57 = useMemo(
        function() -- Line: 157; upvalues: getEventTimerStatus (upval), u6 (val)
            return getEventTimerStatus(u6.virtualEvent, u6.currentTime)
        end,
        v3
    )
    local v4 = {u14}
    local u65 = React.useCallback(
        function(a1)
            -- Line: 161
            -- upvalues: calcMediaGallerySizesFromWidth (upval), u14 (val), u15 (val)
            -- types: a1: userdata
            local X = a1.AbsoluteSize.X
            local Offset = calcMediaGallerySizesFromWidth(X, 5).contentSize.Y.Offset

            if Offset ~= u14 then
                u15(Offset)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {u6.virtualEvent}
    v3 = useCallback_2(
        function() -- Line: 170; upvalues: u6 (val), u49 (val)
            local v1 = if u6.virtualEvent.userRsvpStatus == "going" then "notGoing" else "going"
            ;(u49[1]({variables = {rsvpStatus = v1}})):andThen(function(a1) -- Line: 184; upvalues: u6 (upval)
                if u6.onRsvpChanged then
                    u6.onRsvpChanged(a1.data.virtualEventRsvp.virtualEvent.userRsvpStatus, a1.data.virtualEventRsvp.shouldSeeNotificationsUpsellModal)
                end
            end)
        end,
        v5
    )
    local u75 = React.useRef(nil)
    u75.current = Responsive.usePreferredInput()
    v5 = u75.current == Responsive.Input.Directional
    local u87, v6 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
    local v7 = useCloseWithBackButton(v6, a1.onClose)
    local u96 = ReactFocusNavigation.useFocusGuiObject()
    local u100, u101 = React.useState(nil)
    local v8 = {u87}
    local v9 = React.useCallback(
        function(a1) -- Line: 210; upvalues: u101 (val), u87 (val); types: a1: userdata?
            u101(a1)

            if typeof(u87) == "function" then
                u87(a1)
            end
        end,
        v8
    )
    local v10 = {u100, u96}

    React.useEffect(
        function() -- Line: 219; upvalues: u100 (val), u75 (val), Responsive (upval), u96 (val)
            if u100 and u75.current == Responsive.Input.Directional then
                u96(u100)
            end
        end,
        v10
    )

    local u127 = useActionBarProps(
        u6.virtualEvent,
        u57,
        {
            onClose = u6.onClose,
            onJoinEvent = u6.onJoinEvent,
            onShare = u6.onShare,
            onRsvpChanged = v3,
        },
        v9
    )
    local v11 = {u127}
    v8 = React.useMemo(
        function() -- Line: 232; upvalues: u127 (val)
            return u127.button or #u127.icons > 0
        end,
        v11
    )
    v10 = {
        Attendance = if u57 == "Elapsed" then
            nil
        else
            {
                portraitLayoutOrder = 1,
                landscapeLayoutOrder = 1,
                landscapePosition = ContentPosition.Left,
                renderComponent = function() -- Line: 242; upvalues: React (upval), Attendance (upval), u6 (val), u57 (val)
                    return React.createElement(
                        Attendance,
                        {virtualEvent = u6.virtualEvent, eventStatus = u57}
                    )
                end,
            },
        MediaGallery = {
            portraitLayoutOrder = 2,
            landscapeLayoutOrder = 1,
            landscapePosition = ContentPosition.Right,
            renderComponent = function()
                -- Line: 254
                -- upvalues: React (upval), u14 (val), u65 (val), MediaGalleryPreview (upval), u21 (val)
                return React.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(1, 0, 0, u14),
                        BackgroundTransparency = 1,
                        [React.Change.AbsoluteSize] = u65,
                    },
                    {
                        Gallery = React.createElement(
                            MediaGalleryPreview,
                            {numberOfThumbnails = 5, items = u21}
                        ),
                    }
                )
            end,
        },
        Description = {
            portraitLayoutOrder = 3,
            landscapeLayoutOrder = 2,
            landscapePosition = ContentPosition.Left,
            renderComponent = function()
                -- Line: 271
                -- upvalues: React (upval), EventDescription (upval), u6 (val), experienceDetails (val)
                return React.createElement(
                    EventDescription,
                    {
                        description = u6.virtualEvent.description,
                        experienceName = if not experienceDetails then nil else experienceDetails.name,
                        experienceThumbnail = ("rbxthumb://type=GameIcon&id=%s&w=150&h=150"):format(u6.virtualEvent.universeId),
                        onExperienceTileActivated = u6.onExperienceTileActivated,
                    }
                )
            end,
        },
        EventInfo = if not u6.virtualEvent.host then
            nil
        else
            {
                portraitLayoutOrder = 4,
                landscapeLayoutOrder = 2,
                landscapePosition = ContentPosition.Right,
                renderComponent = function() -- Line: 285; upvalues: React (upval), ListTable (upval), EventHostedBy (upval), u6 (val)
                    return React.createElement(
                        ListTable,
                        {
                            cells = {
                                React.createElement(
                                    EventHostedBy,
                                    {
                                        host = u6.virtualEvent.host,
                                        onActivated = u6.onHostActivated,
                                    }
                                ),
                            },
                        }
                    )
                end,
            },
    }
    local createElement = React.createElement
    local v12 = {deviceType = v1}
    v12.titleText = if a1.virtualEvent.eventStatus ~= "moderated" then
        u6.virtualEvent.title
    else
        "[CONTENT MODERATED]"
    v12.thumbnailImageUrl = imageId
    v12.thumbnailAspectRatio = Vector2.new(16, 9)

    function v12.renderInfoContent() -- Line: 306; upvalues: React (upval), EventTimer (upval), u6 (val), u57 (val)
        return React.createElement(
            EventTimer,
            {virtualEvent = u6.virtualEvent, status = u57, currentTime = u6.currentTime}
        )
    end

    v12.actionBarProps = if not v8 then nil else u127
    v12.componentList = if a1.virtualEvent.eventStatus == "cancelled" then
        {}
    else
        if a1.virtualEvent.eventStatus == "moderated" then {} else v10
    v12.onClose = u6.onClose
    v12.disableStickyActionBar = v5
    v12.containerRef = v7

    return createElement(DetailsPageTemplate, v12)
end