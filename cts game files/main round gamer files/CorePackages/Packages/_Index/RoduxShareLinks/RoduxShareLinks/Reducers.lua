-- Script path: game:GetService("CorePackages").Packages._Index.RoduxShareLinks.RoduxShareLinks.Reducers
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("RoduxShareLinks")).Parent
local Rodux = require(Parent.Rodux)
local Invites = require(script.Invites)

return function(a1) -- Line: 7; upvalues: Rodux (val), Invites (val)
    return Rodux.combineReducers({Invites = Invites(a1)})
end