-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildComponentList
-- Decompile time: 63.95 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Signals = require(Parent.Signals)

require(SduiCoreSystem.SduiBuilderTypes)

local SduiClientBindingTypes = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
local SduiListEntryNormalizer = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)
local SduiListEntrySorter = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntrySorter)
local SduiListEntryRenderer = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryRenderer)
local SduiPoolEntryHelpers = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPoolEntryHelpers)

require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)

local FFlagSduiPerSectionPoolSizing = require(Parent.SharedFlags).FFlagSduiPerSectionPoolSizing
local FFlagSduiComponentListReuseByEntryIndex = require(SduiCoreSystem.ClientBinding.PropBuilder.FFlagSduiComponentListReuseByEntryIndex)
local PropResultCategory = SduiClientBindingTypes.PropResultCategory

local function canSorterReorder(a1, a2) -- Line: 38; types: a1: table
    if a2 ~= nil then
        return true
    end

    for i, j in a1 do
        if j.sortRankProp ~= nil then
            return true
        end
    end

    return false
end

local function buildItemsFromEntries(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 55
    -- upvalues: SduiListEntrySorter (val), SduiPoolEntryHelpers (val), FFlagSduiPerSectionPoolSizing (val)
    -- upvalues: SduiListEntryRenderer (val)
    -- types: a1: table, a3: table?, a10: boolean?
    local entryConfigExtrasFn, inputSlicer, v1, v2, v3

    if a3 ~= nil then
        local v4

        if a2 == nil then
            v2 = a1
            v3 = nil

            for i, j in v2, nil, v3 do
                if j.sortRankProp ~= nil then
                    if true then
                        a3 = nil
                    end

                    v1 = SduiListEntrySorter.applyOrder(a1, a2, a9, a5, a4, a6, a8)
                    inputSlicer = nil
                    entryConfigExtrasFn = nil
                    v2 = SduiPoolEntryHelpers.computePoolSections(v1, if not FFlagSduiPerSectionPoolSizing then nil else a12)

                    if a11 ~= nil or SduiPoolEntryHelpers.sectionsHaveMultiRow(v2) then
                        v3 = SduiPoolEntryHelpers.createPoolEntryFns(v2, a4, a5, a6, a7, if a11 == nil then nil else a11(a9), a12)
                        inputSlicer = v3.inputSlicer
                        entryConfigExtrasFn = v3.entryConfigExtrasFn
                    end

                    if inputSlicer == nil then
                        inputSlicer = SduiListEntryRenderer.createInputSlicer(a4, a5, a6, a7)
                    end

                    return SduiListEntryRenderer.buildEntryConfigs(v1, inputSlicer, a3, a6, a7, a8, a5, a9, a10, entryConfigExtrasFn)
                end
            end

            v4 = false
        else
            v4 = true
        end

        if v4 then
            a3 = nil
        end
    end

    v1 = SduiListEntrySorter.applyOrder(a1, a2, a9, a5, a4, a6, a8)
    inputSlicer = nil
    entryConfigExtrasFn = nil
    v2 = SduiPoolEntryHelpers.computePoolSections(v1, if not FFlagSduiPerSectionPoolSizing then nil else a12)

    if a11 ~= nil or SduiPoolEntryHelpers.sectionsHaveMultiRow(v2) then
        v3 = SduiPoolEntryHelpers.createPoolEntryFns(v2, a4, a5, a6, a7, if a11 == nil then nil else a11(a9), a12)
        inputSlicer = v3.inputSlicer
        entryConfigExtrasFn = v3.entryConfigExtrasFn
    end

    if inputSlicer == nil then
        inputSlicer = SduiListEntryRenderer.createInputSlicer(a4, a5, a6, a7)
    end

    return SduiListEntryRenderer.buildEntryConfigs(v1, inputSlicer, a3, a6, a7, a8, a5, a9, a10, entryConfigExtrasFn)
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 127
    -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: PropResultCategory (val), SduiListEntryRenderer (val), SduiPoolEntryHelpers (val), SduiPropUtils (val)
    -- upvalues: SduiListEntryNormalizer (val), buildItemsFromEntries (val)
    -- upvalues: FFlagSduiComponentListReuseByEntryIndex (val), SduiParseHelpers (val), Signals (val)
    -- types: a1: string
    local source = a2 and a2.source
    local default_item = a2

    if default_item then
        default_item = a2.default_item
    end

    local ordered_identifiers = a2

    if ordered_identifiers then
        ordered_identifiers = a2.ordered_identifiers
    end

    local item_overrides = a2

    if item_overrides then
        item_overrides = a2.item_overrides
    end

    local defer_item_build = a2

    if defer_item_build then
        defer_item_build = a2.defer_item_build
    end

    if source == nil then
        local v1 = {
            message = "ComponentList missing source",
            name = a5.debugName,
            componentType = a5.currentComponentType,
            parserName = a5.currentParserName,
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, a5.errorContext)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)

        return function() -- Line: 154
            return {data = {}}
        end, PropResultCategory.PropSignal
    end

    local type = source.type
    local value = source.value
    local u57 = SduiListEntryRenderer.captureErrorContext(a5)
    local pool_config = a2 and a2.pool_config
    local u87 = SduiPoolEntryHelpers.resolvePoolDataGetter(pool_config and pool_config.pool_path, a3, a5, a4)
    local u92 = SduiPoolEntryHelpers.buildPoolEntryConfigs(pool_config)

    if type == "binding_path" then
        local u95 = nil
        return (SduiPropUtils.generateDynamicBindingPropValue(
            value,
            a3,
            a5,
            a4,
            function(a1, a2)
                -- Line: 186
                -- upvalues: SduiListEntryNormalizer (upval), default_item (val), item_overrides (val), a5 (val)
                -- upvalues: buildItemsFromEntries (upval), ordered_identifiers (val), u95 (ref), a4 (val), a3 (val)
                -- upvalues: u57 (val), a6 (val), defer_item_build (val), u87 (val), u92 (val)
                -- upvalues: FFlagSduiComponentListReuseByEntryIndex (upval)
                local v1 = SduiListEntryNormalizer.normalizeBoundData(a1, default_item, item_overrides, a5)
                local v2, v3 = buildItemsFromEntries(v1, ordered_identifiers, u95, a4, a3, a5, u57, a6, a2, defer_item_build, u87, u92)

                if not FFlagSduiComponentListReuseByEntryIndex then
                    u95 = v2
                    return v2
                end

                local v4 = {}

                for i, j in v3 do
                    v4[j] = v2[i]
                end

                u95 = v4

                return v2
            end
        )), PropResultCategory.PropSignal
    end

    if type ~= "literal" then
        if type == "pool" then
            return Signals.createComputed(function(a1)
                -- Line: 284
                -- upvalues: a4 (val), SduiListEntryNormalizer (upval), default_item (val), item_overrides (val)
                -- upvalues: a5 (val), buildItemsFromEntries (upval), ordered_identifiers (val), a3 (val), u57 (val)
                -- upvalues: a6 (val), defer_item_build (val), FFlagSduiErrorPaths (upval)
                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
                -- upvalues: SduiParseHelpers (upval)
                local success, err = pcall(function()
                    -- Line: 285
                    -- upvalues: a4 (upval), a1 (val), SduiListEntryNormalizer (upval), default_item (upval)
                    -- upvalues: item_overrides (upval), a5 (upval), buildItemsFromEntries (upval)
                    -- upvalues: ordered_identifiers (upval), a3 (upval), u57 (upval), a6 (upval)
                    -- upvalues: defer_item_build (upval), FFlagSduiErrorPaths (upval)
                    -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
                    local v1, v2, v3
                    local v4 = a4(a1) or {}
                    local _section = v4._section

                    if typeof(_section) ~= "table" then
                        return {}
                    end

                    local cells = _section.cells

                    if typeof(cells) ~= "function" then
                        return {}
                    end

                    local v5 = cells(a1)

                    if #v5 == 0 then
                        return {}
                    end

                    local v6 = {}
                    local v7 = table.create(#v5, 0)

                    for i, j in v5 do
                        if j.item ~= nil then
                            table.insert(v6, j.item)

                            v7[i] = #v6
                        end
                    end

                    local v8 = SduiListEntryNormalizer.normalizeBoundData(v6, default_item, item_overrides, a5)
                    local v9, v10 = buildItemsFromEntries(v8, ordered_identifiers, nil, a4, a3, a5, u57, a6, a1, defer_item_build, nil, nil)

                    if #v9 ~= #v6 then
                        v3 = {
                            message = (("Pool-backed ComponentList dropped %* of %* items;"):format(#v6 - #v9, #v6))
                                .. " pool templates must resolve to valid templates and must not use is_component_filtered",
                            name = u57.name,
                            componentType = u57.componentType,
                            parserName = u57.parserName,
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v3, u57.nodeContext)
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v3, u57.appPage)
                    end

                    v3 = {}

                    for k, n in v10 do
                        v3[n] = v9[k]
                    end

                    local v11 = {}

                    for m, i5 in v5 do
                        v1 = v7[m]

                        if v1 ~= 0 then
                            v2 = v3[v1]

                            if v2 ~= nil then
                                v2.realIndex = i5.realIndex
                                v2.spanOverride = i5.spanOverride

                                table.insert(v11, v2)
                            end
                        else
                            table.insert(
                                v11,
                                {isBlank = true}
                            )
                        end
                    end

                    return v11
                end)

                if success then
                    return {data = err}
                end

                local v1 = {
                    message = ("Failed to build ComponentList from pool source: %*"):format((SduiParseHelpers.stringifyValue(err))),
                    name = u57.name,
                    componentType = u57.componentType,
                    parserName = u57.parserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, u57.nodeContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, u57.appPage)

                return {data = {}}
            end), PropResultCategory.PropSignal
        end

        error((("Unknown ComponentList source kind: %*"):format(type)))

        return
    end

    local items = value

    if items then
        items = value.items
    end

    if items == nil then
        return function() -- Line: 227
            return {data = {}}
        end, PropResultCategory.PropSignal
    end

    return function(a1)
        -- Line: 235
        -- upvalues: SduiListEntryNormalizer (upval), items (val), default_item (val), a5 (val)
        -- upvalues: buildItemsFromEntries (upval), ordered_identifiers (val), a4 (val), a3 (val), u57 (val), a6 (val)
        -- upvalues: defer_item_build (val), u87 (val), u92 (val), SduiParseHelpers (upval), FFlagSduiErrorPaths (upval)
        -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
        local success, err = pcall(function()
            -- Line: 236
            -- upvalues: SduiListEntryNormalizer (upval), items (upval), default_item (upval), a5 (upval)
            -- upvalues: buildItemsFromEntries (upval), ordered_identifiers (upval), a4 (upval), a3 (upval), u57 (upval)
            -- upvalues: a6 (upval), a1 (val), defer_item_build (upval), u87 (upval), u92 (upval)
            return (buildItemsFromEntries(SduiListEntryNormalizer.normalizeLiteralItems(items, default_item, a5), ordered_identifiers, nil, a4, a3, a5, u57, a6, a1, defer_item_build, u87, u92))
        end)

        if success then
            return {data = err}
        end

        local v1 = {
            message = ("Failed to build ComponentList from literal source: %*"):format((SduiParseHelpers.stringifyValue(err))),
            name = u57.name,
            componentType = u57.componentType,
            parserName = u57.parserName,
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, u57.nodeContext)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, u57.appPage)

        return {data = {}}
    end, PropResultCategory.PropSignal
end