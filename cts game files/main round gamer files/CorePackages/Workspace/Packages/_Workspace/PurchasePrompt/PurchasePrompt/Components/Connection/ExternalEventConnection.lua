-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.ExternalEventConnection
-- Decompile time: 2.93 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Roact = require(Parent.PurchasePromptDeps).Roact
local v1 = Roact.Component:extend("ExternalEventConnection")

function v1.init(a1) -- Line: 12
    a1.connection = nil
end

function v1.render(a1) -- Line: 29; upvalues: Roact (val)
    return Roact.oneChild(a1.props[Roact.Children])
end

function v1.didMount(a1) -- Line: 33
    a1.connection = a1.props.event:Connect(a1.props.callback)
end

function v1.didUpdate(a1, a2) -- Line: 40
    if a1.props.event ~= a2.event or a1.props.callback ~= a2.callback then
        a1.connection:Disconnect()

        a1.connection = a1.props.event:Connect(a1.props.callback)
    end
end

function v1.willUnmount(a1) -- Line: 48
    if a1.connection then
        a1.connection:Disconnect()

        a1.connection = nil
    end
end

return v1