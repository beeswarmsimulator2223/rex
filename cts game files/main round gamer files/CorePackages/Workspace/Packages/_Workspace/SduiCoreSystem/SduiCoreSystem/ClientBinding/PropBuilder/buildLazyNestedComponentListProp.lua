-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentListProp
-- Decompile time: 77.15 ms

local buildLazyNestedComponentListProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Cryo = require(Parent.Cryo)

require(Parent.ServiceContractsProto)

local Signals = require(Parent.Signals)
local buildInputsForNestedComponent = require(SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent)
local buildComponentList = require(SduiCoreSystem.ClientBinding.PropBuilder.buildComponentList)

require(SduiCoreSystem.SduiBuilderTypes)

local SduiClientBindingTypes = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local buildConfigForComponent = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder).buildConfigForComponent

require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)

local PropResultCategory = SduiClientBindingTypes.PropResultCategory
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local splitDottedPath = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)

require(SduiCoreSystem.SduiComponentType)

local u70 = {}

local function buildItemList(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 39
    -- upvalues: FFlagSduiErrorPaths (val), SduiPropUtils (val), Signals (val), Cryo (val), u70 (val)
    -- upvalues: buildInputsForNestedComponent (val), SduiParseHelpers (val), addSduiErrorContextFields (val)
    -- upvalues: SduiLogger (val), SduiErrors (val), buildConfigForComponent (val)
    -- types: a2: table, a3: table?, a7: table?, a10: boolean?, a11: string?
    local identifier, inline_component, roblox_component, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {}
    local v11 = nil
    local v12 = nil
    local v13 = a11

    for i, j in a2, v11, v12 do
        roblox_component = if not FFlagSduiErrorPaths then nil else v13

        if not j then
            if not j or not j.roblox_component or j.roblox_component == "" then
                inline_component = v1
                u68 = v9 == true
            else
                if not FFlagSduiErrorPaths then
                    inline_component = a5.getTemplateForRobloxComponent(j.roblox_component) or v1
                else
                    v2 = a5.getTemplateForRobloxComponent(j.roblox_component)
                    roblox_component = if not v2 then v13 else j.roblox_component
                    inline_component = v2 or v1
                end

                u68 = false
            end
        elseif j.inline_component ~= nil then
            inline_component = j.inline_component
            local u68 = true

            if FFlagSduiErrorPaths then
                roblox_component = nil
            end
        elseif not j or not j.roblox_component or j.roblox_component == "" then
            inline_component = v1
            u68 = v9 == true
        else
            if not FFlagSduiErrorPaths then
                inline_component = a5.getTemplateForRobloxComponent(j.roblox_component) or v1
            else
                v2 = a5.getTemplateForRobloxComponent(j.roblox_component)
                roblox_component = if not v2 then v13 else j.roblox_component
                inline_component = v2 or v1
            end

            u68 = false
        end

        if not v7 or not v7[i] then
            v5 = (Signals.createComputed(function(a1)
                -- Line: 92
                -- upvalues: u68 (ref), Cryo (upval), a4 (val), j (val), u70 (upval), a3 (val)
                -- upvalues: buildInputsForNestedComponent (upval), a8 (val), a5 (val), SduiParseHelpers (upval)
                -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
                -- upvalues: SduiErrors (upval)
                local u55

                if u68 then
                    return Cryo.Dictionary.join(a4(a1), j or u70)
                end

                if not a3 then
                    u55 = j
                else
                    u55 = table.clone(j)
                    local success, err = pcall(function()
                        -- Line: 104
                        -- upvalues: buildInputsForNestedComponent (upval), a4 (upval), a3 (upval), a8 (upval), a1 (val)
                        -- upvalues: u55 (ref), a5 (upval)
                        buildInputsForNestedComponent(a4, a3, a8, a1, u55, a5)
                    end)

                    if not success then
                        local v1 = {
                            message = ("Failed to build inputs for nested component in list: %*"):format((SduiParseHelpers.stringifyValue(err))),
                            name = a5.debugName,
                            componentType = a5.currentComponentType,
                            parserName = a5.currentParserName,
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v1, a5.errorContext)
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)
                    end
                end

                return u55
            end))
            identifier = if not FFlagSduiErrorPaths then
                nil
            else
                if typeof(j) ~= "table" then nil else j.identifier
            v4 = buildConfigForComponent(inline_component, v5, a5, v6, nil, if not u68 then nil else a8, nil, if not FFlagSduiErrorPaths then nil else roblox_component, identifier)

            if v4 and SduiPropUtils.isComponentVisible(v4, v8) then
                table.insert(v10, v4)
            end
        else
            v3 = v7[i]

            if SduiPropUtils.isComponentVisible(v3, v8) then
                table.insert(v10, v3)
            end
        end
    end

    return v10
end

local function buildOrderedTemplateDataList(a1, a2, a3, a4, a5)
    -- Line: 160
    -- upvalues: splitDottedPath (val), Signals (val), SduiPropUtils (val), FFlagSduiErrorPaths (val)
    -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: buildInputsForNestedComponent (val), buildConfigForComponent (val), SduiParseHelpers (val)
    -- upvalues: PropResultCategory (val)
    local entry_map_path = a1.entry_map_path
    local entry_order = a1.entry_order
    local template_data_map = a1.template_data_map

    if entry_order == nil then
        error("Missing entry_order in ordered_template_data")
    end

    if template_data_map == nil or typeof(template_data_map) ~= "table" then
        error("Missing or invalid template_data_map in ordered_template_data")
    end

    local u24 = if not entry_map_path then
        nil
    else
        if entry_map_path == "" then nil else splitDottedPath(entry_map_path)
    local kind = if not entry_order then nil else entry_order.kind
    local u37 = if not kind then
        nil
    else
        if kind.type ~= "binding_path" then nil else splitDottedPath(kind.value)

    return Signals.createComputed(function(a1)
        -- Line: 187
        -- upvalues: u37 (val), SduiPropUtils (upval), a2 (val), a3 (val), a4 (val), kind (val), u24 (val)
        -- upvalues: template_data_map (val), FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval)
        -- upvalues: SduiLogger (upval), SduiErrors (upval), Signals (upval), buildInputsForNestedComponent (upval)
        -- upvalues: buildConfigForComponent (upval), a5 (val), SduiParseHelpers (upval)
        local success, err = pcall(function()
            -- Line: 188
            -- upvalues: u37 (upval), SduiPropUtils (upval), a1 (val), a2 (upval), a3 (upval), a4 (upval), kind (upval)
            -- upvalues: u24 (upval), template_data_map (upval), FFlagSduiErrorPaths (upval)
            -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval), Signals (upval)
            -- upvalues: buildInputsForNestedComponent (upval), buildConfigForComponent (upval), a5 (upval)
            -- upvalues: SduiParseHelpers (upval)
            local err, success, v1, v2
            local v3 = nil

            if u37 then
                v3 = SduiPropUtils.resolveBindingPathValue(a1, u37, a2, a3, nil, nil, a4)
            elseif kind and kind.type == "literal" then
                v3 = kind.value and kind.value.items
            end

            if v3 == nil then
                error("entry_order resolved to nil in ordered_template_data")
            end

            local v4 = if not u24 then
                nil
            else
                SduiPropUtils.resolveBindingPathValue(a1, u24, a2, a3, nil, nil, a4)
            local v5 = {}
            local v6 = nil
            local v7 = nil

            for i, j in v3, v6, v7 do
                if typeof(j) ~= "table" then
                    identifier = j
                else
                    local identifier = j.identifier
                end

                if identifier ~= nil and identifier ~= "" then
                    local u60 = template_data_map[identifier]

                    if not v4 then
                        u64 = nil
                    else
                        local u64 = v4[identifier]
                    end

                    if not u60 then
                        inline_component = nil
                    else
                        local inline_component = u60.inline_component
                    end

                    if not u64 or not u64.roblox_component or u64.roblox_component == "" then
                        roblox_component = if not u60 then
                            nil
                        else
                            if not u60.roblox_component then nil else u60.roblox_component
                    else
                        local roblox_component = u64.roblox_component
                    end

                    if roblox_component ~= nil or inline_component ~= nil then
                        success, err = pcall(function()
                            -- Line: 264
                            -- upvalues: SduiPropUtils (upval), roblox_component (val), inline_component (val)
                            -- upvalues: a4 (upval), u60 (val), Signals (upval), a3 (upval)
                            -- upvalues: buildInputsForNestedComponent (upval), a2 (upval), u64 (val)
                            -- upvalues: buildConfigForComponent (upval), a5 (upval), FFlagSduiErrorPaths (upval)
                            -- upvalues: identifier (val)
                            local v1 = SduiPropUtils.resolveTemplate(roblox_component, inline_component, a4)
                            local u8 = inline_component ~= nil
                            local inputs = if not u60 then nil else u60.inputs

                            return buildConfigForComponent(
                                v1,
                                Signals.createComputed(function(a1)
                                    -- Line: 274
                                    -- upvalues: u8 (val), a3 (upval), inputs (val)
                                    -- upvalues: buildInputsForNestedComponent (upval), a2 (upval), a4 (upval)
                                    -- upvalues: u64 (upval)
                                    local v1

                                    if u8 then
                                        v1 = table.clone(a3(a1))
                                    elseif inputs then
                                        buildInputsForNestedComponent(
                                            a3,
                                            inputs,
                                            a2,
                                            a1,
                                            {},
                                            a4
                                        )
                                    end

                                    if u64 then
                                        local value = if not u64.input_data then
                                            nil
                                        else
                                            if not u64.input_data.kind then
                                                nil
                                            else
                                                if not u64.input_data.kind.value then
                                                    nil
                                                else
                                                    u64.input_data.kind.value

                                        if typeof(value) == "table" then
                                            for i, j in value do
                                                v1[i] = j
                                            end
                                        end
                                    end

                                    return v1
                                end),
                                a4,
                                a5,
                                nil,
                                if not u8 then nil else a2,
                                nil,
                                if not FFlagSduiErrorPaths then nil else if u8 then nil else roblox_component,
                                if not FFlagSduiErrorPaths then nil else identifier
                            )
                        end)

                        if not success then
                            v2 = {
                                message = ("Failed to build ordered_template_data entry for identifier %*: %*"):format(identifier, (SduiParseHelpers.stringifyValue(err))),
                                name = a4.debugName,
                                componentType = a4.currentComponentType,
                                parserName = a4.currentParserName,
                            }

                            if FFlagSduiErrorPaths then
                                addSduiErrorContextFields(v2, a4.errorContext)
                            end

                            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v2, a4.appPage)
                        elseif err and SduiPropUtils.isComponentVisible(err, a1) then
                            table.insert(v5, err)
                        end
                    else
                        v1 = {
                            message = ("No roblox_component or inline_component for identifier \"%*\" in ordered_template_data (not in template_data_map or feed entry)"):format(identifier),
                            name = a4.debugName,
                            componentType = a4.currentComponentType,
                            parserName = a4.currentParserName,
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v1, a4.errorContext)
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.UnknownTemplateDataIdentifier, v1, a4.appPage)
                    end
                end
            end

            return v5
        end)

        if success then
            return {data = err}
        end

        local v1 = {
            message = ("Failed to build ordered_template_data component list: %*"):format((SduiParseHelpers.stringifyValue(err))),
            name = a4.debugName,
            componentType = a4.currentComponentType,
            parserName = a4.currentParserName,
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, a4.errorContext)
        end

        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a4.appPage)

        return {data = {}}
    end), PropResultCategory.PropSignal
end

function buildLazyNestedComponentListProp(a1, a2, a3, a4, a5, a6)
    -- Line: 395
    -- upvalues: SduiPropUtils (val), buildItemList (val), FFlagSduiErrorPaths (val), PropResultCategory (val)
    -- upvalues: Signals (val), buildInputsForNestedComponent (val), SduiParseHelpers (val)
    -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val), buildConfigForComponent (val)
    -- upvalues: buildOrderedTemplateDataList (val), buildLazyNestedComponentListProp (val), buildComponentList (val)
    -- types: a1: string
    local currentComponentType = a5.currentComponentType
    local currentParserName = a5.currentParserName

    if a1 == "array_map" then
        local u12 = SduiPropUtils.resolveTemplateFromData(a2, a5)
        local binding_path = a2.binding_path

        if binding_path == nil or binding_path == "" then
            error((("No bindingPath specified for roblox_component %*"):format(a2.roblox_component)))
        end

        local u25 = a2.inline_component ~= nil
        local u26 = nil

        return (SduiPropUtils.generateDynamicBindingPropValue(
            binding_path,
            a3,
            a5,
            a4,
            function(a1, a2_2)
                -- Line: 426
                -- upvalues: u26 (ref), buildItemList (upval), u12 (val), a2 (val), a4 (val), a5 (val), a6 (val)
                -- upvalues: a3 (val), u25 (val), FFlagSduiErrorPaths (upval)
                local v1 = buildItemList
                local inputs = a2.inputs
                local roblox_component = if not FFlagSduiErrorPaths then
                    nil
                else
                    if u25 then nil else a2.roblox_component
                u26 = v1(u12, a1, inputs, a4, a5, a6, u26, a3, a2_2, u25, roblox_component)

                return u26
            end
        )), PropResultCategory.PropSignal
    end

    if a1 == "item_list" then
        if typeof(a2) ~= "table" then
            error((("Missing or invalid templateDataList %*"):format((typeof(a2)))))
        end

        local items = a2.items

        if typeof(items) ~= "table" then
            error((("Missing or invalid templateDataList.items %*"):format((typeof(a2)))))
        end

        return Signals.createComputed(function(a1)
            -- Line: 457
            -- upvalues: items (val), SduiPropUtils (upval), a5 (val), a4 (val), Signals (upval)
            -- upvalues: buildInputsForNestedComponent (upval), a3 (val), SduiParseHelpers (upval)
            -- upvalues: currentComponentType (val), currentParserName (val), FFlagSduiErrorPaths (upval)
            -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
            -- upvalues: buildConfigForComponent (upval), a6 (val)
            local success, err = pcall(function()
                -- Line: 458
                -- upvalues: items (upval), SduiPropUtils (upval), a5 (upval), a4 (upval), Signals (upval)
                -- upvalues: buildInputsForNestedComponent (upval), a3 (upval), SduiParseHelpers (upval)
                -- upvalues: currentComponentType (upval), currentParserName (upval), FFlagSduiErrorPaths (upval)
                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
                -- upvalues: buildConfigForComponent (upval), a6 (upval), a1 (val)
                local roblox_component, v1, v2, v3
                local v4 = {}
                local v5 = nil
                local v6 = nil

                for i, j in items, v5, v6 do
                    v2 = SduiPropUtils.resolveTemplateFromData(j, a5)
                    v3 = j.inline_component ~= nil
                    local inputs = j.inputs
                    v1 = buildConfigForComponent
                    roblox_component = if not FFlagSduiErrorPaths then
                        nil
                    else
                        if v3 then nil else j.roblox_component
                    v1 = v1(
                        v2,
                        if not v3 then
                            Signals.createComputed(function(a1)
                                -- Line: 472
                                -- upvalues: inputs (val), buildInputsForNestedComponent (upval), a4 (upval), a3 (upval)
                                -- upvalues: a5 (upval), SduiParseHelpers (upval), currentComponentType (upval)
                                -- upvalues: currentParserName (upval), FFlagSduiErrorPaths (upval)
                                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
                                local u1 = {}

                                if inputs then
                                    local success, err = pcall(function()
                                        -- Line: 475
                                        -- upvalues: buildInputsForNestedComponent (upval), a4 (upval), inputs (upval)
                                        -- upvalues: a3 (upval), a1 (val), u1 (val), a5 (upval)
                                        buildInputsForNestedComponent(a4, inputs, a3, a1, u1, a5)
                                    end)

                                    if not success then
                                        local v1 = {
                                            message = ("Failed to build inputs for nested component in item_list: %*"):format((SduiParseHelpers.stringifyValue(err))),
                                            name = a5.debugName,
                                            componentType = currentComponentType,
                                            parserName = currentParserName,
                                        }

                                        if FFlagSduiErrorPaths then
                                            addSduiErrorContextFields(v1, a5.errorContext)
                                        end

                                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)
                                    end
                                end

                                return u1
                            end)
                        else
                            a4,
                        a5,
                        a6,
                        nil,
                        if not v3 then nil else a3,
                        nil,
                        roblox_component
                    )

                    if v1 and SduiPropUtils.isComponentVisible(v1, a1) then
                        table.insert(v4, v1)
                    end
                end

                return v4
            end)

            if success then
                return {data = err}
            end

            local v1 = {
                message = ("Failed to build item_list component list: %*"):format((SduiParseHelpers.stringifyValue(err))),
                name = a5.debugName,
                componentType = currentComponentType,
                parserName = currentParserName,
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v1, a5.errorContext)
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a5.appPage)

            return {data = {}}
        end), PropResultCategory.PropSignal
    end

    if a1 == "ordered_template_data" then
        return buildOrderedTemplateDataList(a2, a3, a4, a5, a6)
    end

    if a1 == "conditional" then
        return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, buildLazyNestedComponentListProp),
            PropResultCategory.PropSignal
    end

    if a1 == "component_list" then
        return buildComponentList(a1, a2, a3, a4, a5, a6)
    end

    error((("Could not build prop. Unknown propDefinitionType: %*"):format(a1)))
end

return buildLazyNestedComponentListProp