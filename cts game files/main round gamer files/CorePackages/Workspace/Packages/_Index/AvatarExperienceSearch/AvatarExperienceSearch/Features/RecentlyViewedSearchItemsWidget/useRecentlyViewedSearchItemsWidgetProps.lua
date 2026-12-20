-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps
-- Decompile time: 8.96 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AXCommon = require(Parent.AXCommon)
local PerformFetch = require(Parent.Http).PerformFetch
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local IxpUtils = require(Parent.IxpUtils)
local useNavigation = require(Parent.Navigation).useNavigation
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local SearchLandingPageWidgetEnum = require(AvatarExperienceSearch.Enums.SearchLandingPageWidgetEnum)
local Counter = require(AvatarExperienceSearch.Enums.Counter)
local RecentlyViewedSearchItemsAppStorage = require(AvatarExperienceSearch.Utils.RecentlyViewedSearchItemsAppStorage)
local findItemInTryOnItems = AXCommon.Utils.findItemInTryOnItems
local GetFIntAXMaxRecentlyViewedSearchItemsInCarousel = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentlyViewedSearchItemsInCarousel)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function u64(a1) -- Line: 50
    return a1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function u65(a1) -- Line: 54
    return a1.AvatarExperience.Common
end

local function v1(a1, a2) -- Line: 58; upvalues: findItemInTryOnItems (val); types: a2: string
    return a2 and findItemInTryOnItems(a1, a2) ~= nil
end

local function v2(a1, a2, a3) -- Line: 62
    local v1 = nil

    if a3 == "Asset" then
        v1 = a1.AssetInfos[a2]
    elseif a3 == "Bundle" then
        v1 = a1.BundleInfos[a2]
    end

    if v1 then
        v1 = table.clone(v1)
    end

    return v1
end

local function u68(a1) -- Line: 76; upvalues: SearchLandingPageWidgetEnum (val)
    local v1 = a1.AvatarExperience.Common.Widgets.ContextWidgetInfo[SearchLandingPageWidgetEnum.RecentlyViewedItems]

    if v1 and v1.Details and v1.Details[SearchLandingPageWidgetEnum.RecentlyViewedItems] then
        return v1.Details[SearchLandingPageWidgetEnum.RecentlyViewedItems].content
    end

    return {}
end

return function(a1)
    -- Line: 86
    -- upvalues: React (val), HttpService (val), useNavigation (val), useSelector (val), PerformFetch (val), u65 (val)
    -- upvalues: u64 (val), u68 (val), IxpUtils (val), AXRecentlyViewedSearchItemsIXPTest (val), Counter (val)
    -- upvalues: RecentlyViewedSearchItemsAppStorage (val), RetrievalStatus (val), findItemInTryOnItems (val)
    -- upvalues: AvatarScreen (val), SearchLandingPageWidgetEnum (val)
    -- upvalues: GetFIntAXMaxRecentlyViewedSearchItemsInCarousel (val)
    -- types: a1: table
    local u8 = React.useRef(HttpService:GenerateGUID(true))
    local u10 = useNavigation()
    local u13 = useSelector(function(a1) -- Line: 94; upvalues: PerformFetch (upval), u8 (val)
        return PerformFetch.GetStatus(a1, u8.current)
    end)
    local u16 = useSelector(u65)
    local u19 = useSelector(u64)
    local u22 = useSelector(u68)
    local u27 = React.useMemo(
        function() -- Line: 103; upvalues: IxpUtils (upval), AXRecentlyViewedSearchItemsIXPTest (upval)
            return {
                isPositionTopVariant = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledTopVariant)
                    or false,
                isGlobalSaveVariant = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledSaveInCatalog)
                    or false,
            }
        end,
        {}
    )
    local u31 = React.useRef(false)
    local v1 = {u27}

    React.useEffect(
        function() -- Line: 114; upvalues: a1 (val), u27 (val), u31 (val), Counter (upval)
            if a1.catalogAnalytics and u27 and not u31.current then
                a1.catalogAnalytics.sendAXCounterV2(
                    Counter.RecentlyViewedEligibleUserEntered,
                    {
                        isPositionTopVariant = tostring(u27.isPositionTopVariant),
                        isGlobalSaveVariant = tostring(u27.isGlobalSaveVariant),
                    }
                )

                u31.current = true
            end
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {u13, u16, a1.fetchSearchRecentlyViewed}

    useEffect_2(
        function()
            -- Line: 125
            -- upvalues: RecentlyViewedSearchItemsAppStorage (upval), u13 (val), RetrievalStatus (upval), a1 (val)
            -- upvalues: u8 (val)
            local v1 = RecentlyViewedSearchItemsAppStorage.getItems()

            if #v1 > 0 and u13 == RetrievalStatus.NotStarted and a1.fetchSearchRecentlyViewed then
                a1.fetchSearchRecentlyViewed(u8.current, v1)
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {a1.catalogAnalytics, u27}
    local u52 = useCallback(
        function(a1_2, a2) -- Line: 132; upvalues: a1 (val), Counter (upval), u27 (val)
            if a1.catalogAnalytics then
                a1.catalogAnalytics.sendAXCounterV2(
                    Counter.RecentlyViewedCarouselItemSelected,
                    {
                        position = tostring(a2),
                        itemType = a1_2.itemType,
                        isPositionTopVariant = tostring(u27.isPositionTopVariant),
                        isGlobalSaveVariant = tostring(u27.isGlobalSaveVariant),
                    }
                )
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {u10, a1.toggleTryOn, u19, u52}
    local u61 = useCallback_2(
        function(a1_2, a2)
            -- Line: 144
            -- upvalues: u52 (val), a1 (val), u19 (val), findItemInTryOnItems (upval), u10 (val), AvatarScreen (upval)
            -- upvalues: SearchLandingPageWidgetEnum (upval)
            return function()
                -- Line: 145
                -- upvalues: u52 (upval), a1_2 (val), a2 (val), a1 (upval), u19 (upval), findItemInTryOnItems (upval)
                -- upvalues: u10 (upval), AvatarScreen (upval), SearchLandingPageWidgetEnum (upval)
                u52(a1_2, a2)

                if a1.toggleTryOn then
                    local id = a1_2.id

                    if not id or not (findItemInTryOnItems(u19, id) ~= nil) then
                        a1.toggleTryOn(a1_2)
                    end
                end

                u10.navigate(
                    AvatarScreen.SearchLandingFocusedWidgetPage,
                    {widgetType = SearchLandingPageWidgetEnum.RecentlyViewedItems}
                )
            end
        end,
        v2
    )
    local v3 = {u16, u61, u22}
    local u69 = React.useMemo(
        function()
            -- Line: 156
            -- upvalues: u22 (val), GetFIntAXMaxRecentlyViewedSearchItemsInCarousel (upval), u16 (val), u61 (val)
            local id, type, v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in u22, v4, v5 do
                v2 = #v3

                if GetFIntAXMaxRecentlyViewedSearchItemsInCarousel() <= v2 then
                    break
                end

                id = j.id
                type = j.type
                v1 = nil

                if type == "Asset" then
                    v1 = u16.AssetInfos[id]
                elseif type == "Bundle" then
                    v1 = u16.BundleInfos[id]
                end

                if v1 then
                    v1 = table.clone(v1)
                end

                v2 = v1

                if v2 then
                    v2.itemType = j.type
                    v2.onActivated = u61(v2, i)

                    table.insert(v3, v2)
                end
            end

            return v3
        end,
        v3
    )
    local v4 = {u69}

    React.useEffect(
        function() -- Line: 175; upvalues: u69 (val), IxpUtils (upval), AXRecentlyViewedSearchItemsIXPTest (upval)
            if u69 and #u69 > 0 then
                IxpUtils.logExperimentExposure(AXRecentlyViewedSearchItemsIXPTest)
            end
        end,
        v4
    )

    return {items = u69, fetchStatus = u13}
end