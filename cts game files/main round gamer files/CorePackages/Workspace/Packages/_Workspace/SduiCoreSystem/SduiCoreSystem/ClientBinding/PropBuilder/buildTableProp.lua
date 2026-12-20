-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildTableProp
-- Decompile time: 10.33 ms

local buildTableProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)

local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)

local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)

function buildTableProp(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 18
    -- upvalues: SduiPropUtils (val), SduiClientBindingBuilder (val), PropResultCategory (val), buildTableProp (val)
    -- types: a1: string, a7: function?
    if a1 == "literal" then
        return SduiPropUtils.generateTablePropSignalValue(a2, a3, a5, a6, a4, SduiClientBindingBuilder.buildPropTable, a7),
            PropResultCategory.PropSignal
    end

    if a1 == "binding_path" then
        return SduiPropUtils.generateDynamicBindingPropValue(
            a2,
            a3,
            a5,
            a4,
            function(a1, a2)
                -- Line: 40
                -- upvalues: SduiClientBindingBuilder (upval), a3 (val), a4 (val), a5 (val), a6 (val)
                -- upvalues: SduiPropUtils (upval)
                -- types: a1: table
                local v1, v2, v3 = SduiClientBindingBuilder.buildPropTable(a1, a3, a4, a5, a6)
                return SduiPropUtils.resolveTablePropValue(a2, v1, v2, v3, a3, a5, a6, a4, SduiClientBindingBuilder.buildPropTable)
            end
        ), PropResultCategory.PropSignal
    end

    if a1 == "conditional" then
        return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, buildTableProp, a7),
            PropResultCategory.PropSignal
    end

    return nil, PropResultCategory.Failed
end

return buildTableProp