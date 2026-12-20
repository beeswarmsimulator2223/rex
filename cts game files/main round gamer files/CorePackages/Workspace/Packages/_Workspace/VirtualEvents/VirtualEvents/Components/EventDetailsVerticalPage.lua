-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDetailsVerticalPage
-- Decompile time: 16.84 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local ApolloClient = require(VirtualEvents.Parent.ApolloClient)

require(VirtualEvents.Parent.GraphQLServer)

local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local FocusNavigationUtils = require(VirtualEvents.Parent.FocusNavigationUtils)
local useRoactService = require(VirtualEvents.Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(VirtualEvents.Parent.RoactServiceTags).RoactNetworking
local FormFactor = require(VirtualEvents.Parent.FormFactor).Enums.FormFactor
local useSelector = require(VirtualEvents.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getEventTimerStatus = require(VirtualEvents.Common.getEventTimerStatus)
local findFirstImageInMedia = require(VirtualEvents.Common.findFirstImageInMedia)
local fetchEventThumbnail = require(VirtualEvents.Common.fetchEventThumbnail)
local EventDetailsContainer = require(VirtualEvents.Components.EventDetailsContainer)
local useCTAProps = require(VirtualEvents.Hooks.useCTAProps)
local useAnimation = require(VirtualEvents.Hooks.useAnimation)
local requests = require(VirtualEvents.requests)

require(VirtualEvents.Parent.VirtualEventsState)

local constants = require(VirtualEvents.constants)
local useMutation = ApolloClient.useMutation
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local UtilityActionIcon = UIBlox.App.Button.UtilityActionIcon
local LoadableImage = UIBlox.App.Loading.LoadableImage
local withStyle = UIBlox.Core.Style.withStyle
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u104 = Images["icons/navigation/close_small"]

local function v1() -- Line: 45
end

local u106 = {onClose = v1, onJoinEvent = v1, onShare = v1}

return function(a1)
    -- Line: 71
    -- upvalues: Cryo (val), u106 (val), useRoactService (val), RoactNetworking (val), useSelector (val)
    -- upvalues: FormFactor (val), React (val), findFirstImageInMedia (val), fetchEventThumbnail (val), constants (val)
    -- upvalues: useMutation (val), requests (val), getEventTimerStatus (val), useCTAProps (val), useAnimation (val)
    -- upvalues: withStyle (val), UtilityActionIcon (val), ImageSetLabel (val), u104 (val), LoadableImage (val)
    -- upvalues: EventDetailsContainer (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    local u6 = Cryo.Dictionary.join(u106, a1)
    local u9 = useRoactService(RoactNetworking)
    local u16 = useSelector(function(a1) -- Line: 76
        return a1.FormFactor
    end)
        == FormFactor.WIDE
    local media = a1.virtualEvent.media
    local u23, u24 = React.useState(0)
    local u28, u29 = React.useState(0)
    local u33, u34 = React.useState(nil)
    local u38 = if not media then nil else findFirstImageInMedia(media)
    local useEffect = React.useEffect
    local v1 = {a1.virtualEvent.id, u38}

    useEffect(
        function() -- Line: 88; upvalues: fetchEventThumbnail (upval), u9 (val), a1 (val), u38 (val), u34 (val)
            local u0 = true
            ;(fetchEventThumbnail(u9, a1.virtualEvent.id, u38)):andThen(function(a1)
                -- Line: 90
                -- upvalues: u0 (ref), u34 (upval)
                if u0 then
                    u34(a1)
                end
            end)

            return function() -- Line: 95; upvalues: u0 (ref)
                u0 = false
            end
        end,
        v1
    )

    v1 = {u23, u28}
    local u62 = React.useCallback(
        function(a1)
            -- Line: 100
            -- upvalues: constants (upval), u23 (val), u24 (val), u28 (val), u29 (val)
            -- types: a1: userdata
            local v1 = math.min(constants.HORIZONTAL_ASPECT_RATIO * a1.AbsoluteSize.X, a1.AbsoluteSize.Y)

            if v1 ~= u23 then
                u24(v1)
            end

            local v2 = a1.AbsoluteSize.Y - v1 + 40

            if v2 ~= u28 then
                u29(v2)
            end
        end,
        v1
    )
    local u71 = useMutation(
        requests.UPDATE_RSVP_STATUS,
        {
            variables = {virtualEventId = a1.virtualEvent.id},
            update = function(a1, a2, a3) -- Line: 116; upvalues: Cryo (upval)
                local virtualEvent = a3.data.virtualEventRsvp.virtualEvent
                a2:modify({
                    id = a2:identify(virtualEvent),
                    fields = {
                        rsvpCounters = function(a1, a2) -- Line: 122; upvalues: virtualEvent (val), Cryo (upval); types: a2: table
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
    local v2 = {u6.virtualEvent, u6.currentTime}
    local u80 = useMemo(
        function() -- Line: 133; upvalues: getEventTimerStatus (upval), u6 (val)
            return getEventTimerStatus(u6.virtualEvent, u6.currentTime)
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {u6.virtualEvent}
    local u95 = useCTAProps(
        u6.virtualEvent,
        u80,
        a1.notifyMeUseEmphasisVariant,
        {
            onClose = u6.onClose,
            onJoinEvent = u6.onJoinEvent,
            onRsvpChanged = useCallback_2(
                function() -- Line: 137; upvalues: u6 (val), u71 (val)
                    local v1 = if u6.virtualEvent.userRsvpStatus == "going" then "notGoing" else "going"
                    ;(u71[1]({variables = {rsvpStatus = v1}})):andThen(function(a1) -- Line: 151; upvalues: u6 (upval)
                        if u6.onRsvpChanged then
                            u6.onRsvpChanged(a1.data.virtualEventRsvp.virtualEvent.userRsvpStatus, a1.data.virtualEventRsvp.shouldSeeNotificationsUpsellModal)
                        end
                    end)
                end,
                v3
            ),
            onShare = u6.onShare,
        }
    )
    local u100, v4 = React.useState(constants.CONTAINER_WIDTH)

    useAnimation({
        endOffset = 0,
        duration = 0.1,
        easingStyle = "linear",
        startOffset = u100,
        setAnimationOffset = v4,
    })

    return withStyle(function(a1_2)
        -- Line: 178
        -- upvalues: React (upval), u16 (val), UtilityActionIcon (upval), a1 (val), ImageSetLabel (upval), u104 (upval)
        -- upvalues: u62 (val), LoadableImage (upval), u23 (val), u33 (val), EventDetailsContainer (upval), u80 (val)
        -- upvalues: u95 (val), u28 (val), FocusNavigableSurfaceWrapper (upval)
        -- upvalues: FocusNavigableSurfaceIdentifierEnum (upval), u100 (val), constants (upval)
        local createElement = React.createElement
        local v1 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {ZIndex = 3, BackgroundTransparency = 1, Size = UDim2.fromOffset(48, 48)}
        local v4 = if not u16 then UDim2.fromOffset(16, 16) else UDim2.new(1, -64, 0, 16)
        v3.Position = v4
        v2.CloseButtonContainer = createElement_2(
            "Frame",
            v3,
            {
                CloseButton = React.createElement(
                    UtilityActionIcon,
                    {ZIndex = 1, onMedia = true, onActivated = a1.onClose}
                ),
                CloseIcon = React.createElement(
                    ImageSetLabel,
                    {
                        ZIndex = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(24, 24),
                        Image = u104,
                        ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                        Position = UDim2.fromOffset(12, 12),
                    }
                ),
            }
        )
        v2.MediaContainer = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                [React.Change.AbsoluteSize] = u62,
                ["ZIndex"] = 1,
            },
            {
                Thumbnail = React.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        useShimmerAnimationWhileLoading = true,
                        showFailedStateWhenLoadingFailed = true,
                        Position = UDim2.fromScale(0, 0),
                        Size = UDim2.new(1, 0, 0, u23),
                        ScaleType = Enum.ScaleType.Crop,
                        Image = u33,
                    }
                ),
            }
        )
        v2.EventContainer = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
            {
                EventDetailsContainer = React.createElement(
                    EventDetailsContainer,
                    {
                        virtualEvent = a1.virtualEvent,
                        eventStatus = u80,
                        isWideMode = u16,
                        ctaProps = u95,
                        bottomHeight = u28,
                        onExperienceTileActivated = a1.onExperienceTileActivated,
                    }
                ),
            }
        )
        local v5 = createElement("Frame", v1, v2)
        local createElement_9 = React.createElement
        v2 = {
            ZIndex = 4,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            Active = true,
            AutoButtonColor = false,
        }
        v2[React.Event.Activated] = a1.onClose
        local v6 = {}
        local createElement_10 = React.createElement
        v4 = {isIsolated = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
        local v7 = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, u100, 0, 0),
        }
        local v8 = if not u16 then
            UDim2.fromScale(1, 1)
        else
            UDim2.new(0, constants.CONTAINER_WIDTH, 1, 0)
        v7.Size = v8
        v7.BackgroundTransparency = a1_2.Theme.BackgroundDefault.Transparency
        v7.BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color
        v4.frameProps = v7
        v7 = {
            EventDetailsWrapper = React.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 0,
                    Selectable = false,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0, 0),
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                },
                {EventDetailsVerticalPage = v5}
            ),
        }
        v6.EventDetailsWindow = createElement_10(FocusNavigableSurfaceWrapper, v4, v7)

        return createElement_9("ImageButton", v2, v6)
    end)
end