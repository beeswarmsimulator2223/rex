-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildStringProp
-- Decompile time: 2.44 ms

local buildStringProp
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(Parent.Signals)

local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory
local buildDefaultProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildDefaultProp)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)

local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local SduiClientBindingParsers = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiClientBindingParsers)

function buildStringProp(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 20
    -- upvalues: SduiClientBindingParsers (val), FFlagSduiErrorPaths (val), PropResultCategory (val)
    -- upvalues: SduiPropUtils (val), buildDefaultProp (val), buildStringProp (val)
    -- types: a1: string, a7: function?
    local v1, v2
    local parseToString = a7 or SduiClientBindingParsers.parseToString

    if a1 == "translation" then
        v1 = a5.resolveLocalizedLiteral(a2, if not FFlagSduiErrorPaths then nil else a5.errorContext)

        if v1 then
            return if not parseToString then v1 else parseToString(v1), PropResultCategory.Literal
        end

        return nil, PropResultCategory.Failed
    end

    if a1 == "format" then
        return SduiPropUtils.generateFormatStringPropValue(a2, a3, a5, a4, parseToString),
            PropResultCategory.PropSignal
    end

    v1, v2 = buildDefaultProp(a1, a2, a3, a4, a5, a6, parseToString, buildStringProp)

    return v1, v2
end

return buildStringProp