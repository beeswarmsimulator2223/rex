-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUsers.RoduxUsers.Reducers
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("RoduxUsers")).Parent
local Rodux = require(Parent.Rodux)
local byUserId = require(script.Users.byUserId)
local byUsername = require(script.Users.byUsername)

return function(a1) -- Line: 8; upvalues: Rodux (val), byUserId (val), byUsername (val)
    return Rodux.combineReducers({byUserId = byUserId(a1), byUsername = byUsername(a1)})
end