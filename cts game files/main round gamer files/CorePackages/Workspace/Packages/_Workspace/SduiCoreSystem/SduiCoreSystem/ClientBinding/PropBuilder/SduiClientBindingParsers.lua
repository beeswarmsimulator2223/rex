-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiClientBindingParsers
-- Decompile time: 34.91 ms

local parseStruct
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)
require(Parent.Foundation)
require(Parent.ReactFocusNavigation)

local InputHandlers = require(Parent.InputHandlers)
local getSduiTokensStore = require(SduiCoreSystem.ClientBinding.getSduiTokensStore)
local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local splitDottedPath = require(SduiCoreSystem.ClientBinding.splitDottedPath)
local parsePymkItems = require(SduiCoreSystem.ClientBinding.PropBuilder.parsePymkItems)
local FFlagSduiPropParsersShouldHandleTokens = require(Parent.SharedFlags).FFlagSduiPropParsersShouldHandleTokens
local FFlagSduiUnwrapStructPropEnvelope = require(Parent.SharedFlags).FFlagSduiUnwrapStructPropEnvelope

local function resolveTokenValueToNumber(a1, a2) -- Line: 20; upvalues: splitDottedPath (val); types: a2: string
    local v1, v2, v3
    local v4 = a1
    local v5 = splitDottedPath(if not (string.sub(a2, 1, 1) == "-") then a2 else string.sub(a2, 2))
    local v6 = #v5
    local v7 = nil
    local v8 = nil

    for i, j in v5, v7, v8 do
        v1 = v4[j]

        if i ~= v6 and typeof(v1) ~= "table" then
            error((("Token path %* invalid"):format(v3)))
        end

        v4 = v4[j]
    end

    if typeof(v4) ~= "number" then
        error((("Token path %* did not resolve to a number: %*"):format(v3, a2)))
    end

    if v2 then
        return v4 * -1
    end

    return v4
end

local function getTokenOrNumber(a1, a2, a3, a4)
    -- Line: 44
    -- upvalues: getSduiTokensStore (val), resolveTokenValueToNumber (val)
    -- types: a3: boolean, a4: string
    local v1 = tonumber(a1)

    if v1 then
        if not a3 then
            return v1
        end

        local v2 = getSduiTokensStore().getTokens(a2, a4)

        return v1 * (v2 and v2.Config.UI.Scale or 1)
    end

    if typeof(a1) ~= "string" then
        error("Expected number or token string, got " .. typeof(a1))
        return
    end

    local success, err = pcall(function()
        -- Line: 59
        -- upvalues: resolveTokenValueToNumber (upval), getSduiTokensStore (upval), a2 (val), a4 (val), a1 (val)
        return (resolveTokenValueToNumber(getSduiTokensStore().getTokens(a2, a4), a1))
    end)

    if success and err then
        return err
    end

    error(if typeof(err) ~= "string" then nil else err)
end

local u47 = if not FFlagSduiPropParsersShouldHandleTokens then
    function(a1, a2, a3) -- Line: 94; upvalues: getSduiTokensStore (val); types: a1: string, a3: boolean
        local success, err = pcall(function()
            -- Line: 95
            -- upvalues: a1 (val), a3 (val), getSduiTokensStore (upval), a2 (val)
            local v1 = string.split(a1, ",")

            if #v1 ~= 4 then
                error("Not enough components in string to parse UDim2")
                return
            end

            local v2 = tonumber(v1[2]) or 0
            local v3 = tonumber(v1[4]) or 0

            if a3 then
                local v4 = getSduiTokensStore().getTokens(a2, "parseUDim2")
                v2 = v2 * (v4 and v4.Config.UI.Scale or 1)
                v3 = v3 * (v4 and v4.Config.UI.Scale or 1)
            end

            return UDim2.new(tonumber(v1[1]) or 0, v2, tonumber(v1[3]) or 0, v3)
        end)

        if success and err then
            return err
        end

        error(if typeof(err) ~= "string" then nil else err)
    end
else
    function(a1, a2, a3) -- Line: 76; upvalues: getTokenOrNumber (val); types: a1: string, a3: boolean
        local success, err = pcall(function()
            -- Line: 77
            -- upvalues: a1 (val), getTokenOrNumber (upval), a2 (val), a3 (val)
            local v1 = string.split(a1, ",")

            if #v1 == 4 then
                return UDim2.new(tonumber(v1[1]) or 0, getTokenOrNumber(v1[2], a2, a3, "parseUDim2"), tonumber(v1[3]) or 0, (getTokenOrNumber(v1[4], a2, a3, "parseUDim2")))
            end

            error("Not enough components in string to parse UDim2")
        end)

        if success and err then
            return err
        end

        error(if typeof(err) ~= "string" then nil else err)
    end
local u51 = if not FFlagSduiPropParsersShouldHandleTokens then
    function(a1, a2, a3) -- Line: 139; upvalues: getSduiTokensStore (val); types: a1: string, a3: boolean
        local success, err = pcall(function()
            -- Line: 140
            -- upvalues: a1 (val), a3 (val), getSduiTokensStore (upval), a2 (val)
            local v1 = string.split(a1, ",")

            if #v1 ~= 2 then
                error("Not enough components in string to parse UDim")
                return
            end

            local v2 = tonumber(v1[2]) or 0

            if a3 then
                local v3 = getSduiTokensStore().getTokens(a2, "parseUDim2")
                v2 = v2 * (v3 and v3.Config.UI.Scale or 1)
            end

            return UDim.new(tonumber(v1[1]) or 0, v2)
        end)

        if success and err then
            return err
        end

        error(if typeof(err) ~= "string" then nil else err)
    end
else
    function(a1, a2, a3) -- Line: 122; upvalues: getTokenOrNumber (val); types: a1: string, a3: boolean
        local success, err = pcall(function()
            -- Line: 123
            -- upvalues: a1 (val), getTokenOrNumber (upval), a2 (val), a3 (val)
            local v1 = string.split(a1, ",")

            if #v1 == 2 then
                return UDim.new(tonumber(v1[1]) or 0, (getTokenOrNumber(v1[2], a2, a3, "parseUDim")))
            end

            error("Not enough components in string to parse UDim")
        end)

        if success and err then
            return err
        end

        error(if typeof(err) ~= "string" then nil else err)
    end

local function parseNumber(a1, a2, a3) -- Line: 165; upvalues: getSduiTokensStore (val); types: a3: boolean
    local success, err = pcall(function() -- Line: 170; upvalues: a1 (val)
        return (tonumber(a1))
    end)

    if success and err then
        if not a3 then
            return err
        end

        local v1 = getSduiTokensStore().getTokens(a2, "parseUDim2")

        return err * (v1 and v1.Config.UI.Scale or 1)
    end

    error(if typeof(err) ~= "string" then nil else err)
end

local unwrapStruct = nil

local function isStructEnvelope(a1) -- Line: 210
    local fields = a1.fields

    if typeof(fields) ~= "table" then
        return false
    end

    for i in a1 do
        if i ~= "fields" then
            return false
        end
    end

    local v1 = false

    for j, k in fields do
        if typeof(k) ~= "table" then
            return false
        end

        if typeof(k.kind) == "table" and typeof(k.kind.type) == "string" then
            v1 = true
        end
    end

    return v1 or next(fields) == nil
end

function parseStruct(a1)
    -- Line: 234
    -- upvalues: FFlagSduiUnwrapStructPropEnvelope (val), isStructEnvelope (val), unwrapStruct (ref)
    -- upvalues: ProtoVariableMapper (val), parseStruct (val)
    local v1

    if typeof(a1) ~= "table" then
        return a1
    end

    if FFlagSduiUnwrapStructPropEnvelope and isStructEnvelope(a1) then
        return unwrapStruct(a1)
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if typeof(i) ~= "string" then i else ProtoVariableMapper.mapPropName(i)
        v2[v1] = if typeof(j) ~= "table" then j else parseStruct(j)
    end

    return v2
end

local unwrapStructValue = nil

local function unwrapStructList(a1) -- Line: 253; upvalues: unwrapStructValue (ref)
    local values
    local v1 = {}

    if typeof(if typeof(a1) ~= "table" then nil else a1.values) ~= "table" then
        return v1
    end

    for i, j in values do
        v1[i] = (unwrapStructValue(j))
    end

    return v1
end

function unwrapStructValue(a1) -- Line: 273; upvalues: parseStruct (val), unwrapStructList (val)
    if typeof(a1) ~= "table" then
        return a1
    end

    local kind = a1.kind

    if typeof(kind) == "table" and typeof(kind.type) == "string" then
        if kind.type == "null_value" then
            return nil
        end

        if kind.type == "struct_value" then
            return parseStruct(kind.value)
        end

        if kind.type == "list_value" then
            return (unwrapStructList(kind.value))
        end

        return kind.value
    end

    return parseStruct(a1)
end

function unwrapStruct(a1) -- Line: 301; upvalues: ProtoVariableMapper (val), unwrapStructValue (ref)
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.fields, v3, v4 do
        v1 = if typeof(i) ~= "string" then i else ProtoVariableMapper.mapPropName(i)
        v2[v1] = (unwrapStructValue(j))
    end

    return v2
end

local function parseColor3(a1) -- Line: 345
    if typeof(a1) == "Color3" then
        return a1
    end

    if typeof(a1) == "string" then
        local success, err = pcall(function() -- Line: 350; upvalues: a1 (val)
            return Color3.fromHex(a1)
        end)

        if success then
            return err
        end

        return nil
    end

    if typeof(a1) == "table" and typeof(a1.Color3) == "Color3" then
        return a1.Color3
    end

    error((("Could not resolve Color3 from input: %*"):format(a1)))
end

local u76 = {startOpacity = 0, endOpacity = 1, degree = 270}
u76.startColor = Color3.new(0, 0, 0)
u76.endColor = Color3.new(0, 0, 0)

return {
    parseUDim = u51,
    parseUDim2 = u47,
    parseNumber = parseNumber,
    applyTokenScaling = function(a1, a2) -- Line: 15; types: a1: number
        return a1 * (a2 and a2.Config.UI.Scale or 1)
    end,
    parseUiScaledNumber = function(a1, a2) -- Line: 184; upvalues: parseNumber (val)
        return parseNumber(a1, a2, true)
    end,
    parseUiScaledUDim = function(a1, a2) -- Line: 188; upvalues: u51 (val); types: a1: string
        return u51(a1, a2, true)
    end,
    parseUiScaledUDim2 = function(a1, a2) -- Line: 192; upvalues: u47 (val); types: a1: string
        return u47(a1, a2, true)
    end,
    parseStruct = parseStruct,
    parseArrayOfStruct = function(a1) -- Line: 313; upvalues: parseStruct (val)
        if typeof(a1) ~= "table" then
            return a1
        end

        local v1 = {}

        for i, j in a1 do
            v1[i] = (parseStruct(j))
        end

        return v1
    end,
    parsePymkItems = parsePymkItems,
    parseStringArray = function(a1) -- Line: 335
        if typeof(a1) ~= "table" then
            return nil
        end

        return a1.items or a1
    end,
    parseToString = function(a1) -- Line: 324
        if a1 == nil then
            return nil
        end

        return (tostring(a1))
    end,
    parseColor3 = parseColor3,
    parseGradient = function(a1) -- Line: 372; upvalues: parseStruct (val), u76 (val), parseColor3 (val)
        local v1 = parseStruct(a1)

        if typeof(v1) ~= "table" then
            error((("Could not resolve gradient from input: %*"):format(a1)))
        end

        local startColor = if v1.startColor ~= nil then
            parseColor3(v1.startColor)
        else
            u76.startColor
        local endColor = if v1.endColor ~= nil then
            parseColor3(v1.endColor)
        else
            u76.endColor

        if startColor == nil or endColor == nil then
            error((("Could not resolve gradient colors from input: %*"):format(a1)))
        end

        if v1.startOpacity ~= nil and typeof(v1.startOpacity) ~= "number" then
            error((("Could not resolve gradient startOpacity from input: %*"):format(a1)))
        end

        if v1.endOpacity ~= nil and typeof(v1.endOpacity) ~= "number" then
            error((("Could not resolve gradient endOpacity from input: %*"):format(a1)))
        end

        if v1.degree ~= nil and typeof(v1.degree) ~= "number" then
            error((("Could not resolve gradient degree from input: %*"):format(a1)))
        end

        local v2 = {startColor = startColor, endColor = endColor}
        local startOpacity_2 = if v1.startOpacity ~= nil then
            v1.startOpacity
        else
            u76.startOpacity
        v2.startOpacity = startOpacity_2
        local endOpacity_2 = if v1.endOpacity ~= nil then v1.endOpacity else u76.endOpacity
        v2.endOpacity = endOpacity_2
        local degree_2 = if v1.degree ~= nil then v1.degree else u76.degree
        v2.degree = degree_2

        return v2
    end,
    parseColorPropLegacy = function(a1) -- Line: 405
        if typeof(a1) == "string" then
            return Color3.fromHex(a1)
        end

        return a1
    end,
    parseFocusNavActions = function(a1) -- Line: 415; upvalues: InputHandlers (val)
        if typeof(a1) ~= "table" then
            return nil
        end

        local v1 = {}

        if typeof(a1.keys) == "table" then
            for i, j in a1.keys do
                if typeof(j) == "EnumItem" and typeof(i) == "string" then
                    v1[j] = i
                end
            end
        end

        local v2 = {}

        if typeof(a1.events) == "table" then
            local v3

            for k, n in a1.events do
                if typeof(k) == "string" and typeof(n) == "function" then
                    v3 = {handler = InputHandlers.onRelease(n)}
                    v2[k] = v3
                end
            end
        end

        return {keys = v1, events = v2}
    end,
}