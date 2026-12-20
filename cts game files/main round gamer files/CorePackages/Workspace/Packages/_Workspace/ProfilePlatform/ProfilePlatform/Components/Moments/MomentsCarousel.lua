-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentsCarousel
-- Decompile time: 12.00 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)

require(Parent.DataHydration.MomentsStoreTypes)

local MomentTile = require(script.Parent.MomentTile)
local MomentsCarouselMediaProvider = require(script.Parent.MomentsCarouselMediaProvider)
local getVisibleTileRange = require(script.Parent.getVisibleTileRange)
local isPlayableVideoMoment = require(script.Parent.isPlayableVideoMoment)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagProfileMomentSceneOutfitPoster = (require(Parent.SharedFlags)).FFlagProfileMomentSceneOutfitPoster
local CollectionCarousel = CollectionViews.CollectionCarousel
local useNavigationFocus = Navigation.useNavigationFocus
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 46
    -- upvalues: useTokens (val), useProfileFormFactor (val), Enums (val), useNavigationFocus (val)
    -- upvalues: useDynamicSizeMargin (val), React (val), FFlagProfileMomentSceneOutfitPoster (val)
    -- upvalues: isPlayableVideoMoment (val), getVisibleTileRange (val), MomentTile (val), CollectionCarousel (val)
    -- upvalues: MomentsCarouselMediaProvider (val)
    -- types: a1: table
    local moments = a1.moments
    local v1 = useTokens()
    local v2 = useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local u13 = useNavigationFocus()
    local v3, v4 = useDynamicSizeMargin()
    local u20, u21 = React.useState(0)
    local u25, u26 = React.useState(1)
    local u30 = React.useRef(nil)
    local u34 = React.useRef(nil)
    local u38 = React.useRef(nil)
    local u41 = if not v2 then 3 else 4
    local u44 = if not v2 then 0.2 else nil
    local onTileImpression = a1.onTileImpression
    local u52 = React.useRef({})
    local u56 = React.useRef(nil)
    local v5 = {moments}
    local v6 = React.useMemo(
        function()
            -- Line: 72
            -- upvalues: moments (val), FFlagProfileMomentSceneOutfitPoster (upval), isPlayableVideoMoment (upval)
            local v1 = nil
            local v2 = nil

            for i, j in moments, v1, v2 do
                if if not FFlagProfileMomentSceneOutfitPoster then
                    j.metadata.captureType == Enum.CaptureType.Video
                else
                    isPlayableVideoMoment(j) then
                    return true
                end
            end

            return false
        end,
        v5
    )
    local v7 = moments[u25]

    if not FFlagProfileMomentSceneOutfitPoster then
        v5 = false

        if v7 ~= nil then
            v5 = v7.metadata.captureType == Enum.CaptureType.Video
        end
    else
        v5 = false

        if v7 ~= nil then
            v5 = isPlayableVideoMoment(v7)
        end
    end

    local v8 = React.useCallback(
        function(a1) -- Line: 90; upvalues: u21 (val); types: a1: number
            u21(a1)
            return a1 * 1.5 + 48
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v9 = {onTileImpression, u20, u41, u44, #moments}
    local u111 = useCallback_2(
        function()
            -- Line: 99
            -- upvalues: onTileImpression (val), u20 (val), u30 (val), getVisibleTileRange (upval), u41 (val), u44 (val)
            -- upvalues: moments (val), u52 (val)
            if onTileImpression ~= nil and not (u20 <= 0) then
                local current = u30.current
                local X = if current == nil then 0 else current.CanvasPosition.X
                local v1, v2 = getVisibleTileRange(X, u20, 12, u41, u44, #moments)

                for i = v1, v2 do
                    if not u52.current[i] then
                        u52.current[i] = true
                        onTileImpression(i)
                    end
                end
            end
        end,
        v9
    )
    local v10 = {moments, u111}

    React.useEffect(
        function() -- Line: 115; upvalues: u56 (val), moments (val), u52 (val), u111 (val)
            if u56.current ~= moments then
                u56.current = moments
                u52.current = {}
            end

            u111()
        end,
        v10
    )

    local useCallback_3 = React.useCallback
    v10 = {u20, #moments, u111}
    local v11 = useCallback_3(
        function() -- Line: 126; upvalues: u30 (val), u20 (val), u34 (val), moments (val), u26 (val), u111 (val)
            if u30.current ~= nil and not (u20 <= 0) then
                if u34.current ~= nil then
                    task.cancel(u34.current)
                end

                u34.current = task.delay(
                    0.2,
                    function()
                        -- Line: 134
                        -- upvalues: u34 (upval), u30 (upval), u20 (upval), moments (upval), u26 (upval), u111 (upval)
                        u34.current = nil
                        local current = u30.current

                        if current == nil then
                            return
                        end

                        local v1 = math.clamp(math.round(current.CanvasPosition.X / (u20 + 12)) + 1, 1, #moments)
                        u26(v1)
                        u111()
                    end
                )
            end
        end,
        v10
    )

    React.useEffect(
        function() -- Line: 149; upvalues: u34 (val)
            return function() -- Line: 150; upvalues: u34 (upval)
                if u34.current ~= nil then
                    task.cancel(u34.current)

                    u34.current = nil
                end
            end
        end,
        {}
    )

    local useCallback_4 = React.useCallback
    local v12 = {u13, u25, a1.onSelectMoment}
    v9 = useCallback_4(
        function(a1_2, a2, a3)
            -- Line: 158
            -- upvalues: React (upval), MomentTile (upval), u13 (val), u25 (val), u38 (val), a1 (val)
            -- types: a2: number, a3: userdata
            local createElement = React.createElement
            local v1 = {
                moment = a1_2,
                layoutOrder = a2,
                itemSize = a3,
                isActive = u13 and a2 == u25,
                onActivated = function() -- Line: 164; upvalues: u38 (upval), a1 (upval), a2 (val)
                    local current = u38.current

                    if current ~= nil then
                        current.release()
                    end

                    a1.onSelectMoment(a2)
                end,
            }

            return (createElement(MomentTile, v1)), a1_2.momentId
        end,
        v12
    )
    v10 = React.createElement(
        "Frame",
        {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(1, 0, 0, u20 * 1.5 + 48),
            [React.Change.AbsoluteSize] = v4,
        },
        {
            CollectionCarousel = React.createElement(
                CollectionCarousel,
                {
                    LayoutOrder = 1,
                    title = "Moments",
                    columnGap = 12,
                    items = moments,
                    renderItem = v9,
                    getItemHeight = v8,
                    scrollingFrameRef = u30,
                    onChangeCanvasPosition = v11,
                    numColumns = u41,
                    fractionalItemAmount = u44,
                    sideMargin = v3,
                    onActivateHeader = a1.onActivateHeader,
                }
            ),
        }
    )

    if u13 and v6 then
        return React.createElement(
            MomentsCarouselMediaProvider,
            {
                moments = moments,
                activeIndex = u25,
                playbackActive = v5,
                mediaCornerRadius = v1.Radius.Large,
                handoffRef = u38,
            },
            {Carousel = v10}
        )
    end

    return v10
end