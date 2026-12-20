-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Selectors
-- Decompile time: 0.40 ms

local getUserPresenceByUserId = require(script.getUserPresenceByUserId)
return function(a1) -- Line: 3; upvalues: getUserPresenceByUserId (val)
    return {getUserPresenceByUserId = getUserPresenceByUserId(a1)}
end