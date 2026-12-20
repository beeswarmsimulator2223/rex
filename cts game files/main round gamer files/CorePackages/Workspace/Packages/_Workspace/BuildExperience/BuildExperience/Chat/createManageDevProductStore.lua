-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createManageDevProductStore
-- Decompile time: 0.71 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DeveloperProduct = require(Parent.DataHydration.DeveloperProduct)
local HttpClient = require(Parent.HttpClient)
local createManageDevProductNetwork = require(script.Parent.createManageDevProductNetwork)

return function() -- Line: 10; upvalues: DeveloperProduct (val), createManageDevProductNetwork (val), HttpClient (val)
    return DeveloperProduct.createDeveloperProductStore({network = createManageDevProductNetwork(HttpClient.createRequestInternalNetwork())})
end