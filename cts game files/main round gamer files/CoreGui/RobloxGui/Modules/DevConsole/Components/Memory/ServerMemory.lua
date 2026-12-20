-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.ServerMemory
-- Decompile time: 0.85 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local MemoryView = require(Components.Memory.MemoryView)
local v1 = Roact.Component:extend("ServerMemory")

function v1.render(a1) -- Line: 10; upvalues: Roact (val), MemoryView (val)
    return Roact.createElement(
        MemoryView,
        {
            layoutOrder = a1.props.layoutOrder,
            size = a1.props.size,
            searchTerm = a1.props.searchTerm,
            targetMemoryData = a1.props.ServerMemoryData,
        }
    )
end

return DataConsumer(v1, "ServerMemoryData")