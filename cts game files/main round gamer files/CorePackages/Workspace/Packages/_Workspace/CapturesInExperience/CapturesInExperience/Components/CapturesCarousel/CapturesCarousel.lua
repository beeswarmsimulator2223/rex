-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesCarousel.CapturesCarousel
-- Decompile time: 26.90 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local UserInputService = game:GetService("UserInputService")

require(Parent.AppCommonLib)

local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useSignal = RoactUtils.Hooks.useSignal
local CaptureType = require(Parent_2.Enums.CaptureType)
local CarouselItem = require(Parent_2.Components.CapturesCarousel.CarouselItem)
local CarouselNavArrow = require(Parent_2.Components.CapturesCarousel.CarouselNavArrow)
local CarouselScrolled = require(Parent_2.Thunks.CarouselScrolled)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local getClosestItemToCenter = require(Parent_2.Utils.getClosestItemToCenter)

require(Parent_2.Types)

local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useCarouselController = require(Parent_2.Hooks.useCarouselController)
local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

local function getMargins(a1, a2) -- Line: 41; types: a1: userdata, a2: userdata
    local v1
    local X = (a2 - a1).X

    if X % 2 == 0 then
        v1 = X / 2
        return v1, v1
    end

    v1 = math.floor(X / 2)

    return v1 + 1, v1
end

local function getTouchScrollingEnabled() -- Line: 55; upvalues: UserInputService (val), UserGameSettings (val)
    local Platform = UserInputService:GetPlatform()
    local v1 = true

    if Platform ~= Enum.Platform.IOS then
        v1 = Platform == Enum.Platform.Android
    end

    local TouchEnabled = UserInputService.TouchEnabled
    local ReducedMotion = UserGameSettings.ReducedMotion

    return v1 and TouchEnabled and not ReducedMotion
end

return function(a1)
    -- Line: 72
    -- upvalues: useAnalytics (val), useDispatch (val), useScreenSize (val), React (val), useSelector (val)
    -- upvalues: Constants (val), EventNames (val), CarouselScrolled (val), useCarouselController (val), useSignal (val)
    -- upvalues: getClosestItemToCenter (val), FFlagCapturesCarouselMomentsButton (val), CarouselItem (val)
    -- upvalues: FFlagUseRbxstorageInGallery (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureType (val), UserInputService (val), UserGameSettings (val), CarouselNavArrow (val)
    -- types: a1: table
    local u134, v1, v2
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v3 = useScreenSize()
    local u10, u11 = React.useState(false)
    local u15, u16 = React.useState(0)
    local u19 = useSelector(function(a1) -- Line: 79; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Captures
    end)
    local u22 = useSelector(function(a1) -- Line: 83; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.SelectedCaptureIndex
    end)
    local u26, u27 = React.useState(u22)
    local v4 = math.clamp(math.floor(v3.X * (if not (1 < v3.X / v3.Y) then 0.075 else 0.15)), 50, 200)
    local u52 = math.floor(v4 * 0.2)
    local maxHeight = a1.maxHeight
    local u66 = Vector2.new(math.floor(v3.X - v4 * 2), (math.floor(maxHeight)))
    local v5 = u66.X * #u19
    local X_2 = (v3 - u66).X

    if X_2 % 2 ~= 0 then
        v2 = math.floor(X_2 / 2)
        v1 = v2 + 1
    else
        v1 = X_2 / 2
    end

    local v6 = v2
    v2 = {u19, u22}
    local v7 = useCarouselController(
        u66,
        u22,
        (React.useCallback(
            function(a1)
                -- Line: 104
                -- upvalues: u19 (val), u22 (val), Constants (upval), u2 (val), EventNames (upval), u4 (val)
                -- upvalues: CarouselScrolled (upval)
                -- types: a1: number
                if not (a1 < 1) and not (#u19 < a1) then
                    local Left = a1 < u22 and Constants.CarouselDirection.Left
                        or Constants.CarouselDirection.Right
                    u2.fireEvent(
                        EventNames.CapturesCarouselScrolled,
                        {direction = Left}
                    )

                    u4(CarouselScrolled(a1))
                end
            end,
            v2
        ))
    )
    local carouselRef = v7.carouselRef
    local carouselInputBegan = v7.carouselInputBegan
    local carouselInputEnded = v7.carouselInputEnded
    local deleteSelectedItem = v7.deleteSelectedItem
    local selectedItemFadeOutBinding = v7.selectedItemFadeOutBinding
    local postDeletionItemBinding = v7.postDeletionItemBinding
    local selectedItemRef = v7.selectedItemRef
    local setIsNavigationLocked = v7.setIsNavigationLocked
    local v8 = u26 > 1
    local v9 = u26 < #u19

    if v8 then
        u134 = not a1.isDisabled
    else
        u134 = v9

        if u134 then
            u134 = not a1.isDisabled
        end
    end

    local v10 = {u134, setIsNavigationLocked}
    React.useEffect(
        function() -- Line: 132; upvalues: setIsNavigationLocked (val), u134 (val)
            setIsNavigationLocked(not u134)
        end,
        v10
    )

    v10 = {deleteSelectedItem}
    useSignal(
        a1.deleteItemSignal,
        (React.useCallback(
            function(a1) -- Line: 136; upvalues: deleteSelectedItem (val)
                deleteSelectedItem(a1)
            end,
            v10
        ))
    )

    local v11 = {u66, u26, u27}
    local v12 = React.useCallback(
        function(a1)
            -- Line: 141
            -- upvalues: getClosestItemToCenter (upval), u66 (val), u26 (val), u27 (val)
            -- types: a1: userdata
            local v1 = getClosestItemToCenter(u66, a1)

            if v1 ~= u26 then
                u27(v1)
            end
        end,
        v11
    )
    local u192 = React.useCallback(
        function() -- Line: 148; upvalues: u2 (val), EventNames (upval)
            u2.fireEvent(EventNames.CapturesCarouselVideoMuteButtonActivated)
        end,
        {}
    )
    local v13 = {u10}
    local u219 = React.useCallback(
        function(a1) -- Line: 152; upvalues: u11 (val), u10 (val), u16 (val), u2 (val), EventNames (upval)
            u11(not u10)
            u16(a1)

            if not u10 then
                u2.fireEvent(EventNames.CapturesCarouselVideoExpanded)
                return
            end

            u2.fireEvent(EventNames.CapturesCarouselVideoShrank)
        end,
        v13
    )
    local u223 = if not FFlagCapturesCarouselMomentsButton then nil else a1.isPlaybackPaused == true
    local useCallback_6 = React.useCallback
    local v14 = {
        u66,
        u26,
        u52,
        a1.isDisabled,
        u219,
        u192,
        postDeletionItemBinding,
        u22,
        selectedItemFadeOutBinding,
        u223,
    }
    local u276 = useCallback_6(
        function(a1_2, a2)
            -- Line: 165
            -- upvalues: u26 (val), React (upval), CarouselItem (upval), u22 (val), selectedItemFadeOutBinding (val)
            -- upvalues: postDeletionItemBinding (val), u52 (val), FFlagUseRbxstorageInGallery (upval), a1 (val)
            -- upvalues: u223 (val), u66 (val), u219 (val), u192 (val)
            -- types: a2: number
            if not (u26 + 3 < a2) and not (a2 < u26 - 3) then
                local v1 = true

                if a2 ~= u26 - 1 then
                    v1 = false

                    if u26 == 1 then
                        v1 = a2 == 2
                    end
                end

                local createElement = React.createElement
                local v2 = CarouselItem
                local v3 = {unfocusedSizeMultiplier = 0.8, capture = a1_2}
                v3.fadeOutBinding = if a2 ~= u22 then nil else selectedItemFadeOutBinding
                v3.transitionBinding = if a2 ~= u22 then
                    if not v1 then nil else postDeletionItemBinding
                else
                    selectedItemFadeOutBinding
                v3.imagePadding = u52
                v3.isDisabled = if not FFlagUseRbxstorageInGallery then
                    nil
                else
                    a1.isDisabled and u22 == a2
                v3.isPlaybackPaused = u223
                v3.isSelected = u22 == a2
                v3.itemIndex = a2
                v3.itemSize = u66
                v3.onExpandCallback = u219
                v3.onMuteCallback = u192

                return createElement(v2, v3)
            end

            return nil
        end,
        v14
    )
    local v15 = {u19, u66, u15, u10, u276, u22}
    local v16 = React.useMemo(
        function()
            -- Line: 208
            -- upvalues: React (upval), u19 (val), FFlagEnableCapturesGalleryRetrievalCoreScript (upval)
            -- upvalues: FFlagUseRbxstorageInGallery (upval), CaptureType (upval), u66 (val), u22 (val)
            -- upvalues: selectedItemRef (val), u10 (val), u15 (val), u276 (val)
            local createElement_2, thumbnailKey, v1
            local v2 = {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
            }
            local v3 = nil
            local v4 = nil

            for i, j in u19, v3, v4 do
                thumbnailKey = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                    if not FFlagUseRbxstorageInGallery then
                        j.contentId
                    else
                        if j.type ~= CaptureType.Video then
                            j.contentId
                        else
                            j.thumbnailKey
                else
                    tostring(j.CaptureTime.UnixTimestampMillis)
                createElement_2 = React.createElement
                v1 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = i,
                    Size = UDim2.fromOffset(u66.X, u66.Y),
                }
                v1.ref = if i ~= u22 then nil else selectedItemRef
                v1.ZIndex = if not u10 then 1 else if u15 ~= i then 1 else 2
                v2[thumbnailKey] = (createElement_2(
                    "Frame",
                    v1,
                    {Item = u276(j, i)}
                ))
            end

            return v2
        end,
        v15
    )
    v14 = math.floor(u66.Y * 0.8)
    local createElement = React.createElement
    local v17 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.LayoutOrder,
        Size = UDim2.new(1, 0, 0, a1.maxHeight),
        ZIndex = a1.ZIndex,
    }
    local v18 = {}
    local createElement_2 = React.createElement
    local v19 = {
        BackgroundTransparency = 1,
        CanvasSize = UDim2.new(0, v5, 1, 0),
        ClipsDescendants = false,
        Position = UDim2.fromOffset(v1, 0),
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X,
    }
    local v20 = not u10

    if v20 then
        v20 = u134

        if v20 then
            local Platform = UserInputService:GetPlatform()
            local v21 = true

            if Platform ~= Enum.Platform.IOS then
                v21 = Platform == Enum.Platform.Android
            end

            local TouchEnabled = UserInputService.TouchEnabled
            local ReducedMotion = UserGameSettings.ReducedMotion
            v20 = v21 and TouchEnabled and not ReducedMotion
        end
    end

    v19.ScrollingEnabled = v20
    v19.Size = UDim2.fromOffset(u66.X, u66.Y)
    v19[React.Change.CanvasPosition] = v12
    v19[React.Event.InputBegan] = carouselInputBegan
    v19[React.Event.InputEnded] = carouselInputEnded
    v19.ref = carouselRef
    v18.AnimatedCarousel = createElement_2("ScrollingFrame", v19, v16)
    v18.LeftArrow = not u10
        and v8
            and React.createElement(
                CarouselNavArrow,
                {
                    ZIndex = 2,
                    direction = Constants.CarouselDirection.Left,
                    isDisabled = a1.isDisabled,
                    Size = UDim2.fromOffset(v1 - u52, v14),
                }
            )
    v18.RightArrow = not u10
        and v9
            and React.createElement(
                CarouselNavArrow,
                {
                    ZIndex = 2,
                    direction = Constants.CarouselDirection.Right,
                    isDisabled = a1.isDisabled,
                    Size = UDim2.fromOffset(v6 - u52, v14),
                }
            )

    return createElement("Frame", v17, v18)
end