-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.MagicMock
-- Decompile time: 15.21 ms

local symbols = require(script.Parent.symbols)
local Spy = require(script.Parent.Spy)
local setReturnValue = require(script.Parent.setReturnValue)
local setSideEffect = require(script.Parent.setSideEffect)

local function isKeyInSpec(a1, a2) -- Line: 8; upvalues: symbols (val)
    local u4 = a1[symbols.Spec]

    if not u4 then
        return true
    end

    local success, err = pcall(function() -- Line: 11; upvalues: u4 (val), a2 (val)
        return u4[a2]
    end)

    return success and err
end

local u21 = {}
u21.is = require(script.Parent.isAMagicMock)
local u27 = {}

function u27.__tostring(a1) -- Line: 24; upvalues: symbols (val)
    local v1 = getmetatable(a1)
    local v2 = {"id=" .. v1[symbols.Address]}
    local v3 = v1[symbols.Name]

    if v3 ~= nil and v3 ~= "mock" then
        table.insert(v2, "name=" .. v3)
    end

    return "<MagicMock " .. (table.concat(v2, " ")) .. ">"
end

function u27.__index(a1, a2) -- Line: 36; upvalues: symbols (val), u21 (val)
    local v1
    local v2 = getmetatable(a1)
    local u7 = v2[symbols.Spec]

    if not u7 then
        v1 = true
    else
        local success, err = pcall(function() -- Line: 11; upvalues: u7 (val), a2 (val)
            return u7[a2]
        end)
        v1 = success and err
    end

    if not v1 then
        error(string.format("MagicMock Error: Cannot index key %q since it is out of spec.", (tostring(a2))))
    end

    v1 = v2[symbols.Children][a2]

    if v1 == nil then
        v1 = u21.new({name = v2[symbols.Name] .. "." .. tostring(a2)})
        v2[symbols.Children][a2] = v1

        return v1
    end

    if v1 == symbols.None then
        return nil
    end

    return v1
end

function u27.__newindex(a1, a2, a3) -- Line: 56; upvalues: symbols (val), Spy (val)
    local None, v1
    local v2 = getmetatable(a1)
    local u8 = v2[symbols.Spec]

    if not u8 then
        v1 = true
    else
        local success, err = pcall(function() -- Line: 11; upvalues: u8 (val), a2 (val)
            return u8[a2]
        end)
        v1 = success and err
    end

    if not v1 then
        error(string.format("MagicMock Error: Cannot write key %q since it is out of spec", (tostring(a2))))
    end

    if type(a3) ~= "function" then
        None = if a3 ~= nil then a3 else symbols.None
    else
        local v3
        _, v3 = Spy.new(a3)
        None = v3
    end

    if a2 == symbols.ReturnValue then
        v2[symbols.ReturnValue] = {None, n = 1}
        return
    end

    v2[symbols.Children][a2] = None
end

local function isTuple(a1) -- Line: 78; upvalues: symbols (val), u21 (val)
    if type(a1) == "table" and a1[symbols.isTuple] then
        return not u21.is(a1)
    end
end

local function getReturnValue(a1, ...) -- Line: 84; upvalues: symbols (val), Spy (val), u21 (val)
    if a1[symbols.ReturnValue] then
        return a1[symbols.ReturnValue]
    end

    local v1 = a1[symbols.SideEffect]

    if not v1 then
        return nil
    end

    v1.calls = v1.calls + 1

    if type(v1.value) ~= "function" and not Spy.is(v1.value) then
        if type(v1.value) ~= "table" then
            error("MagicMock Error: Invalid SideEffect")
            return nil
        end

        local calls = v1.calls
        local value_3 = v1.value
        local v2 = if not (if type(value_3) ~= "table" then
            nil
        else
            if not value_3[symbols.isTuple] then nil else not u21.is(value_3)) then
            v1.value[calls]
        else
            v1.value.values[calls]

        if v2 then
            return {v2}
        end

        error("MagicMock Error: SideEffect iteration reached")

        return nil
    end

    return {v1.value(...)}
end

function u27.__call(a1, ...) -- Line: 117; upvalues: getReturnValue (val), u21 (val), symbols (val)
    local v1 = getmetatable(a1)
    local v2 = {args = table.pack(...), result = getReturnValue(v1, ...)}

    if v2.result == nil then
        v2.result = {u21.new({name = v1[symbols.Name] .. "()"}), n = 1}
        v1[symbols.ReturnValue] = v2.result
    elseif v2.result ~= symbols.None then
        local v3 = v2.result[1]

        if if type(v3) ~= "table" then
            nil
        else
            if not v3[symbols.isTuple] then nil else not u21.is(v3) then
            v2.result = v2.result[1].values
        end
    else
        v2.result = {n = 1}
    end

    table.insert(v1[symbols.Calls], v2)

    return table.unpack(v2.result)
end

local function operation(a1) -- Line: 144; upvalues: symbols (val), u21 (val)
    return function(a1_2, a2) -- Line: 145; upvalues: a1 (val), symbols (upval), u21 (upval)
        local v1, v2

        if type(a1_2) == "string" or not getmetatable(a1_2) then
            v1 = getmetatable(a2)
            v2 = string.format("__r_%s()", a1)
        else
            v1 = getmetatable(a1_2)
            v2 = string.format("__%s()", a1)
        end

        local v3 = v1[symbols.Operations][v2]

        if v3 ~= nil then
            return v3
        end

        local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
        v1[symbols.Operations][v2] = v4

        return v4
    end
end

local u35 = "add"

function u27.__add(a1, a2) -- Line: 145; upvalues: u35 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u35)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u35)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u37 = "sub"

function u27.__sub(a1, a2) -- Line: 145; upvalues: u37 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u37)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u37)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u39 = "div"

function u27.__div(a1, a2) -- Line: 145; upvalues: u39 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u39)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u39)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u41 = "mul"

function u27.__mul(a1, a2) -- Line: 145; upvalues: u41 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u41)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u41)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u43 = "mod"

function u27.__mod(a1, a2) -- Line: 145; upvalues: u43 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u43)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u43)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u45 = "pow"

function u27.__pow(a1, a2) -- Line: 145; upvalues: u45 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u45)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u45)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u47 = "neg"

function u27.__unm(a1, a2) -- Line: 145; upvalues: u47 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u47)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u47)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

local u49 = "concat"

function u27.__concat(a1, a2) -- Line: 145; upvalues: u49 (val), symbols (val), u21 (val)
    local v1, v2

    if type(a1) == "string" or not getmetatable(a1) then
        v1 = getmetatable(a2)
        v2 = string.format("__r_%s()", u49)
    else
        v1 = getmetatable(a1)
        v2 = string.format("__%s()", u49)
    end

    local v3 = v1[symbols.Operations][v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = u21.new({name = v1[symbols.Name] .. "." .. v2})
    v1[symbols.Operations][v2] = v4

    return v4
end

function u21.new(a1) -- Line: 176; upvalues: symbols (val), u27 (val), setReturnValue (val), setSideEffect (val)
    local u4 = a1 or {}

    local function getName() -- Line: 179; upvalues: u4 (ref)
        if u4.name then
            return u4.name
        end

        if u4.spec then
            return (tostring(u4.spec))
        end

        return "mock"
    end

    local v1 = {}
    local v2 = {[symbols.isMagicMock] = true}
    v2[symbols.Address] = (tostring(v1))
    local Name = symbols.Name
    v2[Name] = if u4.name then
        u4.name
    else
        if not u4.spec then "mock" else tostring(u4.spec)
    v2[symbols.Operations] = {}
    v2[symbols.Calls] = {}
    v2[symbols.Children] = {}
    v2[symbols.Spec] = u4.spec or nil
    v2[symbols.ReturnValue] = nil
    v2[symbols.SideEffect] = nil

    for k, v in pairs(u27) do
        v2[k] = v
    end

    local v3 = setmetatable(v1, v2)

    if u4.returnValue then
        setReturnValue(v3, u4.returnValue)
    end

    if u4.sideEffect then
        setSideEffect(v3, u4.sideEffect)
    end

    return v3
end

function u21.is(a1) -- Line: 218; upvalues: symbols (val)
    local v1 = getmetatable(a1)

    if v1 then
        return v1[symbols.isMagicMock] ~= nil
    end

    return false
end

return u21