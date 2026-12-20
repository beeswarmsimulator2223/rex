-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.RsvpPrompt
-- Decompile time: 45.93 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useScreenSize = require(Parent.CoreScriptsRoactCommon).useScreenSize
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local GameTile = require(Parent.GameTile)
local MouseIconOverrideService = require(Parent.CoreScriptsCommon).MouseIconOverrideService
local useDesignTokens = require(Parent.Style).useDesignTokens
local constants = require(Parent_2.constants)
local logger = require(Parent_2.logger)
local postRsvpStatus = require(Parent_2.Common.postRsvpStatus)
local formatDateLocalized = require(Parent_2.Common.formatDateLocalized)
local ServiceOverrideContext = require(Parent_2.Components.CoreUI.ServiceOverrideContext)
local useContext = React.useContext
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local LoadableImage = UIBlox.App.Loading.LoadableImage
local useLocalization = Localization.Hooks.useLocalization
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local getTextBoundsAsync = Foundation.Utility.getTextBoundsAsync
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local u93 = game:DefineFastFlag("LuaAppFixRsvpPromptDescriptionScrolling", false)
local FFlagInGameRsvpPushUpsellEnabled = (require(Parent.SharedFlags)).FFlagInGameRsvpPushUpsellEnabled

return function(a1)
    -- Line: 77
    -- upvalues: useScreenSize (val), useLocalization (val), React (val), MouseIconOverrideService (val)
    -- upvalues: constants (val), useRoactService (val), RoactNetworking (val), formatDateLocalized (val)
    -- upvalues: useContext (val), ServiceOverrideContext (val), postRsvpStatus (val), NotificationModalsManager (val)
    -- upvalues: FFlagInGameRsvpPushUpsellEnabled (val), logger (val), ButtonType (val), useDesignTokens (val)
    -- upvalues: useTokens (val), u93 (val), getTextBoundsAsync (val), LoadableImage (val)
    -- upvalues: GameTileThumbnailBadges (val), normalizeFontFace (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: Text (val), View (val), InteractiveAlert (val)
    -- types: a1: table
    local u2 = useScreenSize()
    local enableInputDelayed = if a1.enableInputDelayed == nil then true else a1.enableInputDelayed
    local u8 = useLocalization({
        joinEvent = "Feature.VirtualEvents.JoinEvent",
        notifyMe = "Feature.VirtualEvents.NotifyMe",
        unfollowEvent = "Feature.VirtualEvents.UnfollowEvent",
        notNowButton = "Feature.VirtualEvents.NotNowButton",
        dateAtTime = "Feature.VirtualEvents.Label.DateAtTime",
        toastText = "Feature.VirtualEvents.Label.ReminderSetForEventTime",
    })

    React.useEffect(
        function() -- Line: 91; upvalues: MouseIconOverrideService (upval)
            MouseIconOverrideService.push("RSVPPromptOverride", Enum.OverrideMouseIconBehavior.ForceShow)
            return function() -- Line: 94; upvalues: MouseIconOverrideService (upval)
                MouseIconOverrideService.pop("RSVPPromptOverride")
            end
        end,
        {}
    )

    local eventDetails = a1.promptData.eventDetails
    local displayTitle = eventDetails.displayTitle
    local displayDescription = eventDetails.displayDescription
    local thumbnails = eventDetails.thumbnails
    local DEFAULT_EVENT_MEDIA_ID = constants.DEFAULT_EVENT_MEDIA_ID

    if thumbnails and thumbnails[1] and thumbnails[1].mediaId then
        DEFAULT_EVENT_MEDIA_ID = thumbnails[1].mediaId
    end

    local u29 = useRoactService(RoactNetworking)
    local u33 = eventDetails.userRsvpStatus == "going"
    local None = Enum.RsvpStatus.None

    if eventDetails.userRsvpStatus == "going" then
        None = Enum.RsvpStatus.Going
    elseif eventDetails.userRsvpStatus == "notGoing" then
        None = Enum.RsvpStatus.NotGoing
    end

    local notifyMe = u8.notifyMe

    if u33 then
        notifyMe = u8.unfollowEvent
    end

    local u58 = nil
    local u64 = nil

    if eventDetails.eventTime and eventDetails.eventTime.startUtc then
        u58 = DateTime.fromIsoDate(eventDetails.eventTime.startUtc)

        if u58 then
            u64 = formatDateLocalized(u8.dateAtTime, u58)
        end
    end

    local joinEvent = u8.joinEvent

    if u33 then
        joinEvent = u8.unfollowEvent
    end

    local socialService = useContext(ServiceOverrideContext).socialService
    local useCallback = React.useCallback
    local v1 = {socialService, a1.closePrompt, u33, a1.onRsvpGoingSucceeded}
    local u107 = useCallback(
        function()
            -- Line: 145
            -- upvalues: u33 (val), postRsvpStatus (upval), u29 (val), a1 (val), socialService (val), None (ref)
            -- upvalues: u8 (val), displayTitle (val), u64 (ref), NotificationModalsManager (upval)
            -- upvalues: FFlagInGameRsvpPushUpsellEnabled (upval), logger (upval)
            if not u33 then
                (postRsvpStatus(u29, a1.promptData.eventId, "going")):andThen(
                    function()
                        -- Line: 164
                        -- upvalues: socialService (upval), a1 (upval), None (upval), u8 (upval), displayTitle (upval)
                        -- upvalues: u64 (upval), NotificationModalsManager (upval)
                        -- upvalues: FFlagInGameRsvpPushUpsellEnabled (upval), logger (upval)
                        local v1 = None
                        socialService:PromptRsvpToEventCompleted(a1.promptData.eventId, true, Enum.RsvpStatus.Going, v1)

                        local v2 = u8.toastText:gsub(
                            "{(.-)}",
                            {eventName = displayTitle, eventTime = u64}
                        )
                        NotificationModalsManager.SetUIBloxToast({toastTitle = v2, sequenceNumber = DateTime.now().UnixTimestamp})

                        if FFlagInGameRsvpPushUpsellEnabled and a1.onRsvpGoingSucceeded then
                            local onRsvpGoingSucceeded = a1.onRsvpGoingSucceeded
                            local eventId_2 = a1.promptData.eventId

                            xpcall(
                                onRsvpGoingSucceeded,
                                function(a1) -- Line: 184; upvalues: logger (upval)
                                    logger:warning("Error starting the push upsell: {}", (tostring(a1)))
                                end,
                                eventId_2
                            )
                        end
                    end,
                    function(a1_2) -- Line: 188; upvalues: socialService (upval), a1 (upval), None (upval)
                        local v1 = None
                        socialService:PromptRsvpToEventCompleted(a1.promptData.eventId, false, Enum.RsvpStatus.None, v1)
                        warn("Error updating rsvp status: ", a1_2)
                    end
                )
            else
                (postRsvpStatus(u29, a1.promptData.eventId, "notGoing")):andThen(
                    function() -- Line: 147; upvalues: socialService (upval), a1 (upval), None (upval)
                        local v1 = None
                        socialService:PromptRsvpToEventCompleted(a1.promptData.eventId, true, Enum.RsvpStatus.NotGoing, v1)
                    end,
                    function(a1_2) -- Line: 154; upvalues: socialService (upval), a1 (upval), None (upval)
                        local v1 = None
                        socialService:PromptRsvpToEventCompleted(a1.promptData.eventId, false, Enum.RsvpStatus.None, v1)
                        warn("Error updating rsvp status: ", a1_2)
                    end
                )
            end

            a1.closePrompt()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {socialService, a1.closePrompt, eventDetails.userRsvpStatus}
    local v3 = useCallback_2(
        function() -- Line: 201; upvalues: eventDetails (val), socialService (val), a1 (val), None (ref)
            local None_2 = Enum.RsvpStatus.None

            if eventDetails.userRsvpStatus == "notGoing" then
                None_2 = Enum.RsvpStatus.NotGoing
            elseif eventDetails.userRsvpStatus == "going" then
                None_2 = Enum.RsvpStatus.Going
            end

            socialService:PromptRsvpToEventCompleted(a1.promptData.eventId, true, None_2, None)
            a1.closePrompt()
        end,
        v2
    )
    local v4 = {u8, u107, enableInputDelayed, notifyMe}
    v1 = React.useMemo(
        function() -- Line: 213; upvalues: ButtonType (upval), enableInputDelayed (val), u107 (val), notifyMe (ref)
            return {
                buttons = {
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            delayInputSeconds = 2,
                            enableInputDelayed = enableInputDelayed,
                            isDelayedInput = enableInputDelayed,
                            onActivated = u107,
                            text = notifyMe,
                        },
                    },
                },
            }
        end,
        v4
    )
    local u143, u144 = React.useState(Vector2.new(0, 0))
    local v5 = {u144}
    local u150 = React.useCallback(
        function(a1) -- Line: 232; upvalues: u144 (val); types: a1: userdata
            u144(a1.AbsoluteSize)
        end,
        v5
    )
    local u154, u155 = React.useState(0)
    local u159, u160 = React.useState(0)
    local u164 = React.useRef(nil)
    local u168 = React.useRef(nil)
    local v6 = {u155}
    local u174 = React.useCallback(
        function(a1) -- Line: 242; upvalues: u155 (val)
            local u4 = math.ceil(a1.TextBounds.Y)

            if u4 > 0 then
                u155(function(a1) -- Line: 245; upvalues: u4 (val)
                    if u4 ~= a1 then
                        return u4
                    end

                    return a1
                end)
            end
        end,
        v6
    )
    local Size_300 = useDesignTokens().Size.Size_300
    local u180 = useTokens()
    local BodyLarge = u180.Typography.BodyLarge
    local overrideUseWideMode = a1.overrideUseWideMode

    if not overrideUseWideMode then
        overrideUseWideMode = false

        if u2.Y < 600 then
            overrideUseWideMode = u2.Y < u2.X
        end
    end

    local v7 = {overrideUseWideMode, displayDescription}
    React.useEffect(
        function() -- Line: 265; upvalues: u93 (upval), u155 (val)
            if u93 then
                u155(0)
            end
        end,
        v7
    )

    local useEffect_3 = React.useEffect
    v7 = {u164, u143.X, displayDescription, overrideUseWideMode}

    useEffect_3(
        function()
            -- Line: 271
            -- upvalues: u93 (upval), u168 (val), u160 (val), u164 (val), getTextBoundsAsync (upval)
            -- upvalues: displayDescription (val), u155 (val)
            if u93 then
                if u168.current then
                    u160(u168.current.AbsoluteSize.Y)
                end

                return
            end

            local current = u164.current

            if not current then
                return
            end

            local u11 = false
            task.spawn(function()
                -- Line: 284
                -- upvalues: getTextBoundsAsync (upval), displayDescription (upval), current (val), u11 (ref)
                -- upvalues: u155 (upval), u168 (upval), u160 (upval)
                local v1 = getTextBoundsAsync(displayDescription, current.FontFace, current.TextSize, current.AbsoluteSize.X)

                if not u11 and v1 then
                    u155(v1.Y * current.LineHeight)

                    if u168.current then
                        u160(u168.current.AbsoluteSize.Y)
                    end
                end
            end)

            return function() -- Line: 303; upvalues: u11 (ref)
                u11 = true
            end
        end,
        v7
    )

    return (React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            onCloseClicked = v3,
            buttonStackInfo = v1,
            middleContent = React.useCallback(
                function()
                    -- Line: 309
                    -- upvalues: u2 (val), overrideUseWideMode (val), u143 (val), constants (upval), u93 (upval)
                    -- upvalues: u159 (val), Size_300 (val), u154 (val), React (upval), LoadableImage (upval)
                    -- upvalues: DEFAULT_EVENT_MEDIA_ID (ref), u58 (ref), GameTileThumbnailBadges (upval), u64 (ref)
                    -- upvalues: displayDescription (val), normalizeFontFace (upval), BodyLarge (val), u180 (val)
                    -- upvalues: u174 (val), u164 (val), ScrollView (upval), ScrollBarVisibility (upval), Text (upval)
                    -- upvalues: View (upval), u150 (val), displayTitle (val), u168 (val)
                    local v1, v2
                    local v3 = u2.Y - 80 - 200

                    if v3 < 80 then
                        v3 = 80
                    end

                    if overrideUseWideMode then
                        v1 = u143.X * 0.6

                        if v1 * 1 / constants.THUMBNAIL_ASPECT_RATIO < v3 then
                            v3 = v1 * 1 / constants.THUMBNAIL_ASPECT_RATIO
                        end

                        if u93 then
                            v3 = math.max(v3 - u159 - Size_300, 80)
                        end
                    end

                    local v4 = math.min(if not u93 then u154 else if u154 ~= 0 then u154 else 80, v3)
                    local v5 = v3

                    if not overrideUseWideMode then
                        v2 = v3

                        if u93 then
                            v2 = math.max(v3 - u159 - Size_300 * 2, 80)
                        end

                        v5 = v2
                            - (if not u93 then
                                math.min(u154, v2 * 0.4)
                            else
                                math.min(v1, v2 * 0.4))
                    end

                    v2 = UDim2.new(1, 0, 0, v5)

                    if overrideUseWideMode then
                        v2 = UDim2.new(0.6, 0, 0, v5)
                    end

                    local createElement = React.createElement
                    local v6 = {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        AutomaticSize = if not overrideUseWideMode then
                            Enum.AutomaticSize.Y
                        else
                            Enum.AutomaticSize.X,
                        Size = v2,
                    }
                    local v7 = {
                        Thumbnail = React.createElement(
                            LoadableImage,
                            {
                                BackgroundTransparency = 1,
                                useShimmerAnimationWhileLoading = true,
                                showFailedStateWhenLoadingFailed = true,
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Size = UDim2.fromScale(1, 1),
                                Image = "rbxassetid://" .. DEFAULT_EVENT_MEDIA_ID,
                                cornerRadius = UDim.new(0, 8),
                            }
                        ),
                        AspectRatioConstraint = React.createElement(
                            "UIAspectRatioConstraint",
                            {
                                AspectRatio = constants.THUMBNAIL_ASPECT_RATIO,
                                DominantAxis = Enum.DominantAxis.Width,
                                AspectType = Enum.AspectType.FitWithinMaxSize,
                            }
                        ),
                        Overlay = if not u58 then
                            nil
                        else
                            React.createElement(
                                "Frame",
                                {
                                    ZIndex = 2,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 1),
                                },
                                {
                                    Badge = React.createElement(
                                        GameTileThumbnailBadges,
                                        {
                                            tileBadgesByPosition = {ImageTopLeft = {{tileBadgeType = "Text", text = u64}}},
                                        }
                                    ),
                                }
                            ),
                    }
                    local v8 = createElement("Frame", v6, v7)
                    local v9 = UDim2.new(1, 0, 0, v4)

                    if overrideUseWideMode then
                        v9 = if not u93 then
                            UDim2.new(0.4, 0, 0, v4)
                        else
                            UDim2.new(0.4, -Size_300, 0, v4)
                    end

                    v6 = if not u93 then
                        React.createElement(
                            ScrollView,
                            {
                                tag = "col align-y-top",
                                LayoutOrder = 3,
                                scroll = {
                                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                    CanvasSize = UDim2.fromScale(1, 0),
                                    scrollBarVisibility = ScrollBarVisibility.Auto,
                                    ScrollingDirection = Enum.ScrollingDirection.Y,
                                    VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                                },
                                Size = v9,
                            },
                            {
                                Body = React.createElement(
                                    Text,
                                    {
                                        tag = "size-full-0 text-body-large text-align-y-top text-align-x-left",
                                        TextWrapped = true,
                                        Text = displayDescription,
                                        Size = UDim2.new(1, 0, 0, u154),
                                        padding = Vector2.new(0, 0),
                                        ref = u164,
                                    }
                                ),
                            }
                        )
                    else
                        React.createElement(
                            "ScrollingFrame",
                            {
                                LayoutOrder = 3,
                                ScrollBarThickness = 0,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                ClipsDescendants = true,
                                Size = v9,
                                CanvasSize = UDim2.new(0, 0, 0, (if not (u154 > 0) then 10000 else u154) + 2),
                                ScrollingDirection = Enum.ScrollingDirection.Y,
                            },
                            {
                                Body = React.createElement(
                                    "TextLabel",
                                    {
                                        Size = UDim2.new(1, 0, 0, v7),
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Text = displayDescription,
                                        TextTruncate = Enum.TextTruncate.None,
                                        TextWrapped = true,
                                        FontFace = normalizeFontFace(BodyLarge.Font),
                                        TextSize = BodyLarge.FontSize,
                                        LineHeight = BodyLarge.LineHeight,
                                        TextColor3 = u180.Color.Content.Emphasis.Color3,
                                        TextTransparency = u180.Color.Content.Emphasis.Transparency,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextYAlignment = Enum.TextYAlignment.Top,
                                        [React.Change.TextBounds] = u174,
                                        ["ref"] = u164,
                                    }
                                ),
                            }
                        )

                    if overrideUseWideMode then
                        return React.createElement(
                            View,
                            {
                                tag = "col align-x-center size-full-0 auto-y gap-medium",
                                Size = UDim2.new(1, 0, 0, 0),
                                onAbsoluteSizeChanged = u150,
                            },
                            {
                                Title = React.createElement(
                                    Text,
                                    {
                                        tag = "size-full-0 auto-y text-title-large text-align-x-left",
                                        LayoutOrder = 1,
                                        Text = displayTitle,
                                        ref = u168,
                                    }
                                ),
                                Contents = React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 2,
                                        tag = {
                                            ["row align-y-top gap-medium size-full-0"] = u93,
                                            ["row align-y-center gap-medium size-full-0"] = not u93,
                                        },
                                        Size = UDim2.new(1, 0, 0, v5),
                                    },
                                    {ThumbnailFrame = v8, BodyScrollView = v6}
                                ),
                            }
                        )
                    end

                    return React.createElement(
                        View,
                        {
                            tag = "col align-x-center size-full-0 auto-y gap-medium",
                            Size = UDim2.new(1, 0, 0, 0),
                            onAbsoluteSizeChanged = u150,
                        },
                        {
                            ThumbnailFrame = v8,
                            Title = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-title-large text-align-x-left",
                                    LayoutOrder = 2,
                                    Text = displayTitle,
                                    ref = u168,
                                }
                            ),
                            BodyScrollView = v6,
                        }
                    )
                end,
                {
                    DEFAULT_EVENT_MEDIA_ID,
                    displayTitle,
                    displayDescription,
                    u58,
                    u64,
                    u143,
                    u154,
                    u150,
                    u2,
                    Size_300,
                    u159,
                    u180,
                    BodyLarge,
                    u174,
                    overrideUseWideMode,
                    a1.overrideUseWideMode,
                }
            ),
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = u2,
            title = joinEvent,
        }
    ))
end