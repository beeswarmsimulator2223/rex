-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.installReducer.convertActions
-- Decompile time: 0.69 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local llama = require(FriendsLanding.dependencies).llama

return function(a1, a2, a3) -- Line: 15; upvalues: llama (val); types: a2: table
    return function(a1_2, a2_2)
        -- Line: 16
        -- upvalues: a3 (val), a2 (val), llama (upval), a1 (val)
        -- types: a2_2: table
        local v1 = a1_2 or a3
        local v2 = {a2_2}
        local v3 = a2[a2_2.type]

        if v3 then
            v2 = v3(a2_2)
        end

        return llama.List.reduce(v2, a1, v1)
    end
end