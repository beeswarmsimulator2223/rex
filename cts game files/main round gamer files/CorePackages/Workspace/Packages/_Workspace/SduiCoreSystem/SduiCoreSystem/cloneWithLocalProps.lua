-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.cloneWithLocalProps
-- Decompile time: 1.38 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local React = require(SduiCoreSystem.Parent.React)

return function(a1, a2) -- Line: 4; upvalues: React (val); types: a2: table
    local props = a1.props
    local componentConfig = props.componentConfig

    if componentConfig and componentConfig.__isClientBinding then
        local v1 = table.clone(
            props.extraLocalProps or {}
        )

        for i, j in a2 do
            v1[i] = j
        end

        return React.cloneElement(
            a1,
            {extraLocalProps = v1}
        )
    end

    return React.cloneElement(a1, a2)
end