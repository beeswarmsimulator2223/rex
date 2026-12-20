-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.useCarouselMarquee
-- Decompile time: 11.28 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local Foundation = require(Parent.Foundation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useMarqueeActiveTiles = require(script.Parent.useMarqueeActiveTiles).useMarqueeActiveTiles
local MarqueeTextMotion = require(SocialCarousel.Components.MarqueeText.MarqueeTextMotion)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local createMarqueeSessionStore = require(SocialCarousel.Stores.MarqueeSession.createMarqueeSessionStore)
local getMarqueeSessionStore = require(SocialCarousel.Stores.MarqueeSession.getMarqueeSessionStore).getMarqueeSessionStore

require(SocialCarousel.Stores.MarqueeSession.MarqueeScrollContext)

local Tile = require(SocialCarousel.Common.Enums).Tile
local FFlagSocialCarouselInGameTitleMarquee = (require(Parent.SharedFlags)).FFlagSocialCarouselInGameTitleMarquee
local u61 = {}

local function isHomeBlurredOrJoinCardOpen(a1, a2) -- Line: 53; types: a1: boolean?, a2: string?
    local v1 = true

    if a1 == true then
        v1 = a2 ~= nil
    end

    return v1
end

local function isIdleMarqueeEnabled(a1) -- Line: 58; upvalues: RobloxAppEnums (val)
    local v1 = true

    if a1 ~= RobloxAppEnums.DeviceType.Phone then
        v1 = a1 == RobloxAppEnums.DeviceType.Tablet
    end

    return v1
end

local function isDesktopHoverEnabled(a1, a2, a3)
    -- Line: 63
    -- upvalues: RobloxAppEnums (val)
    -- types: a2: boolean, a3: string?
    local v1 = false

    if a1 == RobloxAppEnums.DeviceType.Desktop then
        v1 = false

        if a2 == true then
            v1 = a3 == nil
        end
    end

    return v1
end

local function isConsoleFocusEnabled(a1, a2, a3)
    -- Line: 68
    -- upvalues: RobloxAppEnums (val)
    -- types: a2: boolean, a3: string?
    local v1 = false

    if a1 == RobloxAppEnums.DeviceType.Console then
        v1 = false

        if a2 == true then
            v1 = a3 == nil
        end
    end

    return v1
end

return {
    useCarouselMarquee = function(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 73
        -- upvalues: RobloxAppHooks (val), Foundation (val), useNavigationFocus (val), RobloxAppEnums (val), React (val)
        -- upvalues: createMarqueeSessionStore (val), getMarqueeSessionStore (val)
        -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), Tile (val), MarqueeTextMotion (val)
        -- upvalues: CollectionViews (val), useMarqueeActiveTiles (val), u61 (val)
        -- types: a1: table, a2: table?, a3: string?, a4: table, a5: table?, a6: table?, a7: string?, a8: boolean?
        local v1
        local v2 = RobloxAppHooks.useDeviceType()
        local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
        local u17 = useNavigationFocus()
        local u20 = true

        if u17 == true then
            u20 = a3 ~= nil
        end

        local u23 = a8 == true
        local v3 = u23

        if v3 then
            v3 = true

            if v2 ~= RobloxAppEnums.DeviceType.Phone then
                v3 = v2 == RobloxAppEnums.DeviceType.Tablet
            end
        end

        local v4 = u23

        if v4 then
            v4 = false

            if v2 == RobloxAppEnums.DeviceType.Desktop then
                v4 = false

                if u17 == true then
                    v4 = a3 == nil
                end
            end
        end

        local v5 = u23

        if v5 then
            v5 = false

            if v2 == RobloxAppEnums.DeviceType.Console then
                v5 = false

                if u17 == true then
                    v5 = a3 == nil
                end
            end
        end

        local v6 = u23

        if v6 then
            v6 = true

            if v2 ~= RobloxAppEnums.DeviceType.Phone then
                v6 = v2 == RobloxAppEnums.DeviceType.Tablet
            end
        end

        local v7 = React.useMemo(
            function() -- Line: 100; upvalues: createMarqueeSessionStore (upval)
                return createMarqueeSessionStore()
            end,
            {}
        )
        local u97 = if not u23 then v7 else if a7 == nil then v7 else getMarqueeSessionStore(a7)
        local u101 = React.useRef(nil)
        local v8 = React.useRef(false)
        local u109 = React.useRef(0)

        if not v8.current then
            v8.current = true

            if u23 then
                u109.current = u97.beginMount()
                local v9 = u97.getCurrentScroll()
                local v10 = u97.getHeldScroll()

                if not u20 then
                    if v10 ~= nil then
                        u101.current = v10
                        u97.discardHeldScroll()
                    end
                elseif v9 ~= nil then
                    u101.current = v9
                    u97.holdCurrentScroll()
                elseif v10 ~= nil then
                    u101.current = v10
                    u97.discardHeldScroll()
                end
            end
        end

        local u140 = React.useRef(u97)
        u140.current = u97
        local u146 = React.useRef(u20)
        u146.current = u20
        local u152 = React.useRef(u23)
        u152.current = u23
        local v11 = {u17, u97, if not FFlagSocialCarouselInGameTitleMarquee then nil else a6}

        React.useEffect(
            function()
                -- Line: 132
                -- upvalues: u17 (val), FFlagSocialCarouselInGameTitleMarquee (upval), a6 (val), u97 (val)
                if u17 == true then
                    if FFlagSocialCarouselInGameTitleMarquee and a6 ~= nil then
                        a6.current = nil
                    end

                    u97.notifyHomeFocused()
                end
            end,
            v11
        )

        v11 = {u20, u97, u23, u109}
        React.useEffect(
            function() -- Line: 148; upvalues: u23 (val), u20 (val), u97 (val), u109 (val)
                if not u23 then
                    return
                end

                if u20 then
                    u97.holdCurrentScroll()
                    return
                end

                if u97.isCurrentMount(u109.current) then
                    u97.discardHeldScroll()
                end
            end,
            v11
        )

        React.useEffect(
            function() -- Line: 160; upvalues: u152 (val), u146 (val), u140 (val), u109 (val)
                return function() -- Line: 161; upvalues: u152 (upval), u146 (upval), u140 (upval), u109 (upval)
                    if u152.current == true and u146.current then
                        if u140.current.isCurrentMount(u109.current) then
                            u140.current.holdCurrentScroll()
                        end
                    end
                end
            end,
            {}
        )

        v11 = {u23, u101, u140}
        local v12 = React.useMemo(
            function() -- Line: 170; upvalues: u23 (val), u101 (val), u140 (val)
                if not u23 then
                    return nil
                end

                return {
                    initialOffsetFor = function(a1) -- Line: 175; upvalues: u101 (upval); types: a1: string
                        local current = u101.current

                        if current ~= nil and current.tileId == a1 then
                            return current.offset
                        end

                        return nil
                    end,
                    saveOffset = function(a1, a2) -- Line: 182; upvalues: u140 (upval); types: a1: string, a2: number
                        u140.current.setCurrentScroll(a1, a2)
                    end,
                    clearCurrentScroll = function(a1) -- Line: 185; upvalues: u101 (upval), u140 (upval); types: a1: string
                        local current = u101.current

                        if current ~= nil and current.tileId == a1 then
                            u101.current = nil
                        end

                        u140.current.clearCurrentScroll(a1)
                    end,
                }
            end,
            v11
        )
        local v13 = {a2}
        local v14 = React.useMemo(
            function() -- Line: 195; upvalues: a2 (val), Tile (upval)
                local lastLocation, presence
                local v1 = {}

                if a2 == nil then
                    return v1
                end

                for i, v in ipairs(a2) do
                    presence = v.presence
                    lastLocation = nil

                    if v.tileType == Tile.Friend
                        and presence ~= nil
                        and presence.userPresenceType == "InGame" then
                        lastLocation = presence.lastLocation
                    end

                    table.insert(
                        v1,
                        {
                            id = if v.id == nil then "" else v.id,
                            tileType = v.tileType,
                            subtitle = lastLocation,
                            presence = if presence == nil then
                                nil
                            else
                                {
                                    userPresenceType = presence.userPresenceType,
                                    lastLocation = presence.lastLocation,
                                },
                        }
                    )
                end

                return v1
            end,
            v13
        )
        v11 = MarqueeTextMotion.textDirectionFromLocale(game:GetService("LocalizationService").RobloxLocaleId)
        local X = if not a4.containerFrame then 0 else a4.containerFrame.AbsoluteSize.X
        local gutter = if not a4.appCompositionEnabled then a4.columnGap else a4.gutter
        local sideMargin = if not a4.appCompositionEnabled then a4.sideMargin else 0

        if not a4.isColdStartLayoutReady then
            v1 = 0
        elseif not a4.showSkeleton then
            v1 = if not a2 then 0 else #a2
        else
            local itemsPerRow = a4.itemsPerRow or a4.defaultSkeletonCount
            v1 = itemsPerRow + 1
        end

        local v15 = math.min(a4.maxTilesToShow or v1, v1)
        local v16 = not a4.appCompositionEnabled and a4.fractionalItemAmount or 0
        local v17 = if not ((a4.itemsPerRow or 0) < v15) then 0 else v16
        local carouselPeek = if not a4.appCompositionEnabled then 0 else a4.carouselPeek
        local v18 = if not (0 < a4.itemsPerRow) then
            0
        else
            if not (X > 0) then
                0
            else
                CollectionViews.calculateItemWidth(a4.itemsPerRow, gutter or 0, sideMargin or 0, X, v17 or 0, carouselPeek or 0)
        local v19 = useMarqueeActiveTiles(
            a1,
            {
                tileCount = if a4.showSkeleton then 0 else if not a2 then 0 else #a2,
                containerWidth = math.max(0, X - 2 * (sideMargin or 0)),
                tileWidth = v18,
                columnGap = gutter or 0,
                tiles = v14,
                direction = v11,
                reducedMotion = reducedMotion,
                idleSequenceEnabled = v3,
                manualMarqueeEnabled = v4 or v5,
                homeBlurredOrJoinCardOpen = u20,
                joinPopoverUserId = a3,
                joinPopoverUserIdRef = a5,
                joinSheetUserIdRef = a6,
                isDesktop = v2 == RobloxAppEnums.DeviceType.Desktop,
                loopsRemainingStore = u97,
                restoredTileId = if u101.current == nil then nil else u101.current.tileId,
                marqueeEnabled = u23,
            }
        )

        return {
            activeByIndex = if not u23 then u61 else v19.activeByIndex,
            isPaused = v19.isPaused or u20,
            onMarqueeFinished = if not u23 then nil else v19.onMarqueeFinished,
            onManualMarqueeStart = if not u23 then nil else v19.onManualMarqueeStart,
            onManualMarqueeEnd = if not u23 then nil else v19.onManualMarqueeEnd,
            marqueeRunId = if not u23 then nil else v19.marqueeRunId,
            handsOff = v3,
            desktopEnabled = v4,
            consoleEnabled = v5,
            marqueeShortTitlesEnabled = v6,
            scrollContext = v12,
        }
    end,
}