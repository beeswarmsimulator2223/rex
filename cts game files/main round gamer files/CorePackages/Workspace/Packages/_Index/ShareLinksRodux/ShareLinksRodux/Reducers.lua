-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksRodux.ShareLinksRodux.Reducers
-- Decompile time: 0.69 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Invites = require(Parent_2.Reducers.Invites)

return function(a1) -- Line: 8; upvalues: Rodux (val), Invites (val)
    return Rodux.combineReducers({Invites = Invites(a1)})
end