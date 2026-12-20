-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatServer.ExpChatServer.mountServerApp.installReducer
-- Decompile time: 0.52 ms

local Parent = script:FindFirstAncestor("ExpChatServer").Parent
return (require(Parent.Rodux)).combineReducers({Players = (require(Parent.ExpChatShared)).Reducers.Players})