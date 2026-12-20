-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatServer.ExpChatServer.mountServerApp.createStore
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("ExpChatServer")).Parent
local Rodux = require(Parent.Rodux)
local installReducer = require(script.Parent.installReducer)

return function() -- Line: 6; upvalues: Rodux (val), installReducer (val)
    return Rodux.Store.new(
        installReducer,
        nil,
        {Rodux.thunkMiddleware}
    )
end