-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Enums.RequiredAction
-- Decompile time: 1.25 ms

local u0 = {Unknown = "Unknown", PlusMembershipRequired = "PlusMembershipRequired"}
local u1 = {}

for k, v in pairs(u0) do
    u1[v] = true
end

function u0.fromValue(a1) -- Line: 13; upvalues: u1 (val); types: a1: string?
    if a1 ~= nil and u1[a1] then
        return a1
    end

    return nil
end

function u0.fromValues(a1) -- Line: 22; upvalues: u0 (val); types: a1: table?
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {}

    for i, j in a1 do
        v1 = u0.fromValue(j)

        if v1 == nil then
            return nil
        end

        table.insert(v2, v1)
    end

    return v2
end

return u0