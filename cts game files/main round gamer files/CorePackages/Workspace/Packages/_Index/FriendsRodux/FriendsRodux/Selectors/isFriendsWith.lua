-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.isFriendsWith
-- Decompile time: 0.71 ms

local Parent_2 = script.Parent.Parent
local Parent_3 = (script:FindFirstAncestor("FriendsRodux")).Parent
local llama = require(Parent_3.llama)
local getDeepValue = require(Parent_2.getDeepValue)

return function(a1) -- Line: 8; upvalues: getDeepValue (val), llama (val)
    local keyPath = a1.keyPath
    return function(a1, a2, a3) -- Line: 10; upvalues: getDeepValue (upval), keyPath (val), llama (upval)
        local v1 = getDeepValue(a1, keyPath .. ".byUserId")

        if v1[a2] ~= nil and llama.List.find(v1[a2], a3) then
            return true
        end

        return false
    end
end