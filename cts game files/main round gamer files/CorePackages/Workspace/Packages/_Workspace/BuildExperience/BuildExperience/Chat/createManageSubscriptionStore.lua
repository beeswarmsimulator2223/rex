-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createManageSubscriptionStore
-- Decompile time: 1.01 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DeveloperSubscription = require(Parent.DataHydration.DeveloperSubscription)
local HttpClient = require(Parent.HttpClient)
local createManageDevProductNetwork = require(script.Parent.createManageDevProductNetwork)

return function()
    -- Line: 8
    -- upvalues: DeveloperSubscription (val), createManageDevProductNetwork (val), HttpClient (val)
    return DeveloperSubscription.createDeveloperSubscriptionStore({
        network = createManageDevProductNetwork(
            HttpClient.createRequestInternalNetwork(),
            {label = "DeveloperSubscription"}
        ),
    })
end