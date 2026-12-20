-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiPoolEntryHelpers
-- Decompile time: 33.99 ms

local HttpService = game:GetService("HttpService")
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiPoolStore = require(SduiCoreSystem.ClientBinding.SduiPoolStore)
require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)
require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)

local SduiListEntryRenderer = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryRenderer)
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local analyticsConstants = require(SduiCoreSystem.Analytics.analyticsConstants)
local FFlagSduiCollectionGridRevealRows = require(Parent.SharedFlags).FFlagSduiCollectionGridRevealRows
local FFlagSduiSkipFeedAnalyticsPosition = require(Parent.SharedFlags).FFlagSduiSkipFeedAnalyticsPosition
local FFlagSduiPerSectionPoolSizing = require(Parent.SharedFlags).FFlagSduiPerSectionPoolSizing
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui
local FFlagSduiSamePoolFeedItemSpacing = require(Parent.SharedFlags).FFlagSduiSamePoolFeedItemSpacing
local u66 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then nil else {}

local function getOneByTwoTileFlowId(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: u66 (val), HttpService (val)
    -- types: a3: table
    local native_ad_data = a3.native_ad_data
    local v1 = string.format("%s:%s:%s:%s", tostring(a1), tostring(a2), tostring(a3.universe_id or ""), if typeof(native_ad_data) ~= "string" then "" else native_ad_data)
    local v2 = u66[v1]

    if v2 == nil then
        u66[v1] = (HttpService:GenerateGUID(false):lower())
    end

    local v3 = if typeof(native_ad_data) ~= "string" then
        nil
    else
        if native_ad_data == "" then nil else native_ad_data
    local type = a4 and a4.type

    return v2, v3, if type ~= "universe" then if type ~= "ad_link" then nil else "AdLink" else "Game"
end

local u74 = if not FFlagSduiSkipFeedAnalyticsPosition then
    nil
else
    function(a1) -- Line: 105; upvalues: analyticsConstants (val)
        if typeof(a1) ~= "table" then
            return false
        end

        local kind = a1.kind and a1.kind.value
        local shared = kind and kind.shared
        local analytics_data = shared and shared.analytics_data
        local v1 = analytics_data and analytics_data[analyticsConstants.DoesNotAdvanceStartRow]
        local kind_2 = v1 and v1.kind

        if kind_2 ~= nil and kind_2.type == "literal" and kind_2.value == "true" then
            return true
        end

        return false
    end

local function normalizePoolData(a1)
    -- Line: 176
    -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (val), getOneByTwoTileFlowId (val)
    -- types: a1: table?
    if a1 ~= nil and next(a1) ~= nil then
        local alignmentType, colSpan, collection_item_size, kind, layout, rowSpan, v1, v2, v3, v4, v5, v6, v7, v8, v9,
            v10, v11, value
        local v12 = {}
        local v13 = nil
        local v14 = nil

        for i, j in a1, v13, v14 do
            v9 = {}
            v10 = {}
            v11 = false

            if typeof(j.items) == "table" then
                v1 = nil
                v2 = nil

                for k, n in j.items, v1, v2 do
                    if typeof(n) == "table" then
                        kind = n.kind
                        value = if typeof(kind) ~= "table" then nil else kind.value

                        if typeof(value) == "table" then
                            v9[k] = value
                        end

                        layout = n.layout

                        if typeof(layout) == "table" then
                            colSpan = layout.colSpan or layout.col_span
                            rowSpan = layout.rowSpan or layout.row_span
                            alignmentType = layout.alignmentType or layout.alignment_type
                            v3 = tonumber(layout.minRowPadding or layout.min_row_padding)

                            if colSpan ~= nil then
                                v4 = true

                                if colSpan == 1 then
                                    if rowSpan ~= nil then
                                        v4 = true

                                        if rowSpan == 1 then
                                            if alignmentType == nil then
                                                v4 = false

                                                if v3 ~= nil then
                                                    v4 = v3 > 0
                                                end
                                            else
                                                v4 = true

                                                if alignmentType == "" then
                                                    v4 = false

                                                    if v3 ~= nil then
                                                        v4 = v3 > 0
                                                    end
                                                end
                                            end
                                        end
                                    elseif alignmentType == nil then
                                        v4 = false

                                        if v3 ~= nil then
                                            v4 = v3 > 0
                                        end
                                    else
                                        v4 = true

                                        if alignmentType == "" then
                                            v4 = false

                                            if v3 ~= nil then
                                                v4 = v3 > 0
                                            end
                                        end
                                    end
                                end
                            elseif rowSpan ~= nil then
                                v4 = true

                                if rowSpan == 1 then
                                    if alignmentType == nil then
                                        v4 = false

                                        if v3 ~= nil then
                                            v4 = v3 > 0
                                        end
                                    else
                                        v4 = true

                                        if alignmentType == "" then
                                            v4 = false

                                            if v3 ~= nil then
                                                v4 = v3 > 0
                                            end
                                        end
                                    end
                                end
                            elseif alignmentType == nil then
                                v4 = false

                                if v3 ~= nil then
                                    v4 = v3 > 0
                                end
                            else
                                v4 = true

                                if alignmentType == "" then
                                    v4 = false

                                    if v3 ~= nil then
                                        v4 = v3 > 0
                                    end
                                end
                            end

                            if v4 then
                                v5 = {
                                    colSpan = colSpan,
                                    rowSpan = rowSpan,
                                    alignmentType = alignmentType,
                                    minRowPadding = v3,
                                }
                                v10[k] = v5
                                v11 = true

                                if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui
                                    and typeof(value) == "table"
                                    and (colSpan or 1) == 1
                                    and (rowSpan or 1) == 2 then
                                    v5, v6, v7 = getOneByTwoTileFlowId(i, k, value, kind)
                                    v8 = table.clone(value)
                                    v8.oneByTwoTileFlowId = v5

                                    if v6 ~= nil then
                                        v8.adId = v6
                                    end

                                    if v7 ~= nil then
                                        v8.contentType = v7
                                    end

                                    v9[k] = v8
                                end
                            end
                        end
                    end
                end
            end

            collection_item_size = j.collection_item_size
            v1 = if typeof(collection_item_size) ~= "string" then
                nil
            else
                if collection_item_size == "" then nil else collection_item_size
            v12[i] = {items = v9, layouts = if not v11 then nil else v10, collectionItemSize = v1}
        end

        return v12
    end

    return nil
end

local function poolSectionFromEntry(a1, a2)
    -- Line: 249
    -- upvalues: FFlagSduiPerSectionPoolSizing (val), FFlagSduiSamePoolFeedItemSpacing (val)
    -- upvalues: FFlagSduiSkipFeedAnalyticsPosition (val), u74 (val)
    -- types: a2: table?
    local v1
    local identifier = a1.identifier

    if typeof(identifier) ~= "string" then
        return nil
    end

    local pool_id = nil
    local max_visible_rows = nil
    local collection_item_size_2 = nil
    local v2 = nil
    local item = a1.item

    if typeof(item) == "table" then
        local value = item
        local input_data = value.input_data

        if input_data and input_data.kind and input_data.kind.value then
            value = input_data.kind.value
        end

        pool_id = value.pool_id
        max_visible_rows = value.max_visible_rows

        if FFlagSduiPerSectionPoolSizing then
            collection_item_size_2 = if typeof(value.collection_item_size) ~= "string" then
                nil
            else
                if value.collection_item_size == "" then nil else value.collection_item_size
        end

        if FFlagSduiSamePoolFeedItemSpacing then
            v2 = if value.continues_previous_section ~= true then nil else true
        end
    end

    local collectionItemSize = nil

    if FFlagSduiPerSectionPoolSizing and pool_id ~= nil and a2 ~= nil then
        v1 = a2[pool_id]

        if v1 ~= nil then
            collectionItemSize = v1.collectionItemSize
        end
    end

    v1 = if max_visible_rows ~= -1 then
        if typeof(max_visible_rows) ~= "number" then
            1
        else
            if not (max_visible_rows > 0) then 1 else max_visible_rows
    else
        if pool_id == nil then
            if typeof(max_visible_rows) ~= "number" then
                1
            else
                if not (max_visible_rows > 0) then 1 else max_visible_rows
        else
            -1
    local v3 = if not FFlagSduiSkipFeedAnalyticsPosition then nil else u74(a1.template)

    return {
        sectionId = identifier,
        poolId = pool_id,
        numberOfRows = v1,
        doesNotAdvanceStartRow = if not FFlagSduiSkipFeedAnalyticsPosition then nil else v3,
        entryCollectionItemSize = if not FFlagSduiPerSectionPoolSizing then nil else collection_item_size_2,
        templateCollectionItemSize = if not FFlagSduiPerSectionPoolSizing then nil else collectionItemSize,
        continuesPreviousSection = if not FFlagSduiSamePoolFeedItemSpacing then nil else v2,
    }
end

local function applyPoolEntryConfigs(a1, a2)
    -- Line: 330
    -- upvalues: FFlagSduiPerSectionPoolSizing (val)
    -- types: a1: table, a2: table?
    if not FFlagSduiPerSectionPoolSizing and a2 ~= nil then
        local v1

        for i, j in a2 do
            v1 = a1[i]

            if v1 ~= nil and v1.collectionItemSize == nil and j.collectionItemSize ~= nil then
                v1.collectionItemSize = j.collectionItemSize
            end
        end
    end
end

local function ingestPoolSections(a1, a2, a3, a4)
    -- Line: 348
    -- upvalues: SduiPoolStore (val), normalizePoolData (val), applyPoolEntryConfigs (val)
    -- types: a1: table, a2: table?, a4: table?
    local configKey = a3.configKey

    if configKey ~= nil and #a1 ~= 0 then
        local v1 = SduiPoolStore.getSduiPoolStore(configKey)
        v1.setSections(a1)

        local v2 = if a2 == nil then nil else normalizePoolData(a2)

        if v2 ~= nil then
            applyPoolEntryConfigs(v2, a4)
            v1.setPools(v2)
        end

        return v1
    end

    return nil
end

return {
    resolvePoolDataGetter = function(a1, a2, a3, a4) -- Line: 121; upvalues: SduiPropUtils (val); types: a1: string?
        if a1 ~= nil and a1 ~= "" then
            local u10 = SduiPropUtils.generateDynamicBindingPropValue(a1, a2, a3, a4)
            return function(a1) -- Line: 136; upvalues: u10 (val)
                return u10(a1).data
            end
        end

        return nil
    end,
    buildPoolEntryConfigs = function(a1) -- Line: 147
        local collection_item_size, v1

        if typeof(a1) ~= "table" then
            return nil
        end

        local entries = a1.entries

        if typeof(entries) ~= "table" then
            return nil
        end

        local v2 = {}
        local v3 = false
        local v4 = nil
        local v5 = nil

        for i, j in entries, v4, v5 do
            if typeof(i) == "string" and typeof(j) == "table" then
                collection_item_size = j.collection_item_size
                v1 = if typeof(collection_item_size) ~= "string" then
                    nil
                else
                    if collection_item_size == "" then nil else collection_item_size

                if v1 ~= nil then
                    v2[i] = {collectionItemSize = v1}
                    v3 = true
                end
            end
        end

        if v3 then
            return v2
        end

        return nil
    end,
    applyPoolEntryConfigs = applyPoolEntryConfigs,
    normalizePoolData = normalizePoolData,
    getOneByTwoTileFlowIdsFromPools = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
        nil
    else
        function(a1) -- Line: 56; upvalues: getOneByTwoTileFlowId (val); types: a1: table?
            local alignment_type, col_span, items, kind, layout, row_span, v1, v2, v3, v4, v5, v6, value
            local v7 = {}

            if a1 == nil then
                return v7
            end

            local v8 = nil
            local v9 = nil

            for i, j in a1, v8, v9 do
                if typeof(j) == "table" then
                    items = j.items or {}
                    v5 = nil
                    v6 = nil

                    for k, n in items, v5, v6 do
                        if typeof(n) == "table" then
                            kind = n.kind
                            value = kind and kind.value
                            layout = n.layout

                            if typeof(value) == "table" and typeof(layout) == "table" then
                                col_span = layout.col_span or layout.colSpan or 1

                                if col_span == 1 then
                                    row_span = layout.row_span or layout.rowSpan or 1

                                    if row_span == 2 then
                                        v1, v2, v3 = getOneByTwoTileFlowId(i, k, value, kind)
                                        v4 = {oneByTwoTileFlowId = v1, contentType = v3, adId = v2}
                                        alignment_type = layout.alignment_type or layout.alignmentType
                                        v4.alignmentType = alignment_type

                                        table.insert(v7, v4)
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return v7
        end,
    poolSectionFromEntry = poolSectionFromEntry,
    computePoolSections = function(a1, a2)
        -- Line: 305
        -- upvalues: poolSectionFromEntry (val), FFlagSduiPerSectionPoolSizing (val)
        -- types: a1: table, a2: table?
        local v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = poolSectionFromEntry(j, if not FFlagSduiPerSectionPoolSizing then nil else a2)

            if v1 ~= nil then
                table.insert(v2, v1)
            end
        end

        return v2
    end,
    sectionsHaveMultiRow = function(a1) -- Line: 318; types: a1: table
        for i, j in a1 do
            if j.numberOfRows ~= 1 then
                return true
            end
        end

        return false
    end,
    ingestPoolSections = ingestPoolSections,
    createPoolEntryFns = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 373
        -- upvalues: ingestPoolSections (val), FFlagSduiSamePoolFeedItemSpacing (val)
        -- upvalues: FFlagSduiCollectionGridRevealRows (val), SduiListEntryRenderer (val)
        -- types: a1: table, a6: table?, a7: table?
        local u12 = ingestPoolSections(a1, a6, a4, a7)
        local v1 = nil
        local v2 = nil

        if u12 ~= nil then
            local u15 = {}

            for i, j in a1 do
                if j.poolId ~= nil then
                    u15[j.sectionId] = true
                end
            end

            local u26 = {}

            if FFlagSduiSamePoolFeedItemSpacing then
                for k, n in a1 do
                    if n.continuesPreviousSection then
                        u26[n.sectionId] = true
                    end
                end
            end

            function v1(a1) -- Line: 404; upvalues: u15 (val), u12 (val)
                local identifier = a1.identifier

                if typeof(identifier) == "string" and u15[identifier] then
                    return {_section = {cells = u12.getSectionCells(identifier)}}
                end

                return nil
            end

            function v2(a1, a2)
                -- Line: 416
                -- upvalues: u12 (val), FFlagSduiCollectionGridRevealRows (upval)
                -- upvalues: FFlagSduiSamePoolFeedItemSpacing (upval), u26 (val)
                local identifier = a1.identifier

                if typeof(identifier) ~= "string" then
                    return nil
                end

                return {
                    _requiresDataBinding = true,
                    startRowGetter = u12.getSectionStartRow(identifier),
                    numberOfRowsGetter = u12.getSectionRowCount(identifier),
                    setDisplayedRowCount = if not FFlagSduiCollectionGridRevealRows then
                        nil
                    else
                        function(a1) -- Line: 425; upvalues: u12 (upval), identifier (val); types: a1: number?
                            u12.setSectionDisplayedRowCount(identifier, a1)
                        end,
                    continuesPreviousSection = if not FFlagSduiSamePoolFeedItemSpacing then nil else u26[identifier],
                }
            end
        end

        return {
            inputSlicer = SduiListEntryRenderer.createInputSlicer(a2, a3, a4, a5, v1),
            entryConfigExtrasFn = v2,
        }
    end,
}