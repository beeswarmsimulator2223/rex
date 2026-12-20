-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.ExternalEventConnection
-- Decompile time: 1.74 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local Roact = require(Parent.Roact)
local v1 = Roact.Component:extend("ExternalEventConnection")

function v1.init(a1) -- Line: 11
    a1.connection = nil
end

function v1.render(a1) -- Line: 28; upvalues: Roact (val)
    return Roact.oneChild(a1.props[Roact.Children])
end

function v1.didMount(a1) -- Line: 32
    a1.connection = a1.props.event:Connect(a1.props.callback)
end

function v1.didUpdate(a1, a2) -- Line: 39
    if a1.props.event ~= a2.event or a1.props.callback ~= a2.callback then
        a1.connection:Disconnect()

        a1.connection = a1.props.event:Connect(a1.props.callback)
    end
end

function v1.willUnmount(a1) -- Line: 47
    if a1.connection then
        a1.connection:Disconnect()

        a1.connection = nil
    end
end

return v1