-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Selectors.getUserPresenceByUserId
-- Decompile time: 0.64 ms

local RoduxPresence = script:FindFirstAncestor("RoduxPresence")
local getDeepValue = require(RoduxPresence.getDeepValue)

return function(a1) -- Line: 4; upvalues: getDeepValue (val)
    local keyPath = a1.keyPath
    return function(a1, a2) -- Line: 6; upvalues: getDeepValue (upval), keyPath (val)
        return getDeepValue(a1, keyPath .. ".byUserId")[a2]
    end
end