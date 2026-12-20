-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialReducerAdaptors.SocialReducerAdaptors.convertActions
-- Decompile time: 0.78 ms

local SocialReducerAdaptors = script:FindFirstAncestor("SocialReducerAdaptors")
local llama = require(SocialReducerAdaptors.dependencies).llama

return function(a1, a2, a3) -- Line: 14; upvalues: llama (val); types: a2: table
    return function(a1_2, a2_2)
        -- Line: 15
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