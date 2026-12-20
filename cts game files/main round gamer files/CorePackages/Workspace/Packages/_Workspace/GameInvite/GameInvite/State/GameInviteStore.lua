-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.State.GameInviteStore
-- Decompile time: 0.99 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local Rodux = require(Parent_2.Rodux)

return Rodux.Store.new(
    require(Parent_3.Reducers.GameInviteReducer),
    nil,
    {Rodux.thunkMiddleware}
)