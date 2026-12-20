-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiPoolStore
-- Decompile time: 59.34 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Signals = require(Parent.Signals)
local CollectionViews = require(Parent.CollectionViews)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)

require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)

local SduiPoolStoreLayout = require(SduiCoreSystem.ClientBinding.SduiPoolStoreLayout)
local getMainCollectionLayoutStore = CollectionViews.getMainCollectionLayoutStore
local processOneGrid = CollectionViews.processOneGrid
local makePoolGetSpanConfig = SduiPoolStoreLayout.makePoolGetSpanConfig
local layoutToCells = SduiPoolStoreLayout.layoutToCells
local cellsEqual = SduiPoolStoreLayout.cellsEqual
local EMPTY_CELLS = SduiPoolStoreLayout.EMPTY_CELLS
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagSduiCollectionGridRevealRows = require(Parent.SharedFlags).FFlagSduiCollectionGridRevealRows
local FFlagSduiSkipFeedAnalyticsPosition = require(Parent.SharedFlags).FFlagSduiSkipFeedAnalyticsPosition
local FFlagSduiPerSectionPoolSizing = require(Parent.SharedFlags).FFlagSduiPerSectionPoolSizing
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui
local u57 = table.freeze({})

local function logSkipped(a1, a2, a3)
    -- Line: 85
    -- upvalues: SduiLogger (val), SduiErrors (val), SduiParseHelpers (val)
    -- types: a3: string
    local onSkipped = a2

    if onSkipped then
        onSkipped = a2.onSkipped
    end

    local oneByTwoTileFlowId = a1

    if oneByTwoTileFlowId then
        oneByTwoTileFlowId = a1.oneByTwoTileFlowId
    end

    if onSkipped and a1 and typeof(oneByTwoTileFlowId) == "string" then
        local success, err = pcall(function()
            -- Line: 89
            -- upvalues: onSkipped (val), oneByTwoTileFlowId (val), a1 (val)
            onSkipped({
                componentType = "OneByTwoTile",
                isSdui = true,
                oneByTwoTileFlowId = oneByTwoTileFlowId,
                contentType = a1.contentType,
                adId = a1.adId,
            })
            return nil
        end)

        if not success then
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.CodeError,
                {
                    name = "OneByTwoTileSkipped",
                    message = SduiParseHelpers.stringifyValue(err),
                },
                a3
            )
        end
    end
end

local function sectionConfigsEqual(a1, a2)
    -- Line: 108
    -- upvalues: FFlagSduiSkipFeedAnalyticsPosition (val), FFlagSduiPerSectionPoolSizing (val)
    -- types: a1: table?, a2: table?
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.poolId == a2.poolId then
            v1 = false

            if a1.numberOfRows == a2.numberOfRows then
                v1 = if not FFlagSduiSkipFeedAnalyticsPosition then
                    true
                else
                    a1.doesNotAdvanceStartRow == a2.doesNotAdvanceStartRow

                if v1 then
                    v1 = if not FFlagSduiPerSectionPoolSizing then
                        true
                    else
                        a1.entryCollectionItemSize == a2.entryCollectionItemSize

                    if v1 then
                        v1 = if not FFlagSduiPerSectionPoolSizing then
                            true
                        else
                            a1.templateCollectionItemSize == a2.templateCollectionItemSize

                        if v1 then
                            v1 = false

                            if a1.prevSectionInPoolId == a2.prevSectionInPoolId then
                                v1 = a1.prevSectionId == a2.prevSectionId
                            end
                        end
                    end
                end
            end
        end

        return v1
    end

    return false
end

local function getSectionCollectionItemSize(a1, a2, a3) -- Line: 128; types: a3: table
    local collectionItemSize = a2.collectionItemSize

    if typeof(collectionItemSize) == "string" and a1.getItemsPerRow[collectionItemSize] ~= nil then
        return collectionItemSize
    end

    local entryCollectionItemSize = a3.entryCollectionItemSize

    if typeof(entryCollectionItemSize) == "string"
        and a1.getItemsPerRow[entryCollectionItemSize] ~= nil then
        return entryCollectionItemSize
    end

    local templateCollectionItemSize = a3.templateCollectionItemSize

    if typeof(templateCollectionItemSize) == "string"
        and a1.getItemsPerRow[templateCollectionItemSize] ~= nil then
        return templateCollectionItemSize
    end

    return "Medium"
end

local function createSduiPoolStore(a1)
    -- Line: 160
    -- upvalues: FFlagSduiCollectionGridRevealRows (val), Signals (val), sectionConfigsEqual (val)
    -- upvalues: getMainCollectionLayoutStore (val), FFlagSduiPerSectionPoolSizing (val), u57 (val), EMPTY_CELLS (val)
    -- upvalues: makePoolGetSpanConfig (val), processOneGrid (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: layoutToCells (val), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), SduiParseHelpers (val), logSkipped (val), FFlagSduiSkipFeedAnalyticsPosition (val)
    -- upvalues: cellsEqual (val)
    -- types: a1: string?
    local u31, u49
    local u1 = {}
    local u2 = {}
    local u5 = if not FFlagSduiCollectionGridRevealRows then nil else {}
    local u6 = {}
    local u7 = {}
    local u10 = if not FFlagSduiCollectionGridRevealRows then nil else {}
    local u11 = {}
    local u12 = {}
    local u16, u17 = Signals.createSignal(nil)
    local u18 = nil

    local function getOrCreatePoolSignal(a1) -- Line: 181; upvalues: u1 (val), Signals (upval); types: a1: string
        local v1 = u1[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            u1[a1] = {get = v2, set = v3}
        end

        return v1
    end

    local function getOrCreateSectionConfigSignal(a1)
        -- Line: 191
        -- upvalues: u2 (val), Signals (upval), sectionConfigsEqual (upval)
        -- types: a1: string
        local v1 = u2[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
            u2[a1] = {get = v2, set = v3}
        end

        return v1
    end

    local u27 = nil

    if FFlagSduiCollectionGridRevealRows then
        function u27(a1) -- Line: 203; upvalues: u5 (val), Signals (upval); types: a1: string
            local v1 = u5[a1]

            if v1 == nil then
                local v2, v3 = Signals.createSignal(nil)
                u5[a1] = {get = v2, set = v3}
            end

            return v1
        end
    end

    function u31(a1_2)
        -- Line: 217
        -- upvalues: u6 (val), Signals (upval), u2 (val), sectionConfigsEqual (upval), u1 (val), u16 (val)
        -- upvalues: getMainCollectionLayoutStore (upval), FFlagSduiPerSectionPoolSizing (upval), u57 (upval), u31 (ref)
        -- upvalues: EMPTY_CELLS (upval), makePoolGetSpanConfig (upval), processOneGrid (upval)
        -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), layoutToCells (upval)
        -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval), u18 (ref), SduiLogger (upval)
        -- upvalues: SduiErrors (upval), SduiParseHelpers (upval), a1 (val), logSkipped (upval)
        -- types: a1_2: string
        local v1 = u6[a1_2]

        if v1 ~= nil then
            return v1
        end

        local v2 = Signals.createComputed(function(a1_3)
            -- Line: 222
            -- upvalues: a1_2 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u1 (upval), u16 (upval)
            -- upvalues: getMainCollectionLayoutStore (upval), FFlagSduiPerSectionPoolSizing (upval), u57 (upval)
            -- upvalues: u31 (upval), EMPTY_CELLS (upval), makePoolGetSpanConfig (upval), processOneGrid (upval)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), layoutToCells (upval)
            -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval), u18 (upval), SduiLogger (upval)
            -- upvalues: SduiErrors (upval), SduiParseHelpers (upval), a1 (upval), logSkipped (upval)
            local v1, v2
            local v3 = u2[a1_2]

            if v3 == nil then
                v1, v2 = Signals.createSignal(nil, sectionConfigsEqual)
                u2[a1_2] = {get = v1, set = v2}
            end

            v3 = v3.get(a1_3)

            if v3 ~= nil and v3.poolId ~= nil then
                local poolId = v3.poolId
                local v4 = u1[poolId]

                if v4 == nil then
                    local v5
                    v2, v5 = Signals.createSignal(nil)
                    u1[poolId] = {get = v2, set = v5}
                end

                v4 = v4.get(a1_3)

                if v4 ~= nil and #v4.items ~= 0 then
                    local collectionItemSize_3, v6, v7, v8, v9, v10, v11, v12
                    v1 = u16(a1_3) or getMainCollectionLayoutStore(a1_3)

                    if not FFlagSduiPerSectionPoolSizing then
                        collectionItemSize_3 = if typeof(v4.collectionItemSize) ~= "string" then
                            "Medium"
                        else
                            if v1.getItemsPerRow[v4.collectionItemSize] == nil then
                                "Medium"
                            else
                                v4.collectionItemSize
                    else
                        local collectionItemSize = v4.collectionItemSize

                        if typeof(collectionItemSize) ~= "string"
                            or v1.getItemsPerRow[collectionItemSize] == nil then
                            local entryCollectionItemSize = v3.entryCollectionItemSize

                            if typeof(entryCollectionItemSize) ~= "string"
                                or v1.getItemsPerRow[entryCollectionItemSize] == nil then
                                local templateCollectionItemSize = v3.templateCollectionItemSize
                                collectionItemSize_3 = if typeof(templateCollectionItemSize) ~= "string" then
                                    "Medium"
                                else
                                    if v1.getItemsPerRow[templateCollectionItemSize] == nil then
                                        "Medium"
                                    else
                                        templateCollectionItemSize
                            else
                                collectionItemSize_3 = entryCollectionItemSize
                            end
                        else
                            collectionItemSize_3 = collectionItemSize
                        end
                    end

                    local u96 = v1.getItemsPerRow[collectionItemSize_3](a1_3)

                    if u96 <= 0 then
                        return nil
                    end

                    local nextStartIndex = 1
                    local pendingSpanTiles = u57

                    if v3.prevSectionInPoolId ~= nil then
                        local v13 = u31(v3.prevSectionInPoolId)(a1_3)

                        if v13 == nil then
                            return nil
                        end

                        nextStartIndex = v13.nextStartIndex
                        pendingSpanTiles = v13.pendingSpanTiles
                    end

                    local numberOfRows = v3.numberOfRows

                    if numberOfRows <= 0 then
                        numberOfRows = (1 / 0)
                    end

                    if v4.layouts == nil and #pendingSpanTiles == 0 then
                        v12 = math.max(0, #v4.items - nextStartIndex + 1)
                        v6 = math.min(if numberOfRows ~= (1 / 0) then numberOfRows * u96 else v12, v12)

                        if v6 == 0 then
                            return {
                                actualRowCount = 0,
                                cells = EMPTY_CELLS,
                                nextStartIndex = nextStartIndex,
                                pendingSpanTiles = u57,
                            }
                        end

                        v7 = math.ceil(v6 / u96)
                        local v14 = {}
                        v8 = v6 - 1

                        for i = 0, v8 do
                            v10 = nextStartIndex + i
                            v11 = i + 1
                            v14[v11] = {item = v4.items[v10], realIndex = v10}
                        end

                        v9 = v6 + 1
                        v8 = v7 * u96

                        for j = v9, v8 do
                            v14[j] = {}
                        end

                        return {
                            cells = v14,
                            actualRowCount = v7,
                            nextStartIndex = nextStartIndex + v6,
                            pendingSpanTiles = u57,
                        }
                    end

                    v12 = if v4.layouts == nil then nil else makePoolGetSpanConfig(v4.layouts)
                    local v15 = processOneGrid(v4.items, nextStartIndex, pendingSpanTiles, u96, numberOfRows, v12, not FFlagLuaAppEnableNxMRoduxApportioning)
                    v6, v7 = layoutToCells(v15.layout, u96, v4.items, v4.layouts)

                    if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
                        local err, success, v16
                        local onPlaced = u18

                        if onPlaced then
                            onPlaced = u18.onPlaced
                        end

                        local v17 = nil
                        v9 = nil

                        for k, n in v6, v17, v9 do
                            local item = n.item
                            local oneByTwoTileFlowId = item

                            if oneByTwoTileFlowId then
                                oneByTwoTileFlowId = item.oneByTwoTileFlowId
                            end

                            if onPlaced and item and typeof(oneByTwoTileFlowId) == "string" then
                                success, err = pcall(function()
                                    -- Line: 314
                                    -- upvalues: onPlaced (val), oneByTwoTileFlowId (val), item (val), k (val)
                                    -- upvalues: u96 (val)
                                    onPlaced({
                                        componentType = "OneByTwoTile",
                                        isSdui = true,
                                        oneByTwoTileFlowId = oneByTwoTileFlowId,
                                        contentType = item.contentType,
                                        adId = item.adId,
                                        gridRow = math.ceil(k / u96),
                                        gridCol = (k - 1) % u96 + 1,
                                    })
                                    return nil
                                end)

                                if not success then
                                    SduiLogger.reportError(
                                        SduiErrors.SduiErrorType.CodeError,
                                        {
                                            name = "OneByTwoTilePlaced",
                                            message = SduiParseHelpers.stringifyValue(err),
                                        },
                                        a1
                                    )
                                end
                            end
                        end

                        v8 = false
                        v17 = u2
                        v9 = nil
                        v10 = nil

                        for m, i5 in v17, v9, v10 do
                            if m ~= a1_2 then
                                v16 = i5.get(false)

                                if v16 and v16.prevSectionInPoolId == a1_2 then
                                    v8 = true
                                    break
                                end
                            end
                        end

                        if not v8 then
                            local item_2, oneByTwoTileFlowId_2, oneByTwoTileFlowId_3, v18

                            for i6, i7 in v15.pendingSpanTiles do
                                logSkipped(v4.items[i7.index], u18, a1)
                            end

                            v17 = {}
                            v10 = nil
                            v11 = nil

                            for i8, i9 in v6, v10, v11 do
                                item_2 = i9.item
                                oneByTwoTileFlowId_3 = item_2 and item_2.oneByTwoTileFlowId

                                if typeof(oneByTwoTileFlowId_3) == "string" then
                                    v17[oneByTwoTileFlowId_3] = true
                                end
                            end

                            local nextStartIndex_2 = v15.nextStartIndex
                            v9 = #v4.items

                            for i10 = nextStartIndex_2, v9 do
                                v18 = v4.items[i10]
                                oneByTwoTileFlowId_2 = v18 and v18.oneByTwoTileFlowId

                                if typeof(oneByTwoTileFlowId_2) == "string"
                                    and not v17[oneByTwoTileFlowId_2] then
                                    logSkipped(v18, u18, a1)
                                end
                            end
                        end
                    end

                    return {
                        cells = v6,
                        actualRowCount = v7,
                        nextStartIndex = v15.nextStartIndex,
                        pendingSpanTiles = v15.pendingSpanTiles,
                    }
                end

                return nil
            end

            return nil
        end)
        u6[a1_2] = v2

        return v2
    end

    local function getDisplayedRowCountComputed(a1)
        -- Line: 400
        -- upvalues: u10 (val), Signals (upval), u7 (val), u2 (val), sectionConfigsEqual (upval), u31 (ref), u27 (ref)
        -- types: a1: string
        local v1 = u10[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = Signals.createComputed(function(a1_2)
            -- Line: 405
            -- upvalues: a1 (val), u7 (upval), Signals (upval), u2 (upval), sectionConfigsEqual (upval), u31 (upval)
            -- upvalues: u27 (upval)
            local v1
            local u1 = a1
            local v2 = u7[u1]

            if v2 == nil then
                local v3 = Signals.createComputed(function(a1)
                    -- Line: 385
                    -- upvalues: u1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u31 (upval)
                    local v1 = u2[u1]

                    if v1 == nil then
                        local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                        u2[u1] = {get = v2, set = v3}
                    end

                    v1 = v1.get(a1)

                    if v1 == nil then
                        return 0
                    end

                    if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                        local v4 = u31(u1)(a1)

                        if v4 ~= nil then
                            return v4.actualRowCount
                        end

                        return 0
                    end

                    return v1.numberOfRows
                end)
                u7[u1] = v3
                v1 = v3
            else
                v1 = v2
            end

            v1 = v1(a1_2)
            local v4 = u27(a1).get(a1_2)

            if v4 == nil then
                return v1
            end

            return (math.min(math.max(math.floor(v4), 0), v1))
        end)
        u10[a1] = v2

        return v2
    end

    function u49(a1)
        -- Line: 421
        -- upvalues: u11 (val), Signals (upval), u2 (val), sectionConfigsEqual (upval), u49 (ref)
        -- upvalues: FFlagSduiSkipFeedAnalyticsPosition (upval), FFlagSduiCollectionGridRevealRows (upval), u10 (val)
        -- upvalues: u7 (val), u31 (ref), u27 (ref)
        -- types: a1: string
        local v1 = u11[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = Signals.createComputed(function(a1_2)
            -- Line: 426
            -- upvalues: a1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u49 (upval)
            -- upvalues: FFlagSduiSkipFeedAnalyticsPosition (upval), FFlagSduiCollectionGridRevealRows (upval)
            -- upvalues: u10 (upval), u7 (upval), u31 (upval), u27 (upval)
            local v1, v2
            local v3 = u2[a1]

            if v3 == nil then
                v1, v2 = Signals.createSignal(nil, sectionConfigsEqual)
                u2[a1] = {get = v1, set = v2}
            end

            v3 = v3.get(a1_2)

            if v3 ~= nil and v3.prevSectionId ~= nil then
                local prevSectionId, prevSectionId_2, v4, v5
                local v6 = u49(v3.prevSectionId)(a1_2)

                if not FFlagSduiSkipFeedAnalyticsPosition then
                    v1 = nil
                else
                    local prevSectionId_3 = v3.prevSectionId
                    v1 = u2[prevSectionId_3]

                    if v1 == nil then
                        local v7
                        v7, v4 = Signals.createSignal(nil, sectionConfigsEqual)
                        u2[prevSectionId_3] = {get = v7, set = v4}
                    end

                    v1 = v1.get(a1_2)
                end

                if not FFlagSduiSkipFeedAnalyticsPosition or v1 == nil then
                    if not FFlagSduiCollectionGridRevealRows then
                        prevSectionId_2 = v3.prevSectionId
                        v4 = u7[prevSectionId_2]

                        if v4 == nil then
                            v5 = Signals.createComputed(function(a1)
                                -- Line: 385
                                -- upvalues: prevSectionId_2 (val), u2 (upval), Signals (upval)
                                -- upvalues: sectionConfigsEqual (upval), u31 (upval)
                                local v1 = u2[prevSectionId_2]

                                if v1 == nil then
                                    local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                                    u2[prevSectionId_2] = {get = v2, set = v3}
                                end

                                v1 = v1.get(a1)

                                if v1 == nil then
                                    return 0
                                end

                                if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                                    local v4 = u31(prevSectionId_2)(a1)

                                    if v4 ~= nil then
                                        return v4.actualRowCount
                                    end

                                    return 0
                                end

                                return v1.numberOfRows
                            end)
                            u7[prevSectionId_2] = v5
                            v2 = v5
                        else
                            v2 = v4
                        end
                    else
                        prevSectionId = v3.prevSectionId
                        v4 = u10[prevSectionId]

                        if v4 == nil then
                            v5 = Signals.createComputed(function(a1)
                                -- Line: 405
                                -- upvalues: prevSectionId (val), u7 (upval), Signals (upval), u2 (upval)
                                -- upvalues: sectionConfigsEqual (upval), u31 (upval), u27 (upval)
                                local v1
                                local u1 = prevSectionId
                                local v2 = u7[u1]

                                if v2 == nil then
                                    local v3 = Signals.createComputed(function(a1)
                                        -- Line: 385
                                        -- upvalues: u1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval)
                                        -- upvalues: u31 (upval)
                                        local v1 = u2[u1]

                                        if v1 == nil then
                                            local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                                            u2[u1] = {get = v2, set = v3}
                                        end

                                        v1 = v1.get(a1)

                                        if v1 == nil then
                                            return 0
                                        end

                                        if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                                            local v4 = u31(u1)(a1)

                                            if v4 ~= nil then
                                                return v4.actualRowCount
                                            end

                                            return 0
                                        end

                                        return v1.numberOfRows
                                    end)
                                    u7[u1] = v3
                                    v1 = v3
                                else
                                    v1 = v2
                                end

                                v1 = v1(a1)
                                local v4 = u27(prevSectionId).get(a1)

                                if v4 == nil then
                                    return v1
                                end

                                return (math.min(math.max(math.floor(v4), 0), v1))
                            end)
                            u10[prevSectionId] = v5
                            v2 = v5
                        else
                            v2 = v4
                        end
                    end

                    v2 = v2(a1_2)
                elseif v1.doesNotAdvanceStartRow then
                    v2 = 0
                else
                    if not FFlagSduiCollectionGridRevealRows then
                        prevSectionId_2 = v3.prevSectionId
                        v4 = u7[prevSectionId_2]

                        if v4 == nil then
                            v5 = Signals.createComputed(function(a1)
                                -- Line: 385
                                -- upvalues: prevSectionId_2 (val), u2 (upval), Signals (upval)
                                -- upvalues: sectionConfigsEqual (upval), u31 (upval)
                                local v1 = u2[prevSectionId_2]

                                if v1 == nil then
                                    local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                                    u2[prevSectionId_2] = {get = v2, set = v3}
                                end

                                v1 = v1.get(a1)

                                if v1 == nil then
                                    return 0
                                end

                                if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                                    local v4 = u31(prevSectionId_2)(a1)

                                    if v4 ~= nil then
                                        return v4.actualRowCount
                                    end

                                    return 0
                                end

                                return v1.numberOfRows
                            end)
                            u7[prevSectionId_2] = v5
                            v2 = v5
                        else
                            v2 = v4
                        end
                    else
                        prevSectionId = v3.prevSectionId
                        v4 = u10[prevSectionId]

                        if v4 == nil then
                            v5 = Signals.createComputed(function(a1)
                                -- Line: 405
                                -- upvalues: prevSectionId (val), u7 (upval), Signals (upval), u2 (upval)
                                -- upvalues: sectionConfigsEqual (upval), u31 (upval), u27 (upval)
                                local v1
                                local u1 = prevSectionId
                                local v2 = u7[u1]

                                if v2 == nil then
                                    local v3 = Signals.createComputed(function(a1)
                                        -- Line: 385
                                        -- upvalues: u1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval)
                                        -- upvalues: u31 (upval)
                                        local v1 = u2[u1]

                                        if v1 == nil then
                                            local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                                            u2[u1] = {get = v2, set = v3}
                                        end

                                        v1 = v1.get(a1)

                                        if v1 == nil then
                                            return 0
                                        end

                                        if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                                            local v4 = u31(u1)(a1)

                                            if v4 ~= nil then
                                                return v4.actualRowCount
                                            end

                                            return 0
                                        end

                                        return v1.numberOfRows
                                    end)
                                    u7[u1] = v3
                                    v1 = v3
                                else
                                    v1 = v2
                                end

                                v1 = v1(a1)
                                local v4 = u27(prevSectionId).get(a1)

                                if v4 == nil then
                                    return v1
                                end

                                return (math.min(math.max(math.floor(v4), 0), v1))
                            end)
                            u10[prevSectionId] = v5
                            v2 = v5
                        else
                            v2 = v4
                        end
                    end

                    v2 = v2(a1_2)
                end

                return v6 + v2
            end

            return 1
        end)
        u11[a1] = v2

        return v2
    end

    return {
        getSectionInfo = function(a1)
            -- Line: 469
            -- upvalues: Signals (upval), u2 (val), sectionConfigsEqual (upval), u12 (val), u31 (ref)
            -- upvalues: EMPTY_CELLS (upval), cellsEqual (upval), u49 (ref), u7 (val)
            -- types: a1: string
            return Signals.createComputed(function(a1_2)
                -- Line: 470
                -- upvalues: a1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u12 (upval)
                -- upvalues: u31 (upval), EMPTY_CELLS (upval), cellsEqual (upval), u49 (upval), u7 (upval)
                local v1, v2
                local v3 = u2[a1]

                if v3 == nil then
                    local v4
                    v1, v4 = Signals.createSignal(nil, sectionConfigsEqual)
                    u2[a1] = {get = v1, set = v4}
                end

                if v3.get(a1_2) == nil then
                    return nil
                end

                local v5 = {}
                local u20 = a1
                local v6 = u12[u20]

                if v6 == nil then
                    v2 = Signals.createComputed(
                        function(a1) -- Line: 457; upvalues: u31 (upval), u20 (val), EMPTY_CELLS (upval)
                            local v1 = u31(u20)(a1)

                            if v1 ~= nil then
                                return v1.cells
                            end

                            return EMPTY_CELLS
                        end,
                        cellsEqual
                    )
                    u12[u20] = v2
                    v1 = v2
                else
                    v1 = v6
                end

                v5.cells = v1(a1_2)
                v5.startRow = u49(a1)(a1_2)
                local u41 = a1
                v6 = u7[u41]

                if v6 == nil then
                    v2 = Signals.createComputed(function(a1)
                        -- Line: 385
                        -- upvalues: u41 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u31 (upval)
                        local v1 = u2[u41]

                        if v1 == nil then
                            local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                            u2[u41] = {get = v2, set = v3}
                        end

                        v1 = v1.get(a1)

                        if v1 == nil then
                            return 0
                        end

                        if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                            local v4 = u31(u41)(a1)

                            if v4 ~= nil then
                                return v4.actualRowCount
                            end

                            return 0
                        end

                        return v1.numberOfRows
                    end)
                    u7[u41] = v2
                    v1 = v2
                else
                    v1 = v6
                end

                v5.actualRowCount = v1(a1_2)

                return v5
            end)
        end,
        getSectionStartRow = u49,
        getSectionRowCount = function(a1)
            -- Line: 380
            -- upvalues: u7 (val), Signals (upval), u2 (val), sectionConfigsEqual (upval), u31 (ref)
            -- types: a1: string
            local v1 = u7[a1]

            if v1 ~= nil then
                return v1
            end

            local v2 = Signals.createComputed(function(a1_2)
                -- Line: 385
                -- upvalues: a1 (val), u2 (upval), Signals (upval), sectionConfigsEqual (upval), u31 (upval)
                local v1 = u2[a1]

                if v1 == nil then
                    local v2, v3 = Signals.createSignal(nil, sectionConfigsEqual)
                    u2[a1] = {get = v2, set = v3}
                end

                v1 = v1.get(a1_2)

                if v1 == nil then
                    return 0
                end

                if v1.poolId ~= nil and not (0 < v1.numberOfRows) then
                    local v4 = u31(a1)(a1_2)

                    if v4 ~= nil then
                        return v4.actualRowCount
                    end

                    return 0
                end

                return v1.numberOfRows
            end)
            u7[a1] = v2

            return v2
        end,
        getSectionCells = function(a1)
            -- Line: 452
            -- upvalues: u12 (val), Signals (upval), u31 (ref), EMPTY_CELLS (upval), cellsEqual (upval)
            -- types: a1: string
            local v1 = u12[a1]

            if v1 ~= nil then
                return v1
            end

            local v2 = Signals.createComputed(
                function(a1_2) -- Line: 457; upvalues: u31 (upval), a1 (val), EMPTY_CELLS (upval)
                    local v1 = u31(a1)(a1_2)

                    if v1 ~= nil then
                        return v1.cells
                    end

                    return EMPTY_CELLS
                end,
                cellsEqual
            )
            u12[a1] = v2

            return v2
        end,
        setSectionDisplayedRowCount = if not FFlagSduiCollectionGridRevealRows then
            nil
        else
            function(a1, a2) -- Line: 527; upvalues: u27 (ref); types: a1: string, a2: number?
                u27(a1).set(a2)
            end,
        setPools = function(a1) -- Line: 487; upvalues: u1 (val), Signals (upval); types: a1: table
            local v1, v2, v3
            local v4 = nil
            local v5 = nil

            for i, j in a1, v4, v5 do
                v1 = u1[i]

                if v1 == nil then
                    v2, v3 = Signals.createSignal(nil)
                    u1[i] = {get = v2, set = v3}
                end

                v1.set(j)
            end
        end,
        setSections = function(a1)
            -- Line: 494
            -- upvalues: u2 (val), Signals (upval), sectionConfigsEqual (upval)
            -- upvalues: FFlagSduiSkipFeedAnalyticsPosition (upval)
            -- types: a1: table
            local poolId, sectionId, v1, v2, v3, v4
            local v5 = {}
            local v6 = nil
            local v7 = nil
            local v8 = nil

            for i, j in a1, v7, v8 do
                sectionId = j.sectionId
                poolId = j.poolId
                v1 = nil

                if poolId ~= nil then
                    v1 = v5[poolId]
                    v5[poolId] = sectionId
                end

                v2 = u2[sectionId]

                if v2 == nil then
                    v3, v4 = Signals.createSignal(nil, sectionConfigsEqual)
                    u2[sectionId] = {get = v3, set = v4}
                end

                v2.set({
                    poolId = poolId,
                    numberOfRows = j.numberOfRows,
                    doesNotAdvanceStartRow = if not FFlagSduiSkipFeedAnalyticsPosition then nil else j.doesNotAdvanceStartRow,
                    entryCollectionItemSize = j.entryCollectionItemSize,
                    templateCollectionItemSize = j.templateCollectionItemSize,
                    prevSectionInPoolId = v1,
                    prevSectionId = v6,
                })

                v6 = sectionId
            end
        end,
        setLayoutStore = function(a1) -- Line: 533; upvalues: u17 (val)
            u17(a1)
        end,
        setOneByTwoTileFunnelListener = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
            nil
        else
            function(a1) -- Line: 537; upvalues: u18 (ref)
                u18 = a1
            end,
    }
end

local u65 = setmetatable(
    {},
    {__mode = "v"}
)

return {
    getSduiPoolStore = function(a1)
        -- Line: 547
        -- upvalues: u65 (val), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (val), createSduiPoolStore (val)
        -- types: a1: string
        local v1
        local v2 = u65[a1]

        if v2 ~= nil then
            return v2
        end

        u65[a1] = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
            createSduiPoolStore()
        else
            createSduiPoolStore(a1)

        return v1
    end,
}