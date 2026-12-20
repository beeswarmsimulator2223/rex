-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.calculateSpanAwareGrids
-- Decompile time: 25.42 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local SharedFlags = require(Parent.SharedFlags)
local ApportioningDiagnosticTelemetry = DiscoveryUtils.ApportioningDiagnosticTelemetry
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local GameCollectionItemType = GameCollectionItemTypes.GameCollectionItemType
local SpanForItemType = GameCollectionItemTypes.SpanForItemType
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableNxMApportioningExtraLogging = SharedFlags.FFlagLuaAppEnableNxMApportioningExtraLogging
local u22 = {[GameCollectionItemType.TwoByOneTile] = {colSpan = 2, rowSpan = 1}}

local function defaultGetSpanConfig(a1)
    -- Line: 75
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), SpanForItemType (val), u22 (val)
    local v1 = a1
        and (if not FFlagLuaAppEnableNxMRoduxApportioning then
            u22[a1.componentType]
        else
            SpanForItemType[a1.componentType])

    if not v1 then
        return nil
    end

    return {
        colSpan = v1.colSpan,
        rowSpan = if not FFlagLuaAppEnableNxMRoduxApportioning then 1 else v1.rowSpan,
        minRowPadding = tonumber(a1.minRowPadding) or 0,
        alignmentType = a1.alignmentType,
    }
end

local function processOneGrid(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 94
    -- upvalues: DiscoveryEventErrorLogger (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: FFlagLuaAppEnableNxMApportioningExtraLogging (val), ApportioningDiagnosticTelemetry (val)
    -- upvalues: defaultGetSpanConfig (val)
    -- types: a1: table, a2: number, a3: table, a4: number, a5: number, a6: function?, a7: boolean?
    local v1, v2, v3
    local u182 = a5 * a4
    local u187 = {}
    local u192 = {}
    local u102 = 0
    local u11 = 1
    local u230 = {}

    local function nextFreePosition(a1) -- Line: 119; upvalues: a4 (val), u230 (val); types: a1: number
        local v1, v2, v3, v4

        repeat
            v2 = math.floor(a1 / a4) + 1
            v3 = a1 % a4 + 1
            v1 = if not u230[v2] or u230[v2][v3] ~= -1 then a1 else a1 + 1
        until v4

        return v1
    end

    local function writeLayoutCell(a1, a2, a3)
        -- Line: 133
        -- upvalues: a5 (val), DiscoveryEventErrorLogger (upval), a4 (val), u230 (val)
        -- types: a1: number, a2: number, a3: number
        if a5 < a1 then
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_LayoutWritePastMaxRows",
                "writeLayoutCell attempted to write past maxRows",
                {row = a1, col = a2, maxRows = a5, itemsPerRow = a4}
            )
            return
        end

        if not u230[a1] then
            u230[a1] = {}
        end

        u230[a1][a2] = a3
    end

    local function tryPlaceSpanTile(a1_2, a2)
        -- Line: 153
        -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), a7 (val), nextFreePosition (val), u102 (ref)
        -- upvalues: a4 (val), u11 (ref), FFlagLuaAppEnableNxMApportioningExtraLogging (upval)
        -- upvalues: ApportioningDiagnosticTelemetry (upval), a5 (val), u182 (val), a1 (val), u230 (val)
        -- upvalues: writeLayoutCell (val), u187 (val)
        -- types: a1_2: number, a2: table
        local v1, v2, v3, v4
        local colSpan = a2.colSpan
        local rowSpan = if FFlagLuaAppEnableNxMRoduxApportioning then
            a2.rowSpan
        else
            if not a7 then nil else a2.rowSpan
        local minRowPadding = a2.minRowPadding
        local alignmentType = a2.alignmentType
        local v5 = if FFlagLuaAppEnableNxMRoduxApportioning then
            nextFreePosition(u102)
        else
            if not a7 then u102 else nextFreePosition(u102)
        local v6 = if FFlagLuaAppEnableNxMRoduxApportioning then
            math.floor(v5 / a4) + 1
        else
            if not a7 then math.ceil((u102 + 1) / a4) else math.floor(v5 / a4) + 1
        local v7 = v5 % a4 + 1

        if v6 < u11 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "padding_constraint",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        minRowPadding = minRowPadding,
                        currentRow = v6,
                        currentColumn = v7,
                        nextAllowedRow = u11,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 and u182 < u102 + colSpan then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "totalcells_exceeded_legacy",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        minRowPadding = minRowPadding,
                        nextScanPosition = u102,
                        totalCells = u182,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if alignmentType == "LeftPin" and v7 ~= 1 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "left_pin_misaligned",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        currentRow = v6,
                        currentColumn = v7,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if alignmentType == "RightPin" and v7 + colSpan - 1 ~= a4 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "right_pin_misaligned",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        currentRow = v6,
                        currentColumn = v7,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if a4 < v7 + colSpan - 1 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "horizontal_wrap",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        currentRow = v6,
                        currentColumn = v7,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
            if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
                if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
                    if FFlagLuaAppEnableNxMRoduxApportioning then
                        v4 = rowSpan - 1

                        for i = 0, v4 do
                            v1 = colSpan - 1

                            for j = 0, v1 do
                                writeLayoutCell(v6 + i, v7 + j, -1)
                            end
                        end

                        writeLayoutCell(v6, v7, a1_2)

                        u102 = v5 + colSpan
                        u11 = v6 + rowSpan - 1 + minRowPadding
                    elseif not a7 then
                        table.insert(u187, a1_2)

                        u102 = u102 + colSpan
                        u11 = v6 + minRowPadding
                    else
                        v4 = rowSpan - 1

                        for k = 0, v4 do
                            v1 = colSpan - 1

                            for n = 0, v1 do
                                writeLayoutCell(v6 + k, v7 + n, -1)
                            end
                        end

                        writeLayoutCell(v6, v7, a1_2)

                        u102 = v5 + colSpan
                        u11 = v6 + rowSpan - 1 + minRowPadding
                    end

                    return true
                end

                v4 = rowSpan - 1

                for m = 0, v4 do
                    v1 = colSpan - 1

                    for i5 = 0, v1 do
                        v2 = v6 + m
                        v3 = v7 + i5

                        if u230[v2] and u230[v2][v3] ~= nil then
                            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                                ApportioningDiagnosticTelemetry.log(
                                    "SpanDeferred",
                                    {
                                        reason = "span_cell_collision",
                                        originalIndex = a1_2,
                                        colSpan = colSpan,
                                        rowSpan = rowSpan,
                                        alignmentType = alignmentType,
                                        currentRow = v6,
                                        currentColumn = v7,
                                        collidingRow = v2,
                                        collidingCol = v3,
                                        collidingValue = u230[v2][v3],
                                        itemsPerRow = a4,
                                        maxRows = a5,
                                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                                    }
                                )
                            end

                            return false
                        end
                    end
                end

                if FFlagLuaAppEnableNxMRoduxApportioning then
                    v4 = rowSpan - 1

                    for i6 = 0, v4 do
                        v1 = colSpan - 1

                        for i7 = 0, v1 do
                            writeLayoutCell(v6 + i6, v7 + i7, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                elseif not a7 then
                    table.insert(u187, a1_2)

                    u102 = u102 + colSpan
                    u11 = v6 + minRowPadding
                else
                    v4 = rowSpan - 1

                    for i8 = 0, v4 do
                        v1 = colSpan - 1

                        for i9 = 0, v1 do
                            writeLayoutCell(v6 + i8, v7 + i9, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                end

                return true
            end

            if rowSpan > 1 and #a1 - a1_2 < v7 - 1 then
                if FFlagLuaAppEnableNxMApportioningExtraLogging then
                    ApportioningDiagnosticTelemetry.log(
                        "SpanDeferred",
                        {
                            reason = "insufficient_trailing_entries",
                            originalIndex = a1_2,
                            colSpan = colSpan,
                            rowSpan = rowSpan,
                            alignmentType = alignmentType,
                            currentRow = v6,
                            currentColumn = v7,
                            allEntriesCount = #a1,
                            nextScanPosition = u102,
                            itemsPerRow = a4,
                            maxRows = a5,
                            nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                        }
                    )
                end

                return false
            end

            if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
                if FFlagLuaAppEnableNxMRoduxApportioning then
                    v4 = rowSpan - 1

                    for i10 = 0, v4 do
                        v1 = colSpan - 1

                        for i11 = 0, v1 do
                            writeLayoutCell(v6 + i10, v7 + i11, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                elseif not a7 then
                    table.insert(u187, a1_2)

                    u102 = u102 + colSpan
                    u11 = v6 + minRowPadding
                else
                    v4 = rowSpan - 1

                    for i12 = 0, v4 do
                        v1 = colSpan - 1

                        for i13 = 0, v1 do
                            writeLayoutCell(v6 + i12, v7 + i13, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                end

                return true
            end

            v4 = rowSpan - 1

            for i14 = 0, v4 do
                v1 = colSpan - 1

                for i15 = 0, v1 do
                    v2 = v6 + i14
                    v3 = v7 + i15

                    if u230[v2] and u230[v2][v3] ~= nil then
                        if FFlagLuaAppEnableNxMApportioningExtraLogging then
                            ApportioningDiagnosticTelemetry.log(
                                "SpanDeferred",
                                {
                                    reason = "span_cell_collision",
                                    originalIndex = a1_2,
                                    colSpan = colSpan,
                                    rowSpan = rowSpan,
                                    alignmentType = alignmentType,
                                    currentRow = v6,
                                    currentColumn = v7,
                                    collidingRow = v2,
                                    collidingCol = v3,
                                    collidingValue = u230[v2][v3],
                                    itemsPerRow = a4,
                                    maxRows = a5,
                                    nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                                }
                            )
                        end

                        return false
                    end
                end
            end

            if FFlagLuaAppEnableNxMRoduxApportioning then
                v4 = rowSpan - 1

                for i16 = 0, v4 do
                    v1 = colSpan - 1

                    for i17 = 0, v1 do
                        writeLayoutCell(v6 + i16, v7 + i17, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            elseif not a7 then
                table.insert(u187, a1_2)

                u102 = u102 + colSpan
                u11 = v6 + minRowPadding
            else
                v4 = rowSpan - 1

                for i18 = 0, v4 do
                    v1 = colSpan - 1

                    for i19 = 0, v1 do
                        writeLayoutCell(v6 + i18, v7 + i19, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            end

            return true
        end

        if a5 < v6 + rowSpan - 1 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "vertical_overflow",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        currentRow = v6,
                        currentColumn = v7,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
            if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
                if FFlagLuaAppEnableNxMRoduxApportioning then
                    v4 = rowSpan - 1

                    for i20 = 0, v4 do
                        v1 = colSpan - 1

                        for i21 = 0, v1 do
                            writeLayoutCell(v6 + i20, v7 + i21, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                elseif not a7 then
                    table.insert(u187, a1_2)

                    u102 = u102 + colSpan
                    u11 = v6 + minRowPadding
                else
                    v4 = rowSpan - 1

                    for i22 = 0, v4 do
                        v1 = colSpan - 1

                        for i23 = 0, v1 do
                            writeLayoutCell(v6 + i22, v7 + i23, -1)
                        end
                    end

                    writeLayoutCell(v6, v7, a1_2)

                    u102 = v5 + colSpan
                    u11 = v6 + rowSpan - 1 + minRowPadding
                end

                return true
            end

            v4 = rowSpan - 1

            for i24 = 0, v4 do
                v1 = colSpan - 1

                for i25 = 0, v1 do
                    v2 = v6 + i24
                    v3 = v7 + i25

                    if u230[v2] and u230[v2][v3] ~= nil then
                        if FFlagLuaAppEnableNxMApportioningExtraLogging then
                            ApportioningDiagnosticTelemetry.log(
                                "SpanDeferred",
                                {
                                    reason = "span_cell_collision",
                                    originalIndex = a1_2,
                                    colSpan = colSpan,
                                    rowSpan = rowSpan,
                                    alignmentType = alignmentType,
                                    currentRow = v6,
                                    currentColumn = v7,
                                    collidingRow = v2,
                                    collidingCol = v3,
                                    collidingValue = u230[v2][v3],
                                    itemsPerRow = a4,
                                    maxRows = a5,
                                    nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                                }
                            )
                        end

                        return false
                    end
                end
            end

            if FFlagLuaAppEnableNxMRoduxApportioning then
                v4 = rowSpan - 1

                for i26 = 0, v4 do
                    v1 = colSpan - 1

                    for i27 = 0, v1 do
                        writeLayoutCell(v6 + i26, v7 + i27, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            elseif not a7 then
                table.insert(u187, a1_2)

                u102 = u102 + colSpan
                u11 = v6 + minRowPadding
            else
                v4 = rowSpan - 1

                for i28 = 0, v4 do
                    v1 = colSpan - 1

                    for i29 = 0, v1 do
                        writeLayoutCell(v6 + i28, v7 + i29, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            end

            return true
        end

        if rowSpan > 1 and #a1 - a1_2 < v7 - 1 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging then
                ApportioningDiagnosticTelemetry.log(
                    "SpanDeferred",
                    {
                        reason = "insufficient_trailing_entries",
                        originalIndex = a1_2,
                        colSpan = colSpan,
                        rowSpan = rowSpan,
                        alignmentType = alignmentType,
                        currentRow = v6,
                        currentColumn = v7,
                        allEntriesCount = #a1,
                        nextScanPosition = u102,
                        itemsPerRow = a4,
                        maxRows = a5,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
            end

            return false
        end

        if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
            if FFlagLuaAppEnableNxMRoduxApportioning then
                v4 = rowSpan - 1

                for i30 = 0, v4 do
                    v1 = colSpan - 1

                    for i31 = 0, v1 do
                        writeLayoutCell(v6 + i30, v7 + i31, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            elseif not a7 then
                table.insert(u187, a1_2)

                u102 = u102 + colSpan
                u11 = v6 + minRowPadding
            else
                v4 = rowSpan - 1

                for i32 = 0, v4 do
                    v1 = colSpan - 1

                    for i33 = 0, v1 do
                        writeLayoutCell(v6 + i32, v7 + i33, -1)
                    end
                end

                writeLayoutCell(v6, v7, a1_2)

                u102 = v5 + colSpan
                u11 = v6 + rowSpan - 1 + minRowPadding
            end

            return true
        end

        v4 = rowSpan - 1

        for i34 = 0, v4 do
            v1 = colSpan - 1

            for i35 = 0, v1 do
                v2 = v6 + i34
                v3 = v7 + i35

                if u230[v2] and u230[v2][v3] ~= nil then
                    if FFlagLuaAppEnableNxMApportioningExtraLogging then
                        ApportioningDiagnosticTelemetry.log(
                            "SpanDeferred",
                            {
                                reason = "span_cell_collision",
                                originalIndex = a1_2,
                                colSpan = colSpan,
                                rowSpan = rowSpan,
                                alignmentType = alignmentType,
                                currentRow = v6,
                                currentColumn = v7,
                                collidingRow = v2,
                                collidingCol = v3,
                                collidingValue = u230[v2][v3],
                                itemsPerRow = a4,
                                maxRows = a5,
                                nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                            }
                        )
                    end

                    return false
                end
            end
        end

        if FFlagLuaAppEnableNxMRoduxApportioning then
            v4 = rowSpan - 1

            for i36 = 0, v4 do
                v1 = colSpan - 1

                for i37 = 0, v1 do
                    writeLayoutCell(v6 + i36, v7 + i37, -1)
                end
            end

            writeLayoutCell(v6, v7, a1_2)

            u102 = v5 + colSpan
            u11 = v6 + rowSpan - 1 + minRowPadding
        elseif not a7 then
            table.insert(u187, a1_2)

            u102 = u102 + colSpan
            u11 = v6 + minRowPadding
        else
            v4 = rowSpan - 1

            for i38 = 0, v4 do
                v1 = colSpan - 1

                for i39 = 0, v1 do
                    writeLayoutCell(v6 + i38, v7 + i39, -1)
                end
            end

            writeLayoutCell(v6, v7, a1_2)

            u102 = v5 + colSpan
            u11 = v6 + rowSpan - 1 + minRowPadding
        end

        return true
    end

    local function tryPlaceDeferredSpanTiles() -- Line: 358; upvalues: u192 (val), tryPlaceSpanTile (val)
        local v1

        while true do
            if not (#u192 > 0) then
                break
            end

            v1 = u192[1]

            if not tryPlaceSpanTile(v1.index, v1.spanConfig) then
                break
            end

            table.remove(u192, 1)
        end
    end

    for i, j in a3 do
        if #u192 > 0 or not tryPlaceSpanTile(j.index, j.spanConfig) then
            table.insert(u192, j)
        end
    end

    local v4 = a2
    local v5 = #a1
    local v6 = a6

    for k = a2, v5 do
        v1 = a1[k]

        if v1 then
            if u182 <= u102 then
                if not FFlagLuaAppEnableNxMApportioningExtraLogging then
                    break
                end

                ApportioningDiagnosticTelemetry.log(
                    "GridFull",
                    {
                        nextScanPosition = u102,
                        totalCells = u182,
                        itemsPerRow = a4,
                        maxRows = a5,
                        remainingEntries = #a1 - k + 1,
                        deferredCount = #u192,
                        stoppedAtIndex = k,
                        allEntriesCount = #a1,
                        nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                    }
                )
                break
            end

            v2 = if v6 == nil then defaultGetSpanConfig(v1) else v6(v1, k)

            if not v2 then
                if not FFlagLuaAppEnableNxMRoduxApportioning and not a7 then
                    table.insert(u187, k)

                    u102 = u102 + 1
                    tryPlaceDeferredSpanTiles()

                    v4 = k + 1
                    continue
                end

                v3 = nextFreePosition(u102)

                if u182 <= v3 then
                    break
                end

                writeLayoutCell(math.floor(v3 / a4) + 1, v3 % a4 + 1, k)

                u102 = v3 + 1
                tryPlaceDeferredSpanTiles()
            elseif #u192 > 0 or not tryPlaceSpanTile(k, v2) then
                table.insert(
                    u192,
                    {index = k, spanConfig = v2}
                )
            end
        else
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_InvalidEntry",
                "calculateSpanAwareGrids called with an invalid entry",
                {allEntriesCount = #a1, indexInAllEntries = k, itemsPerRow = a4}
            )
        end

        v4 = k + 1
    end

    v5 = {placedIndices = u187, pendingSpanTiles = u192, nextStartIndex = v4}
    v5.layout = if FFlagLuaAppEnableNxMRoduxApportioning then u230 else if not a7 then nil else u230

    return v5
end

return {
    calculateSpanAwareGrids = function(a1, a2, a3, a4, a5)
        -- Line: 460
        -- upvalues: DiscoveryEventErrorLogger (val), processOneGrid (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
        -- types: a1: table, a2: table, a3: number, a4: function?, a5: boolean?
        local maxRows, sortKey, v1, v2

        if not a1 then
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_MissingEntries",
                "calculateSpanAwareGrids called without entries",
                {gridConfigsCount = #a2, itemsPerRow = a3}
            )
            return {}
        end

        if #a1 == 0 then
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_EmptyEntries",
                "calculateSpanAwareGrids called with empty entries",
                {allEntriesCount = #a1, gridConfigsCount = #a2, itemsPerRow = a3}
            )
            return {}
        end

        if #a2 == 0 then
            return {}
        end

        if not a3 then
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_MissingItemsPerRow",
                "calculateSpanAwareGrids called without itemsPerRow",
                {allEntriesCount = #a1, gridConfigsCount = #a2}
            )
            return {}
        end

        if a3 <= 0 then
            DiscoveryEventErrorLogger.reportError(
                "CalculateSpanAwareGrids_InvalidItemsPerRow",
                "calculateSpanAwareGrids called with invalid itemsPerRow",
                {allEntriesCount = #a1, gridConfigsCount = #a2, itemsPerRow = a3}
            )
            return {}
        end

        local v3 = {}
        local nextStartIndex = 1
        local pendingSpanTiles = {}
        local v4 = nil
        local v5 = nil
        local v6, v7, v8, v9 = a1, a3, a4, a5

        for i, j in a2, v4, v5 do
            maxRows = j.maxRows

            if not maxRows or maxRows <= 0 then
                maxRows = (1 / 0)
            end

            v1 = processOneGrid(v6, nextStartIndex, pendingSpanTiles, v7, maxRows, v8, v9)
            sortKey = j.sortKey
            v2 = {
                entryIndices = if FFlagLuaAppEnableNxMRoduxApportioning then
                    nil
                else
                    if not v9 then v1.placedIndices else nil,
            }
            v2.layout = if FFlagLuaAppEnableNxMRoduxApportioning then
                v1.layout
            else
                if not v9 then nil else v1.layout
            v3[sortKey] = v2
            nextStartIndex = v1.nextStartIndex
            pendingSpanTiles = v1.pendingSpanTiles
        end

        return v3
    end,
    processOneGrid = processOneGrid,
}