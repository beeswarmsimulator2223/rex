-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Log.ServerLog
-- Decompile time: 1.63 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local DataConsumer = require(script.Parent.Parent.DataConsumer)
local CommandLineHeight = require(script.Parent.Parent.Parent.Constants).LogFormatting.CommandLineHeight
local DevConsoleCommandLine = require(script.Parent.DevConsoleCommandLine)
local LogOutput = require(script.Parent.LogOutput)
local v1 = Roact.Component:extend("ServerLog")

function v1.init(a1) -- Line: 15
    function a1.initServerLogData() -- Line: 16; upvalues: a1 (val)
        return a1.props.ServerLogData:getLogData()
    end
end

function v1.render(a1)
    -- Line: 21
    -- upvalues: Roact (val), LogOutput (val), CommandLineHeight (val), DevConsoleCommandLine (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = a1.props.size,
            LayoutOrder = a1.props.layoutOrder,
        },
        {
            Scroll = Roact.createElement(
                LogOutput,
                {
                    size = UDim2.new(1, 0, 1, -(CommandLineHeight + 4)),
                    targetSignal = a1.props.ServerLogData:Signal(),
                    initLogOutput = a1.initServerLogData,
                }
            ),
            CommandLine = Roact.createElement(
                DevConsoleCommandLine,
                {
                    pos = UDim2.new(0, 0, 1, -CommandLineHeight),
                    height = CommandLineHeight,
                }
            ),
        }
    )
end

return DataConsumer(v1, "ServerLogData")