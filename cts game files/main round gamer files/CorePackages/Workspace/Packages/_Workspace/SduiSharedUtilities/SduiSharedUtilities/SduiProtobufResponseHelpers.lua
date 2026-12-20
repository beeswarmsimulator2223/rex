-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiProtobufResponseHelpers
-- Decompile time: 12.83 ms

local camelCaseKeysDeep, unwrapSandboxValue
local HttpService = game:GetService("HttpService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local getProtoVariableMapper = require(Parent.SduiCoreSystem).getProtoVariableMapper

require(SduiSharedUtilities.SduiIntegrationTypes)

local FFlagSduiHydrationDataCamelCasePropertyKeys = require(Parent.SharedFlags).FFlagSduiHydrationDataCamelCasePropertyKeys
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent
local FFlagSduiSandboxContentInputData = (require(Parent.SharedFlags)).FFlagSduiSandboxContentInputData

local function decodeProto(a1, a2) -- Line: 22
    return a1.decode(if typeof(a2) ~= "string" then a2 else buffer.fromstring(a2))
end

local function decodeProtobufJson(a1, a2) -- Line: 34; upvalues: HttpService (val)
    return a1.jsonDecode(HttpService:JSONDecode(if typeof(a2) ~= "buffer" then a2 else buffer.tostring(a2)))
end

function camelCaseKeysDeep(a1) -- Line: 59; upvalues: getProtoVariableMapper (val), camelCaseKeysDeep (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = getProtoVariableMapper().camelCaseKeys(a1)

    for i, j in v1 do
        v1[i] = (camelCaseKeysDeep(j))
    end

    return v1
end

local function parseListContentPropNames(a1) -- Line: 72; upvalues: getProtoVariableMapper (val)
    local u2 = getProtoVariableMapper()

    local function map(a1) -- Line: 74; upvalues: u2 (val); types: a1: string?
        if a1 ~= nil then
            return (u2.mapPropName(a1))
        end

        return nil
    end

    local v1 = {}
    local itemsProp = a1.itemsProp
    v1.itemsProp = if itemsProp == nil then nil else u2.mapPropName(itemsProp)
    local itemGapProp = a1.itemGapProp
    v1.itemGapProp = if itemGapProp == nil then nil else u2.mapPropName(itemGapProp)
    local gapAfterFirstItemProp = a1.gapAfterFirstItemProp
    v1.gapAfterFirstItemProp = if gapAfterFirstItemProp == nil then
        nil
    else
        u2.mapPropName(gapAfterFirstItemProp)
    local samePoolItemGapProp = a1.samePoolItemGapProp
    v1.samePoolItemGapProp = if samePoolItemGapProp == nil then
        nil
    else
        u2.mapPropName(samePoolItemGapProp)

    return v1
end

local function parseSurfacing(a1)
    -- Line: 94
    -- upvalues: getProtoVariableMapper (val), FFlagSduiPageListContent (val), camelCaseKeysDeep (val)
    -- upvalues: parseListContentPropNames (val)
    if a1 and a1.kind then
        local kind = a1.kind

        if kind.type ~= nil and kind.value ~= nil then
            local v1, v2
            local v3 = getProtoVariableMapper()

            if not FFlagSduiPageListContent then
                v1 = {}
                v2 = v3.mapPropName(kind.type)
                v1[v2] = (v3.camelCaseKeys(kind.value))

                return v1
            end

            v1 = {}
            v2 = v3.mapPropName(kind.type)
            v1[v2] = (camelCaseKeysDeep(kind.value))
            local fullPage = v1.fullPage

            if fullPage ~= nil and fullPage.listContent ~= nil then
                fullPage.listContent = parseListContentPropNames(fullPage.listContent)
            end

            return v1
        end

        return nil
    end

    return nil
end

local unwrapSandboxStruct = nil

function unwrapSandboxValue(a1) -- Line: 116; upvalues: unwrapSandboxStruct (ref), unwrapSandboxValue (val)
    if typeof(a1) == "table" and typeof(a1.kind) == "table" then
        local kind_2 = a1.kind

        if kind_2.type == "null_value" then
            return nil
        end

        if kind_2.type == "struct_value" then
            return unwrapSandboxStruct(kind_2.value)
        end

        if kind_2.type ~= "list_value" then
            return kind_2.value
        end

        local v1 = {}

        for i, j in if typeof(kind_2.value) ~= "table" then
            {}
        else
            if typeof(kind_2.value.values) ~= "table" then {} else kind_2.value.values do
            v1[i] = (unwrapSandboxValue(j))
        end

        return v1
    end

    return a1
end

function unwrapSandboxStruct(a1) -- Line: 139; upvalues: unwrapSandboxValue (val)
    if typeof(a1) == "table" and typeof(a1.fields) == "table" then
        local v1 = {}

        for i, j in a1.fields do
            v1[i] = (unwrapSandboxValue(j))
        end

        return v1
    end

    return a1
end

return {
    decodeProto = decodeProto,
    decodeProtobufJson = decodeProtobufJson,
    makeProtoResponseDecoder = function(a1) -- Line: 42; upvalues: decodeProto (val)
        return function(a1_2) -- Line: 43; upvalues: decodeProto (upval), a1 (val)
            return decodeProto(a1, a1_2)
        end
    end,
    makeProtobufJsonResponseDecoder = function(a1) -- Line: 51; upvalues: decodeProtobufJson (val)
        return function(a1_2) -- Line: 52; upvalues: decodeProtobufJson (upval), a1 (val)
            return decodeProtobufJson(a1, a1_2)
        end
    end,
    parsePageEntriesFromResponse = function(a1)
        -- Line: 156
        -- upvalues: FFlagSduiSandboxContentInputData (val), unwrapSandboxStruct (ref), parseSurfacing (val)
        local v1 = {}

        if a1.page_entries then
            local category, identifier, input_data, input_data_2, roblox_component, title, v2, v3
            local v4 = nil
            local v5 = nil

            for i, j in a1.page_entries, v4, v5 do
                roblox_component = j.page_entry.roblox_component
                input_data = j.input_data
                    and j.input_data.kind and j.input_data.kind.value

                if FFlagSduiSandboxContentInputData then
                    input_data_2 = j.input_data and j.input_data.kind

                    if input_data_2 and input_data_2.type == "sandbox_content" then
                        input_data = unwrapSandboxStruct(input_data_2.value)
                    end
                end

                identifier = j.page_entry.identifier
                title = j.page_entry.title
                category = j.page_entry.category
                v2 = parseSurfacing(j.page_entry.surfacing)
                v3 = {robloxComponentType = roblox_component}
                v3.identifier = if identifier == "" then nil else identifier
                v3.componentInputData = input_data
                v3.title = title
                v3.category = if category == nil then nil else if category == "" then nil else category
                v3.surfacing = v2

                table.insert(v1, v3)
            end
        end

        return v1
    end,
    parseHydrationDataFromResponse = function(a1)
        -- Line: 192
        -- upvalues: FFlagSduiHydrationDataCamelCasePropertyKeys (val), getProtoVariableMapper (val)
        -- types: a1: table
        local hydration_data = a1.hydration_data

        if hydration_data then
            local v1, v2, v3
            local v4 = nil
            local v5 = nil

            for i, j in hydration_data, v4, v5 do
                v2 = nil
                v3 = nil

                for k, n in j, v2, v3 do
                    if not FFlagSduiHydrationDataCamelCasePropertyKeys then
                        for m, i5 in n do
                            n[getProtoVariableMapper().mapPropName(m)] = i5
                        end
                    else
                        v1 = {}

                        for i6, i7 in n do
                            v1[getProtoVariableMapper().mapPropName(i6)] = i7
                        end

                        for i8, i9 in v1 do
                            n[i8] = i9
                        end
                    end
                end
            end

            local v6 = getProtoVariableMapper()
            v4 = {}

            for i10, i11 in hydration_data do
                if i11 then
                    v4[v6.mapPropName(i10)] = i11
                end
            end

            for i12, i13 in v4 do
                hydration_data[i12] = i13
            end
        end

        return hydration_data
    end,
    parseLocalizedLiteralsFromResponse = function(a1) -- Line: 235; types: a1: table
        if a1.localized_literals then
            return a1.localized_literals
        end

        return nil
    end,
    parseTemplateEntriesFromResponse = function(a1, a2) -- Line: 249; types: a1: table, a2: boolean?
        local v1 = {}
        local v2 = {}
        local v3 = {}

        if a1.templates then
            local v4 = nil
            local v5 = nil

            for i, j in a1.templates, v4, v5 do
                v2[j.roblox_component] = j.template

                if a2 then
                    v3[j.roblox_component] = i
                end

                v1[i] = j.template
            end
        end

        return v1, v2, v3
    end,
}