-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.resolveRuntimeFlagValues
-- Decompile time: 2.65 ms

local u5 = game:DefineFastString("SduiRuntimeFlagNames", "")
local u6 = nil
local u7 = 0

local function getNames() -- Line: 9; upvalues: u6 (ref), u7 (ref), u5 (val)
    local v1

    if u6 ~= nil then
        return u6, u7
    end

    local v2 = {}
    local v3 = {}

    for i, j in string.split(u5, ",") do
        v1 = string.match(j, "^%s*(.-)%s*$") or ""

        if v1 ~= "" and not v3[v1] then
            if #v2 >= 16 or #v1 > 128 then
                u7 = u7 + 1
            elseif string.match(v1, "^[A-Za-z0-9_]+$") ~= nil then
                v3[v1] = true
                table.insert(v2, v1)
            else
                u7 = u7 + 1
            end
        end
    end

    table.sort(v2)

    u6 = v2

    return v2, u7
end

return function(a1) -- Line: 36; upvalues: getNames (val); types: a1: function
    local v1, v2
    local v3, v4 = getNames()
    local v5 = {}
    local v6 = 0
    local v7 = nil
    local v8 = nil

    for i, j in v3, v7, v8 do
        v1, v2 = a1(j)

        if not v1 or type(v2) ~= "boolean" then
            v6 = v6 + 1
        else
            v5[j] = v2
        end
    end

    return v5, v4, v6
end