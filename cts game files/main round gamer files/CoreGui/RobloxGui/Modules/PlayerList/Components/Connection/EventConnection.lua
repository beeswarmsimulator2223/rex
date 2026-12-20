-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.EventConnection
-- Decompile time: 1.49 ms

local CorePackages = game:GetService("CorePackages")
local v1 = require(CorePackages.Packages.Roact).Component:extend("EventConnection")

function v1.init(a1) -- Line: 7
    a1.connection = nil
end

function v1.didMount(a1) -- Line: 11
    a1.connection = a1.props.event:Connect(a1.props.callback)
end

function v1.render(a1) -- Line: 15
    return nil
end

function v1.didUpdate(a1, a2) -- Line: 19
    if a1.props.event ~= a2.event or a1.props.callback ~= a2.callback then
        a1.connection:Disconnect()

        a1.connection = a1.props.event:Connect(a1.props.callback)
    end
end

function v1.willUnmount(a1) -- Line: 27
    if a1.connection then
        a1.connection:Disconnect()

        a1.connection = nil
    end
end

return v1