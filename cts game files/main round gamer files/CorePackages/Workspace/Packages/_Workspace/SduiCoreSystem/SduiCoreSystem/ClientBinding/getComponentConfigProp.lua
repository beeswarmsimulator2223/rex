-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.getComponentConfigProp
-- Decompile time: 4.62 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)
require(SduiCoreSystem.SduiBuilderTypes)

local PropResultCategory = require(SduiCoreSystem.ClientBinding.PropResultCategory)

return function(a1, a2, a3) -- Line: 26; upvalues: PropResultCategory (val); types: a2: string
    local v1
    local v2 = if not a1.propSignals then nil else a1.propSignals[a2]

    if v2 ~= nil then
        v1 = v2(a3)
        local data = if v1 == nil then nil else v1.data
        local nestedComponentConfigListPropSignalNames = a1.nestedComponentConfigListPropSignalNames

        if nestedComponentConfigListPropSignalNames ~= nil and nestedComponentConfigListPropSignalNames[a2] then
            return data, PropResultCategory.NestedComponentConfigListPropSignal
        end

        return data, PropResultCategory.PropSignal
    end

    v1 = if not a1.nestedComponentConfigs then nil else a1.nestedComponentConfigs[a2]

    if v1 ~= nil then
        return v1, PropResultCategory.NestedComponentConfig
    end

    local props = a1.props

    if props ~= nil and props[a2] ~= nil then
        return props[a2], PropResultCategory.Literal
    end

    return nil, nil
end