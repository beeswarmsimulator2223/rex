-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildInputsForNestedComponent
-- Decompile time: 13.42 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiPropUtils = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiPropUtils)
local splitDottedPath = require(SduiCoreSystem.ClientBinding.splitDottedPath)

require(Parent.Signals)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 26
    -- upvalues: splitDottedPath (val), SduiPropUtils (val), FFlagSduiErrorPaths (val)
    -- types: a2: table?, a5: table
    if a2 then
        local errorContext, resolveLocalizedLiteral, type, v1, value, value_2
        local v2 = nil
        local v3 = nil
        local v4, v5, v6, v7, v8 = a4, a3, a1, a6, a5

        for i, j in a2, v2, v3 do
            if j.kind then
                type = j.kind.type

                if type == "binding_path" then
                    v1 = SduiPropUtils.resolveBindingPathValue(v4 or false, splitDottedPath(j.kind.value), v5, v6, nil, false, v7)
                    v8[i] = v1
                elseif type == "literal" then
                    value = j.kind.value
                        and j.kind.value.kind and j.kind.value.kind.value

                    if value == nil then
                        error((("Failed to determine value for nested input arg %*"):format(i)))
                    end

                    v8[i] = value
                elseif type ~= "translation" then
                    if type ~= "format" then
                        error((("Unrecognized inputDataType for key %*"):format(i)))
                    else
                        v8[i] = SduiPropUtils.generateFormatStringPropValue(j.kind.value, v5, v7, v6)(v4 or false).data
                    end
                elseif v7 and v7.resolveLocalizedLiteral then
                    resolveLocalizedLiteral = v7.resolveLocalizedLiteral
                    value_2 = j.kind.value
                    errorContext = if not FFlagSduiErrorPaths then nil else v7.errorContext
                    v8[i] = (resolveLocalizedLiteral(value_2, errorContext))
                end
            end
        end
    end
end