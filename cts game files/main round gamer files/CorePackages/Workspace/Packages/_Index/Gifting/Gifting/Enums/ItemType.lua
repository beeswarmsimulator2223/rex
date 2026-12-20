-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Enums.ItemType
-- Decompile time: 0.97 ms

local v1 = {Invalid = "Invalid", CollectibleItem = "CollectibleItem"}
local u1 = {}

for k, v in pairs(v1) do
    u1[v] = true
end

function v1.fromValue(a1) -- Line: 13; upvalues: u1 (val); types: a1: string?
    if a1 ~= nil and u1[a1] then
        return a1
    end

    return nil
end

return v1