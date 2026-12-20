-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.createStore
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("ExpChatShared")).Parent
local Rodux = require(Parent.Rodux)
local RaiseActionAsEventMiddleware = require(script.Parent.RaiseActionAsEventMiddleware)
local Reducers = require(script.Parent.Reducers)

return function(a1) -- Line: 7; upvalues: Rodux (val), Reducers (val), RaiseActionAsEventMiddleware (val)
    return Rodux.Store.new(
        Rodux.combineReducers(Reducers),
        a1,
        {Rodux.thunkMiddleware, RaiseActionAsEventMiddleware}
    )
end