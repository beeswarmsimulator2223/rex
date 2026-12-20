-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-0.1.0"].mock.MagicMock
-- Decompile time: 2.65 ms

local symbols = require(script.Parent.symbols)
local Spy = require(script.Parent.Spy)
local u10 = {}
local u11 = {}

function u11.__index(a1, a2) -- Line: 7; upvalues: symbols (val), u10 (val)
    local v1 = getmetatable(a1)
    local v2 = v1[symbols.Children][a2]

    if v2 == nil then
        v2 = u10.new()
        v1[symbols.Children][a2] = v2

        return v2
    end

    if v2 == symbols.None then
        return nil
    end

    return v2
end

function u11.__newindex(a1, a2, a3) -- Line: 22; upvalues: Spy (val), symbols (val)
    local v1 = getmetatable(a1)

    if type(a3) == "function" then
        local v2
        _, v2 = Spy.new(a3)
        a3 = v2
    elseif a3 == nil then
        a3 = symbols.None
    end

    if a2 == symbols.ReturnValue then
        v1[symbols.ReturnValue] = {a3, n = 1}
        return
    end

    v1[symbols.Children][a2] = a3
end

function u11.__call(a1, ...) -- Line: 39; upvalues: symbols (val), u10 (val)
    local v1 = getmetatable(a1)
    local v2 = {args = table.pack(...), result = v1[symbols.ReturnValue]}

    if v2.result == nil then
        v2.result = {u10.new(), n = 1}
        v1[symbols.ReturnValue] = v2.result
    elseif v2.result == symbols.None then
        v2.result = {n = 1}
    end

    table.insert(v1[symbols.Calls], v2)

    return table.unpack(v2.result)
end

function u10.new(a1) -- Line: 60; upvalues: symbols (val), u11 (val)
    local v1 = {
        [symbols.Calls] = {},
        [symbols.Children] = {},
        [symbols.Lock] = a1,
        [symbols.ReturnValue] = nil,
    }

    for k, v in pairs(u11) do
        v1[k] = v
    end

    return (setmetatable(
        {},
        v1
    ))
end

return u10