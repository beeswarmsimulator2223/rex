-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildContainerProp
-- Decompile time: 4.03 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)

local buildRepeatedProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildRepeatedProp)
local buildTableProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildTableProp)

require(SduiCoreSystem.SduiBuilderTypes)

local PropResultCategory = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes).PropResultCategory

local function isArrayLike(a1) -- Line: 21; types: a1: table
    local v1 = #a1
    local v2 = false

    if v1 > 0 then
        v2 = next(a1, v1) == nil
    end

    return v2
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 26
    -- upvalues: PropResultCategory (val), buildRepeatedProp (val), buildTableProp (val)
    if next(a2) == nil then
        return a2, PropResultCategory.Literal
    end

    local v1 = #a2
    local v2 = false

    if v1 > 0 then
        v2 = next(a2, v1) == nil
    end

    if v2 then
        return buildRepeatedProp(
            "literal",
            {array = a2},
            a3,
            a4,
            a5,
            a6
        )
    end

    return buildTableProp("literal", a2, a3, a4, a5, a6)
end