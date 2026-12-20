-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DataConsumer
-- Decompile time: 2.76 ms

local CorePackages = game:GetService("CorePackages")
local Components = script.Parent.Parent.Components
local Roact = require(CorePackages.Packages.Roact)
local Immutable = require(script.Parent.Parent.Immutable)
local DataContext = require(Components.DataContext)

return function(a1, ...) -- Line: 8; upvalues: Roact (val), Immutable (val), DataContext (val)
    if not a1 then
        error("Expected component to be passed to connection, got nil.")
    end

    local u4 = {}

    for i = 1, (select("#", ...)) do
        u4[i] = (select(i, ...))
    end

    local v1 = string.format("Consumer(%s)_DependsOn_%s", tostring(a1), u4[1])
    local u40 = Roact.Component:extend(v1)

    function u40.init(a1) -- Line: 21; upvalues: u4 (val)
        local v1
        local v2 = {}

        for k, v in pairs(u4) do
            v1 = a1.props.DevConsoleData[v]

            if not v1 then
                error((string.format("%s %s", tostring(v), "could not be found. Make sure DataProvider is above this consumer")))
                return
            end

            v2[v] = v1
        end

        a1:setState(v2)
    end

    function u40.render(a1_2) -- Line: 40; upvalues: Immutable (upval), Roact (upval), a1 (val)
        return Roact.createElement(a1, (Immutable.JoinDictionaries(a1_2.props.componentProps, a1_2.state)))
    end

    return function(a1) -- Line: 45; upvalues: Roact (upval), DataContext (upval), u40 (val)
        return Roact.createElement(
            DataContext.Consumer,
            {
                render = function(a1_2) -- Line: 47; upvalues: Roact (upval), u40 (upval), a1 (val)
                    return Roact.createElement(
                        u40,
                        {componentProps = a1, DevConsoleData = a1_2}
                    )
                end,
            }
        )
    end
end