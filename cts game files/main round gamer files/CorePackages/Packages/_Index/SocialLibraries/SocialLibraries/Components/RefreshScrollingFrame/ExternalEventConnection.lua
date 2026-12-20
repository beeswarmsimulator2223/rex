-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.RefreshScrollingFrame.ExternalEventConnection
-- Decompile time: 1.48 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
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