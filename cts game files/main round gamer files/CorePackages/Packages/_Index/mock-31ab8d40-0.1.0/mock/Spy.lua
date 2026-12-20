-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-0.1.0"].mock.Spy
-- Decompile time: 1.08 ms

local symbols = require(script.Parent.symbols)
local u5 = {}
u5.__index = u5
local u6 = {}

setmetatable(
    u6,
    {__mode = "kv"}
)

function u5.new(a1) -- Line: 12; upvalues: symbols (val), u5 (val), u6 (val)
    local u1 = {}
    u1[symbols.Calls] = {}

    setmetatable(u1, u5)

    local function v1(...) -- Line: 18; upvalues: a1 (val), u1 (val), symbols (upval)
        local v1 = {args = table.pack(...), result = table.pack(a1(...))}
        table.insert(u1[symbols.Calls], v1)

        return table.unpack(v1.result)
    end

    u1.inner = v1
    u6[v1] = u1

    return u1, v1
end

function u5.lookup(a1) -- Line: 33; upvalues: u6 (val)
    return u6[a1]
end

return u5