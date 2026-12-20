-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryRenderer
-- Decompile time: 21.30 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Cryo = require(Parent.Cryo)

require(Parent.Signals)

local buildInputsForNestedComponent = require(SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent)
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)

require(SduiCoreSystem.SduiComponentType)

local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)
require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)

local buildConfigForComponent = SduiClientBindingBuilder.buildConfigForComponent
local SduiDeferredItemStub = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiDeferredItemStub)
local u63 = {}

local function unwrapEntryData(a1) -- Line: 75
    if typeof(a1) ~= "table" then
        return {value = a1}
    end

    local input_data = a1.input_data

    if input_data and input_data.kind and input_data.kind.value then
        local v1 = {}

        if typeof(input_data.kind.value) == "table" then
            for i, j in input_data.kind.value do
                v1[i] = j
            end
        end

        return v1
    end

    return table.clone(a1)
end

local function fillInputs(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 99
    -- upvalues: buildInputsForNestedComponent (val), SduiParseHelpers (val), FFlagSduiErrorPaths (val)
    -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- types: a1: table, a2: table?, a7: table
    if a2 == nil then
        return
    end

    local success, err = pcall(function()
        -- Line: 111
        -- upvalues: buildInputsForNestedComponent (upval), a3 (val), a2 (val), a4 (val), a5 (val), a1 (val), a6 (val)
        buildInputsForNestedComponent(a3, a2, a4, a5, a1, a6)
    end)

    if not success then
        local v1 = {
            message = ("Failed to build inputs for ComponentList item: %*"):format((SduiParseHelpers.stringifyValue(err))),
            name = a7.name,
            componentType = a7.componentType,
            parserName = a7.parserName,
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, a7.nodeContext)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a7.appPage)
    end
end

return {
    captureErrorContext = function(a1) -- Line: 62; upvalues: FFlagSduiErrorPaths (val)
        return {
            name = a1.debugName,
            nodeContext = if not FFlagSduiErrorPaths then nil else a1.errorContext,
            componentType = a1.currentComponentType,
            parserName = a1.currentParserName,
            appPage = a1.appPage,
        }
    end,
    createInputSlicer = function(a1, a2, a3, a4, a5)
        -- Line: 146
        -- upvalues: fillInputs (val), Cryo (val), u63 (val), unwrapEntryData (val)
        -- types: a4: table, a5: function?
        local function rawSlice(a1_2, a2_2)
            -- Line: 153
            -- upvalues: a1 (val), fillInputs (upval), a2 (val), a3 (val), a4 (val), Cryo (upval), u63 (upval)
            -- upvalues: unwrapEntryData (upval)
            -- types: a2_2: boolean
            if a1_2.sourceMode == "literal" then
                if a2_2 then
                    return a1
                end

                return function(a1_3)
                    -- Line: 163
                    -- upvalues: fillInputs (upval), a1_2 (val), a1 (upval), a2 (upval), a3 (upval), a4 (upval)
                    local v1 = {}
                    fillInputs(v1, a1_2.inputs, a1, a2, a1_3, a3, a4)

                    return v1
                end
            end

            local item = a1_2.item

            if a2_2 then
                return function(a1_2) -- Line: 183; upvalues: Cryo (upval), a1 (upval), item (val), u63 (upval)
                    return Cryo.Dictionary.join(a1(a1_2), if typeof(item) ~= "table" then u63 else item)
                end
            end

            return function(a1_3)
                -- Line: 190
                -- upvalues: unwrapEntryData (upval), item (val), fillInputs (upval), a1_2 (val), a1 (upval), a2 (upval)
                -- upvalues: a3 (upval), a4 (upval)
                local v1 = unwrapEntryData(item)
                fillInputs(v1, a1_2.inputs, a1, a2, a1_3, a3, a4)

                return v1
            end
        end

        if a5 == nil then
            return rawSlice
        end

        return function(a1, a2) -- Line: 208; upvalues: rawSlice (val), a5 (val), Cryo (upval)
            local u5 = rawSlice(a1, a2)
            return function(a1_2) -- Line: 210; upvalues: a5 (upval), a1 (val), u5 (val), Cryo (upval)
                local v1 = a5(a1)

                if v1 == nil then
                    return u5(a1_2)
                end

                return Cryo.Dictionary.join(u5(a1_2), v1)
            end
        end
    end,
    buildEntryConfigs = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 239
        -- upvalues: SduiPropUtils (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val)
        -- upvalues: SduiErrors (val), SduiDeferredItemStub (val), buildConfigForComponent (val)
        -- types: a1: table, a2: function, a3: table?, a5: table, a9: boolean?, a10: function?
        local template, v1, v2, v3, v4, v5
        local v6 = {}
        local v7 = {}
        local v8 = a10 ~= nil
        local v9 = nil
        local v10 = nil
        local v11, v12, v13, v14, v15, v16, v17, v18, v19 = a3, a8, a10, a5, a2, a7, a9, a4, a6

        for i, j in a1, v9, v10 do
            if not v11 then
                if j.template ~= nil then
                    v1 = v15(j, j.isInline)
                    v2 = if not j.isInline then nil else v16

                    if not v17 then
                        v3 = buildConfigForComponent(j.template, v1, v18, v19, nil, v2, nil, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                        if v3 and SduiPropUtils.isComponentVisible(v3, v12) then
                            if v8 then
                                v4 = v13(j, v12)

                                if v4 ~= nil then
                                    for k, n in v4 do
                                        v3[k] = n
                                    end
                                end
                            end

                            table.insert(v6, v3)
                            table.insert(v7, i)
                        end
                    else
                        template = j.template
                            and j.template.kind
                                and j.template.kind.value
                                    and j.template.kind.value.shared
                                        and j.template.kind.value.shared.is_component_filtered
                                            ~= nil

                        if template then
                            v3 = buildConfigForComponent(j.template, v1, v18, v19, nil, v2, nil, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                            if v3 and SduiPropUtils.isComponentVisible(v3, v12) then
                                if v8 then
                                    v4 = v13(j, v12)

                                    if v4 ~= nil then
                                        for m, i5 in v4 do
                                            v3[m] = i5
                                        end
                                    end
                                end

                                table.insert(v6, v3)
                                table.insert(v7, i)
                            end
                        else
                            v4 = SduiDeferredItemStub.makeStub(j.template, v1, v18, v19, v2, v14, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                            if v8 then
                                v5 = v13(j, v12)

                                if v5 ~= nil then
                                    for i6, i7 in v5 do
                                        v4[i6] = i7
                                    end
                                end
                            end

                            table.insert(v6, v4)
                            table.insert(v7, i)
                        end
                    end
                else
                    v1 = {
                        message = ("No template found for ComponentList item (identifier: %*)"):format(j.identifier or tostring(i)),
                        name = v14.name,
                        componentType = v14.componentType,
                        parserName = v14.parserName,
                    }

                    if FFlagSduiErrorPaths then
                        addSduiErrorContextFields(v1, v14.nodeContext)
                    end

                    SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, v14.appPage)
                end
            elseif v11[i] then
                v1 = v11[i]

                if SduiPropUtils.isComponentVisible(v1, v12) then
                    if v8 then
                        v2 = v13(j, v12)

                        if v2 ~= nil then
                            for i14, i15 in v2 do
                                v1[i14] = i15
                            end
                        end
                    end

                    table.insert(v6, v1)
                    table.insert(v7, i)
                end
            elseif j.template ~= nil then
                v1 = v15(j, j.isInline)
                v2 = if not j.isInline then nil else v16

                if not v17 then
                    v3 = buildConfigForComponent(j.template, v1, v18, v19, nil, v2, nil, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                    if v3 and SduiPropUtils.isComponentVisible(v3, v12) then
                        if v8 then
                            v4 = v13(j, v12)

                            if v4 ~= nil then
                                for i8, i9 in v4 do
                                    v3[i8] = i9
                                end
                            end
                        end

                        table.insert(v6, v3)
                        table.insert(v7, i)
                    end
                else
                    template = j.template
                        and j.template.kind
                            and j.template.kind.value
                                and j.template.kind.value.shared
                                    and j.template.kind.value.shared.is_component_filtered
                                        ~= nil

                    if template then
                        v3 = buildConfigForComponent(j.template, v1, v18, v19, nil, v2, nil, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                        if v3 and SduiPropUtils.isComponentVisible(v3, v12) then
                            if v8 then
                                v4 = v13(j, v12)

                                if v4 ~= nil then
                                    for i10, i11 in v4 do
                                        v3[i10] = i11
                                    end
                                end
                            end

                            table.insert(v6, v3)
                            table.insert(v7, i)
                        end
                    else
                        v4 = SduiDeferredItemStub.makeStub(j.template, v1, v18, v19, v2, v14, if not FFlagSduiErrorPaths then nil else j.robloxComponent, if not FFlagSduiErrorPaths then nil else j.identifier)

                        if v8 then
                            v5 = v13(j, v12)

                            if v5 ~= nil then
                                for i12, i13 in v5 do
                                    v4[i12] = i13
                                end
                            end
                        end

                        table.insert(v6, v4)
                        table.insert(v7, i)
                    end
                end
            else
                v1 = {
                    message = ("No template found for ComponentList item (identifier: %*)"):format(j.identifier or tostring(i)),
                    name = v14.name,
                    componentType = v14.componentType,
                    parserName = v14.parserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, v14.nodeContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, v14.appPage)
            end
        end

        return v6, v7
    end,
}