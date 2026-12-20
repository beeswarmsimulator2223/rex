-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.selectFriendshipStatusesByUserIds
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
local getDeepValue = require(Parent.getDeepValue)

require(Parent.roduxFriendsTypes)

local filterByKeys = require(script.Parent.filterByKeys)

return function(a1) -- Line: 9; upvalues: getDeepValue (val), filterByKeys (val)
    local keyPath = a1.keyPath
    return function(a1) -- Line: 11; upvalues: getDeepValue (upval), keyPath (val), filterByKeys (upval)
        return function(a1_2)
            -- Line: 12
            -- upvalues: getDeepValue (upval), a1 (val), keyPath (upval), filterByKeys (upval)
            -- types: a1_2: table?
            local v1 = getDeepValue(a1, string.format("%s.friendshipStatus", keyPath)) or {}

            if not a1_2 then
                return v1
            end

            return filterByKeys(a1_2, v1)
        end
    end
end