-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-1.1.0"].mock.symbols
-- Decompile time: 2.35 ms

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
local u42 = ("Mocks.%s"):format("None")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u42 (ref)
    return u42
end

v1.None = v2
v2 = newproxy(true)
local u57 = ("Mocks.%s"):format("ReturnValue")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u57 (ref)
    return u57
end

v1.ReturnValue = v2
v2 = newproxy(true)
local u72 = ("Mocks.%s"):format("Name")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u72 (ref)
    return u72
end

v1.Name = v2
v2 = newproxy(true)
local u87 = ("Mocks.%s"):format("Address")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u87 (ref)
    return u87
end

v1.Address = v2
v2 = newproxy(true)
local u102 = ("Mocks.%s"):format("Operations")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u102 (ref)
    return u102
end

v1.Operations = v2
v2 = newproxy(true)
local u117 = ("Mocks.%s"):format("Spec")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u117 (ref)
    return u117
end

v1.Spec = v2
v2 = newproxy(true)
local u132 = ("Mocks.%s"):format("SideEffect")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u132 (ref)
    return u132
end

v1.SideEffect = v2
v2 = newproxy(true)
local u147 = ("Mocks.%s"):format("isSpy")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u147 (ref)
    return u147
end

v1.isSpy = v2
v2 = newproxy(true)
local u162 = ("Mocks.%s"):format("isTuple")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u162 (ref)
    return u162
end

v1.isTuple = v2
v2 = newproxy(true)
local u177 = ("Mocks.%s"):format("isMagicMock")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u177 (ref)
    return u177
end

v1.isMagicMock = v2
v2 = newproxy(true)
local u192 = ("Mocks.%s"):format("isPredicate")
v3 = getmetatable(v2)

function v3.__tostring() -- Line: 4; upvalues: u192 (ref)
    return u192
end

v1.isPredicate = v2

return v1