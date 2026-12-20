-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createManageGamePassStore
-- Decompile time: 0.75 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local GamePassConfig = require(Parent.DataHydration.GamePassConfig)
local HttpClient = require(Parent.HttpClient)
local createManageDevProductNetwork = require(script.Parent.createManageDevProductNetwork)

return function() -- Line: 8; upvalues: GamePassConfig (val), createManageDevProductNetwork (val), HttpClient (val)
    return GamePassConfig.createGamePassConfigStore({
        network = createManageDevProductNetwork(
            HttpClient.createRequestInternalNetwork(),
            {label = "GamePassConfig"}
        ),
    })
end