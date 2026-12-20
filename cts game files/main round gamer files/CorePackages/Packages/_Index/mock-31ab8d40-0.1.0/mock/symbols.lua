-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-0.1.0"].mock.symbols
-- Decompile time: 2.02 ms

local function newSymbol(a1) -- Line: 1
    local v1 = newproxy(true)
    local u9 = ("Mocks.%s"):format(a1)
    local v2 = getmetatable(v1)

    function v2.__tostring() -- Line: 4; upvalues: u9 (ref)
        return u9
    end

    return v1
end

local v1 = {}
local v2 = newproxy(true)
local u12 = ("Mocks.%s"):format("Calls")
local v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u12 (ref)
    return u12
end

v1.Calls = v2
v2 = newproxy(true)
local u27 = ("Mocks.%s"):format("Children")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u27 (ref)
    return u27
end

v1.Children = v2
v2 = newproxy(true)
local u42 = ("Mocks.%s"):format("Lock")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u42 (ref)
    return u42
end

v1.Lock = v2
v2 = newproxy(true)
local u57 = ("Mocks.%s"):format("None")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u57 (ref)
    return u57
end

v1.None = v2
v2 = newproxy(true)
local u72 = ("Mocks.%s"):format("ReturnValue")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u72 (ref)
    return u72
end

v1.ReturnValue = v2

return v1