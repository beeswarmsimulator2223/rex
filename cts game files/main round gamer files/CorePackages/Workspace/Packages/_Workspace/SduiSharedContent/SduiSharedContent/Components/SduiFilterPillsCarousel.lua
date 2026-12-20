-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiFilterPillsCarousel
-- Decompile time: 14.28 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

require(Parent.SduiCompat)
require(Parent.DiscoveryTypes)

local GameFilters = require(Parent.GameFilters)
local FilterPillCarousel = GameFilters.FilterPillCarousel
local getOptionContextTag = GameFilters.getOptionContextTag

require(Parent.UnifiedLogging)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiComponentType = SduiCoreSystem.SduiComponentType
local useCollectionAnalyticsContext = require(script.Parent.useCollectionAnalyticsContext)

local function buildSelectionsFromGroups(a1) -- Line: 66; types: a1: table?
    local filterType
    local v1 = {}

    if not a1 then
        return v1
    end

    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.filterType and j.filterType ~= "" then
            filterType = j.filterType
            v1[filterType] = j.selectedOptionId or j.defaultOptionId
        end
    end

    return v1
end

local function convertToFilterModel(a1, a2) -- Line: 79; types: a1: table, a2: string
    local displayName = a1.displayName
    local v1 = {}
    local v2 = nil

    for i, j in a1.options, v2 do
        table.insert(
            v1,
            {
                optionId = j.optionId,
                optionDisplayName = j.displayName,
                optionContextTag = j.optionContextTag,
            }
        )

        if j.optionId == a2 then
            displayName = j.displayName
        end
    end

    local v3 = nil

    if a1.inactiveOptionIds then
        v2 = #a1.inactiveOptionIds

        if v2 > 0 then
            v2 = {}

            for k, n in a1.inactiveOptionIds do
                v2[n] = true
            end

            v3 = v2
        end
    end

    return {
        filterId = a1.filterId,
        filterType = a1.filterType or "",
        filterDisplayName = a1.displayName,
        filterOptions = v1,
        defaultOptionId = a1.defaultOptionId,
        selectedOptionId = a2,
        selectedOptionDisplayName = displayName,
        inactiveOptionIds = v3,
    }
end

return React.memo(function(a1)
    -- Line: 117
    -- upvalues: React (val), buildSelectionsFromGroups (val), convertToFilterModel (val)
    -- upvalues: useCollectionAnalyticsContext (val), SduiComponentType (val), getOptionContextTag (val)
    -- upvalues: reportUnifiedLoggingImpressions (val), Cryo (val), View (val), FilterPillCarousel (val)
    -- types: a1: table
    local u35
    local filterGroups = a1.filterGroups
    local sduiContext = a1.sduiContext
    local analyticsContext = a1.analyticsContext
    local u7, u8 = React.useState(function()
        -- Line: 122
        -- upvalues: buildSelectionsFromGroups (upval), filterGroups (val)
        return (buildSelectionsFromGroups(filterGroups))
    end)
    local v1 = {filterGroups}

    React.useEffect(
        function() -- Line: 126; upvalues: filterGroups (val), u8 (val), buildSelectionsFromGroups (upval)
            if filterGroups then
                u8((buildSelectionsFromGroups(filterGroups)))
            end
        end,
        v1
    )

    local v2 = React.useRef(nil)
    local v3 = {filterGroups, u7}
    local u25 = React.useMemo(
        function() -- Line: 134; upvalues: filterGroups (val), u7 (val), convertToFilterModel (upval)
            local defaultOptionId, v1, v2, v3

            if not filterGroups then
                return {}
            end

            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in filterGroups, v5, v6 do
                v2 = j.filterType or ""
                v3 = if v2 == "" then nil else u7[v2]
                v1 = convertToFilterModel
                defaultOptionId = v3 or j.defaultOptionId
                v1 = v1(j, defaultOptionId)

                table.insert(v4, v1)
            end

            return v4
        end,
        v3
    )
    _, u35 = useCollectionAnalyticsContext(analyticsContext, SduiComponentType.FilterPillsCarousel, #u25, #u25, sduiContext, nil)
    local v4 = {u25}
    local u41 = React.useMemo(
        function() -- Line: 156; upvalues: u25 (val), getOptionContextTag (upval)
            local v1 = {}

            for i, j in u25 do
                table.insert(
                    v1,
                    {
                        itemComponentType = "FilterPill",
                        id = j.filterId,
                        itemPosition = i,
                        filterId = j.filterId,
                        selectedOptionId = j.selectedOptionId or "",
                        selectedOptionContextTag = getOptionContextTag(j, j.selectedOptionId),
                    }
                )
            end

            return v1
        end,
        v4
    )
    local useCallback = React.useCallback
    local v5 = {sduiContext, u41, u35, a1.impressionEventName, a1.skipItemImpressionsLog}
    local v6 = useCallback(
        function(a1_2)
            -- Line: 173
            -- upvalues: reportUnifiedLoggingImpressions (upval), sduiContext (val), u41 (val), u35 (val), a1 (val)
            -- types: a1_2: table
            reportUnifiedLoggingImpressions(sduiContext, a1_2, u41, u35.current, nil, a1.impressionEventName, a1.skipItemImpressionsLog)
        end,
        v5
    )
    local useCallback_2 = React.useCallback
    local v7 = {a1.onFilterClick}
    v4 = useCallback_2(
        function(a1_2, a2, a3, a4, a5, a6, a7)
            -- Line: 194
            -- upvalues: a1 (val)
            -- types: a1_2: string, a2: string, a3: string, a4: string?, a5: string?, a6: string?, a7: boolean?
            if a1.onFilterClick then
                a1.onFilterClick(
                    nil,
                    nil,
                    {
                        buttonName = a1_2,
                        filterId = a2,
                        selectedOptionId = a3,
                        previousOptionId = a4,
                        selectedOptionContextTag = a5,
                        previousOptionContextTag = a6,
                        isActive = a7,
                    }
                )
            end
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {a1.onFilterApplied}
    v5 = useCallback_3(
        function(a1_2, a2) -- Line: 218; upvalues: u8 (val), Cryo (upval), a1 (val); types: a1_2: string, a2: string
            u8(function(a1_3) -- Line: 219; upvalues: Cryo (upval), a1_2 (val), a2 (val), a1 (upval)
                local v1 = Cryo.Dictionary.join(
                    a1_3,
                    {[a1_2] = a2}
                )

                if a1.onFilterApplied then
                    a1.onFilterApplied(
                        nil,
                        nil,
                        {filterSelections = v1}
                    )
                end

                return v1
            end)
        end,
        v8
    )
    local collectionPosition = if not u35.current then 0 else u35.current.collectionPosition

    if filterGroups and #filterGroups ~= 0 then
        local createElement = React.createElement
        local v9 = {
            tag = a1.tag,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            backgroundStyle = a1.backgroundStyle,
        }
        local v10 = {}
        local createElement_2 = React.createElement
        local v11 = {
            title = a1.title,
            filters = u25,
            sortIndex = collectionPosition,
            onFilterApplied = v5,
            containerRef = v2,
        }
        local routeName = sduiContext.routeName or sduiContext.appPage
        v11.pageContext = routeName
        v11.dataUpdatedTimestamp = sduiContext.dataUpdatedTimestamp
        v11.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
        v11.sendImpressions = v6
        v11.sendFilterClick = v4
        v10.Content = createElement_2(FilterPillCarousel, v11)

        return createElement(View, v9, v10)
    end

    return nil
end)