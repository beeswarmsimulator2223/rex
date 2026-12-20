-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.Spy
-- Decompile time: 1.68 ms

local symbols = require(script.Parent.symbols)
local isAMagicMock = require(script.Parent.isAMagicMock)
local u10 = {}
u10.__index = u10

function u10.__call(a1, ...) -- Line: 9
    return a1.inner(...)
end

local u12 = {}

setmetatable(
    u12,
    {__mode = "kv"}
)

function u10.new(a1) -- Line: 16; upvalues: symbols (val), u10 (val), u12 (val)
    local u1 = {}
    u1[symbols.isSpy] = true
    u1[symbols.Calls] = {}

    setmetatable(u1, u10)

    local function v1(...) -- Line: 23; upvalues: a1 (val), u1 (val), symbols (upval)
        local v1 = {args = table.pack(...), result = table.pack(a1(...))}
        table.insert(u1[symbols.Calls], v1)

        return table.unpack(v1.result)
    end

    u1.inner = v1
    u12[v1] = u1

    return u1, v1
end

function u10.lookup(a1) -- Line: 38; upvalues: u12 (val)
    return u12[a1]
end

function u10.is(a1) -- Line: 42; upvalues: isAMagicMock (val), symbols (val)
    if isAMagicMock(a1) then
        return false
    end

    local v1 = false

    if type(a1) == "table" then
        v1 = a1[symbols.isSpy] ~= nil
    end

    return v1
end

return u10