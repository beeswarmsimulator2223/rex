-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.ClientNetwork
-- Decompile time: 1.12 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local NetworkView = require(script.Parent.NetworkView)
local v1 = Roact.Component:extend("ClientNetwork")

function v1.init(a1, a2) -- Line: 10
    a1.state = {targetNetworkData = a1.props.ClientNetworkData}
end

function v1.render(a1) -- Line: 16; upvalues: Roact (val), NetworkView (val)
    return Roact.createElement(
        NetworkView,
        {
            size = a1.props.size,
            searchTerm = a1.props.searchTerm,
            layoutOrder = a1.props.layoutOrder,
            targetNetworkData = a1.state.targetNetworkData,
        }
    )
end

return DataConsumer(v1, "ClientNetworkData")