-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createManageMonetizationOptionsStore
-- Decompile time: 1.07 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local HttpClient = require(Parent.HttpClient)
local MonetizationOptions = require(Parent.DataHydration.MonetizationOptions)
local createManageDevProductNetwork = require(script.Parent.createManageDevProductNetwork)

return function()
    -- Line: 10
    -- upvalues: MonetizationOptions (val), createManageDevProductNetwork (val), HttpClient (val)
    return MonetizationOptions.createMonetizationOptionsStore({
        network = createManageDevProductNetwork(
            HttpClient.createRequestInternalNetwork(),
            {label = "MonetizationOptions"}
        ),
    })
end