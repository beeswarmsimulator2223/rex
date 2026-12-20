-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Components.ProviderContainer
-- Decompile time: 7.73 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 17; upvalues: React (val); types: a1: table
    local v1
    local providers = a1.providers or {}
    local v2 = {
        PageWrapper = React.createElement(
            "Folder",
            {},
            a1.children
        ),
    }

    for i = #providers, 1, -1 do
        v1 = providers[i]
        v2 = {ProviderChildren = React.createElement(v1.class, v1.props, v2)}
    end

    return React.createElement("Folder", nil, v2)
end