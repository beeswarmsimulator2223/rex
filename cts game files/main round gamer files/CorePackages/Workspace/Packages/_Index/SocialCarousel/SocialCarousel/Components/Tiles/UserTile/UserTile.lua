-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.UserTile.UserTile
-- Decompile time: 12.66 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local SocialCommon = require(Parent.SocialCommon)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local convertToFoundationPresenceEnum = SocialCommon.Utils.convertToFoundationPresenceEnum
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local Enums = require(SocialCarousel.Common.Enums)
local MarqueePlayStatus = Enums.MarqueePlayStatus
local FFlagFriendsCarouselProfileFrameEnabled = require(SocialCarousel.Flags.FFlagFriendsCarouselProfileFrameEnabled)
local FFlagSocialCarouselShowPlusBadge = require(SocialCarousel.Flags.FFlagSocialCarouselShowPlusBadge)
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local FFlagSocialCarouselXSmallTileText = require(SocialCarousel.Flags.FFlagSocialCarouselXSmallTileText)
local FFlagSocialCarouselInGamePlayIcon = require(Parent.SharedFlags).FFlagSocialCarouselInGamePlayIcon
local u73 = game:DefineFastFlag("SocialCarouselPlayIconSmallGlyph", false)
local useXSmallTileTypography = require(SocialCarousel.Hooks.useXSmallTileTypography)
local MarqueeScrollContext = require(SocialCarousel.Stores.MarqueeSession.MarqueeScrollContext).MarqueeScrollContext
local u90 = nil

if FFlagSocialCarouselInGameTitleMarquee then
    u90 = require(SocialCarousel.Components.MarqueeText.MarqueeText)
end

local function UserTileMarqueeListener(a1)
    -- Line: 74
    -- upvalues: React (val), Enums (val), FFlagSocialCarouselInGamePlayIcon (val)
    -- types: a1: table
    local tileRef = a1.tileRef
    local buttonRef = a1.buttonRef
    local onManualMarqueeStart = a1.onManualMarqueeStart
    local onManualMarqueeEnd = a1.onManualMarqueeEnd
    local friendId = a1.friendId
    local marqueeOnFocusEnabled = a1.marqueeOnFocusEnabled
    local v1 = {
        tileRef,
        buttonRef,
        onManualMarqueeStart,
        onManualMarqueeEnd,
        friendId,
        marqueeOnFocusEnabled,
    }

    React.useEffect(
        function()
            -- Line: 89
            -- upvalues: tileRef (val), Enums (upval), friendId (val), FFlagSocialCarouselInGamePlayIcon (upval)
            -- upvalues: buttonRef (val), onManualMarqueeStart (val), onManualMarqueeEnd (val)
            -- upvalues: marqueeOnFocusEnabled (val)
            local current = if tileRef == nil then nil else tileRef.current

            if current ~= nil and current:IsA("GuiObject") then
                local v1 = current
                local v2 = friendId

                current:SetAttribute(Enums.MarqueeFriendIdAttribute, v2)

                local current_2 = if not FFlagSocialCarouselInGamePlayIcon then
                    nil
                else
                    if buttonRef == nil then nil else buttonRef.current

                if current_2 ~= nil then
                    v1 = current_2
                elseif not current:IsA("GuiButton") then
                    for i, j in current:GetDescendants() do
                        if j:IsA("GuiButton") then
                            v1 = j
                            break
                        end
                    end
                end

                local u54 = v1.MouseEnter:Connect(function()
                    -- Line: 109
                    -- upvalues: onManualMarqueeStart (upval), friendId (upval)
                    onManualMarqueeStart(friendId)
                end)
                local u59 = v1.MouseLeave:Connect(function()
                    -- Line: 112
                    -- upvalues: onManualMarqueeEnd (upval), friendId (upval)
                    if onManualMarqueeEnd then
                        onManualMarqueeEnd(friendId)
                    end
                end)
                local u78 = nil
                local u84 = nil

                if marqueeOnFocusEnabled then
                    if game:GetService("GuiService").SelectedCoreObject == v1 then
                        onManualMarqueeStart(friendId)
                    end

                    u78 = v1.SelectionGained:Connect(function()
                        -- Line: 124
                        -- upvalues: onManualMarqueeStart (upval), friendId (upval)
                        onManualMarqueeStart(friendId)
                    end)
                    u84 = v1.SelectionLost:Connect(function()
                        -- Line: 127
                        -- upvalues: onManualMarqueeEnd (upval), friendId (upval)
                        if onManualMarqueeEnd then
                            onManualMarqueeEnd(friendId)
                        end
                    end)
                end

                return function()
                    -- Line: 133
                    -- upvalues: current (val), Enums (upval), u54 (val), u59 (val), u78 (ref), u84 (ref)
                    -- upvalues: onManualMarqueeEnd (upval), friendId (upval)
                    current:SetAttribute(Enums.MarqueeFriendIdAttribute, nil)
                    u54:Disconnect()
                    u59:Disconnect()

                    if u78 then
                        u78:Disconnect()
                    end

                    if u84 then
                        u84:Disconnect()
                    end

                    if onManualMarqueeEnd then
                        onManualMarqueeEnd(friendId)
                    end
                end
            end
        end,
        v1
    )

    return nil
end

return function(a1)
    -- Line: 152
    -- upvalues: useTokens (val), FFlagSocialCarouselXSmallTileText (val), useXSmallTileTypography (val)
    -- upvalues: FFlagSocialCarouselInGamePlayIcon (val), React (val), Foundation (val)
    -- upvalues: convertToFoundationPresenceEnum (val), FFlagSocialCarouselInGameTitleMarquee (val)
    -- upvalues: MarqueeScrollContext (val), MarqueePlayStatus (val), PresenceTypes (val), u90 (ref), View (val)
    -- upvalues: UserTileMarqueeListener (val), UserTile (val), LayoutMode (val), FFlagSocialCarouselBuildPresence (val)
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), FFlagFriendsCarouselProfileFrameEnabled (val)
    -- upvalues: FFlagSocialCarouselShowPlusBadge (val), IconButton (val), u73 (val), ButtonVariant (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = useTokens()
    local v5 = if not FFlagSocialCarouselXSmallTileText then nil else useXSmallTileTypography()
    local v6 = if not FFlagSocialCarouselInGamePlayIcon then nil else React.useRef(nil)
    local None = if a1.item.presence == nil then
        Foundation.Enums.UserPresence.None
    else
        Foundation.Enums.UserPresence[convertToFoundationPresenceEnum(a1.item.presence.userPresenceType)]
    local contextualText = a1.contextualText

    if FFlagSocialCarouselInGameTitleMarquee then
        local u36 = React.useContext(MarqueeScrollContext)
        local useEffect = React.useEffect
        v3 = {u36, a1.playStatus, a1.item.id}

        useEffect(
            function() -- Line: 163; upvalues: u36 (val), a1 (val), MarqueePlayStatus (upval)
                if u36 ~= nil and a1.playStatus == MarqueePlayStatus.Idle then
                    u36.clearCurrentScroll(a1.item.id)
                end
            end,
            v3
        )

        local presence = a1.item.presence
        local lastLocation = if not presence then
            nil
        else
            if presence.userPresenceType ~= PresenceTypes.InGame then
                nil
            else
                presence.lastLocation

        if lastLocation ~= nil
            and lastLocation ~= ""
            and a1.contextualText == lastLocation
            and a1.playStatus ~= nil
            and u90 then
            local onMarqueeFinished = a1.onMarqueeFinished
            local playStatus = if a1.playStatus == nil then
                MarqueePlayStatus.Idle
            else
                a1.playStatus
            local id = a1.item.id
            v2 = playStatus ~= MarqueePlayStatus.Idle
            local createElement = React.createElement
            local v7 = {LayoutOrder = 2, text = lastLocation, playStatus = playStatus}
            local label = if not v5 then v4.Typography.LabelSmall else v5.label
            v7.fontStyle = label
            v7.maxLoops = if onMarqueeFinished == nil then nil else 1
            v7.runId = a1.marqueeRunId
            v7.holdForNextLoop = onMarqueeFinished ~= nil
            v7.marqueeShortTitlesEnabled = a1.marqueeShortTitlesEnabled == true
            v7.initialOffset = if u36 == nil then
                nil
            else
                if not v2 then nil else u36.initialOffsetFor(id)
            v7.saveOffset = if u36 == nil then
                nil
            else
                if not v2 then
                    nil
                else
                    function(a1) -- Line: 198; upvalues: u36 (val), id (val); types: a1: number
                        u36.saveOffset(id, a1)
                    end
            v7.onFinished = if u36 ~= nil then
                function() -- Line: 204; upvalues: u36 (val), id (val), onMarqueeFinished (val)
                    if u36 ~= nil then
                        u36.clearCurrentScroll(id)
                    end

                    if onMarqueeFinished ~= nil then
                        onMarqueeFinished(id)
                    end
                end
            else
                if onMarqueeFinished == nil then
                    nil
                else
                    function() -- Line: 204; upvalues: u36 (val), id (val), onMarqueeFinished (val)
                        if u36 ~= nil then
                            u36.clearCurrentScroll(id)
                        end

                        if onMarqueeFinished ~= nil then
                            onMarqueeFinished(id)
                        end
                    end
            contextualText = createElement(u90, v7)
        end
    end

    local createElement_2 = React.createElement
    local v8 = {
        tag = "auto-none",
        Size = a1.itemSize,
        LayoutOrder = a1.index,
        ref = a1.tileRef,
    }
    v8.selection = if not a1.selectionOrder then
        nil
    else
        {Selectable = true, SelectionOrder = a1.selectionOrder}
    v3 = {
        MarqueeListener = if not FFlagSocialCarouselInGameTitleMarquee or a1.onManualMarqueeStart == nil then
            nil
        else
            React.createElement(
                UserTileMarqueeListener,
                {
                    tileRef = a1.tileRef,
                    buttonRef = v6,
                    friendId = a1.item.id,
                    onManualMarqueeStart = a1.onManualMarqueeStart,
                    onManualMarqueeEnd = a1.onManualMarqueeEnd,
                    marqueeOnFocusEnabled = a1.marqueeOnFocusEnabled,
                }
            ),
    }
    local createElement_4 = React.createElement
    v2 = {
        layoutMode = LayoutMode.compact,
        userId = a1.item.id,
        title = a1.name,
        subtitle = contextualText,
    }
    local title = if not v5 then v4.Typography.TitleSmall else v5.title
    v2.titleStyle = title
    local label_2 = if not v5 then v4.Typography.LabelSmall else v5.label
    v2.subtitleStyle = label_2
    v2.contextualInfo = if not FFlagSocialCarouselBuildPresence then nil else a1.contextualInfo
    v2.contextualInfoIcon = if not FFlagSocialCarouselBuildPresence then nil else a1.contextualInfoIcon
    v2.contextualInfoStyle = if not FFlagSocialCarouselBuildPresence then
        nil
    else
        if not v5 then v4.Typography.LabelSmall else v5.label
    v2.userPresenceType = None
    v2.onActivated = a1.onActivated
    v2.titleIcon = a1.titleIcon
    v2.overlayIcon = if not FFlagShowRequestsInCarouselForAllUsers then nil else a1.overlayIcon
    v2.includeProfileFrame = FFlagFriendsCarouselProfileFrameEnabled
    v2.isRobloxSubscriber = if not FFlagSocialCarouselShowPlusBadge then nil else a1.isRobloxSubscriber
    v2.buttonRef = v6
    v3.Content = createElement_4(UserTile, v2)
    v3.TextTapTarget = if not FFlagSocialCarouselInGamePlayIcon or not a1.onTextActivated then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-full",
                ZIndex = 2,
                onActivated = a1.onTextActivated,
                testId = ("--social-social-carousel-view-tile-text-%*"):format(a1.item.id),
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                selection = {Selectable = false},
            }
        )
    v3.AvatarTapTarget = if not FFlagSocialCarouselInGamePlayIcon or not a1.onTextActivated then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-full aspect-1-1",
                ZIndex = 3,
                onActivated = a1.onActivated,
                testId = ("--social-social-carousel-view-tile-avatar-%*"):format(a1.item.id),
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                selection = {Selectable = false},
            }
        )

    if not FFlagSocialCarouselInGamePlayIcon or not a1.showPlayIcon then
        v1 = nil
    else
        local createElement_7 = React.createElement
        local v9 = {}
        local createElement_8 = React.createElement
        local v10 = {
            tag = "anchor-center-center size-800-800 radius-circle bg-surface-0",
            Position = UDim2.new(0.5, 0, 1, -v4.Gap.Small),
        }
        local v11 = {}
        local createElement_9 = React.createElement
        local v12 = {
            isCircular = true,
            Selectable = false,
            icon = if not u73 then "play-large" else "play-small",
            variant = ButtonVariant.Standard,
            size = InputSize.XSmall,
        }
        local onPlayIconActivated = a1.onPlayIconActivated or a1.onActivated
        v12.onActivated = onPlayIconActivated
        v12.testId = ("--social-social-carousel-iconbutton-play-%*"):format(a1.item.id)
        v12.AnchorPoint = Vector2.new(0.5, 0.5)
        v12.Position = UDim2.fromScale(0.5, 0.5)
        v11.PlayIcon = createElement_9(IconButton, v12)
        v9.PlayIconBackplate = createElement_8(View, v10, v11)
        v1 = createElement_7(
            View,
            {tag = "size-full-full aspect-1-1", ZIndex = 4},
            v9
        )
    end

    v3.PlayIconOverlay = v1

    return createElement_2(View, v8, v3)
end