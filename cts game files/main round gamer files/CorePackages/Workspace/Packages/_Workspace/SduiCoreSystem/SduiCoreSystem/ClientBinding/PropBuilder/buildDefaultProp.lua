-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildDefaultProp
-- Decompile time: 3.07 ms

local buildDefaultProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)
require(SduiCoreSystem.SduiBuilderTypes)

local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory
local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)

function buildDefaultProp(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 37
    -- upvalues: SduiPropUtils (val), PropResultCategory (val), buildDefaultProp (val)
    -- types: a1: string, a7: function?
    if a1 == "literal" then
        return SduiPropUtils.generateStaticPropValue(a2, a7), PropResultCategory.Literal
    end

    if a1 == "token" then
        return SduiPropUtils.generateTokenBindingPropValue(a2, a5, a7), PropResultCategory.PropSignal
    end

    if a1 == "binding_path" then
        return SduiPropUtils.generateDynamicBindingPropValue(a2, a3, a5, a4, a7), PropResultCategory.PropSignal
    end

    if a1 == "conditional" then
        return SduiPropUtils.generateConditionalPropValue(a2, a3, a5, a6, a4, a8 or buildDefaultProp, a7),
            PropResultCategory.PropSignal
    end

    return nil, PropResultCategory.Failed
end

return buildDefaultProp