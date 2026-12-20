-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.ClientLog
-- Decompile time: 1.47 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local DataConsumer = require(script.Parent.Parent.DataConsumer)
local LogOutput = require(script.Parent.LogOutput)
local v1 = Roact.Component:extend("ClientLog")

function v1.init(a1) -- Line: 9
    function a1.initClientLogData() -- Line: 10; upvalues: a1 (val)
        return a1.props.ClientLogData:getLogData()
    end
end

function v1.render(a1) -- Line: 14; upvalues: Roact (val), LogOutput (val)
    return Roact.createElement(
        LogOutput,
        {
            layoutOrder = a1.props.layoutOrder,
            size = a1.props.size,
            initLogOutput = a1.initClientLogData,
            targetSignal = a1.props.ClientLogData:Signal(),
        }
    )
end

return DataConsumer(v1, "ClientLogData")