-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Enums.UserRelationship
-- Decompile time: 0.43 ms

local v1 = {Unknown = "Unknown", Friend = "Friend", NonFriend = "NonFriend"}
local u1 = {}

for k, v in pairs(v1) do
    u1[v] = true
end

function v1.fromValue(a1) -- Line: 15; upvalues: u1 (val); types: a1: string?
    if a1 ~= nil and u1[a1] then
        return a1
    end

    return nil
end

return v1