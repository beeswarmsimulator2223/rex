-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.buildDataBindingSourcesForTemplate
-- Decompile time: 18.94 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.ServiceContractsProto)

local tryGetPathFromData = require(SduiCoreSystem.ClientBinding.tryGetPathFromData)
local splitDottedPath = require(SduiCoreSystem.ClientBinding.splitDottedPath)

require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local ProtoVariableMapper = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
local defaultHydrationIdPaths = require(SduiCoreSystem.ClientBinding.defaultHydrationIdPaths)

return function(a1, a2)
    -- Line: 54
    -- upvalues: ProtoVariableMapper (val), splitDottedPath (val), tryGetPathFromData (val)
    -- upvalues: defaultHydrationIdPaths (val)
    -- types: a1: table, a2: table
    local alias, id_binding, id_binding_2, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a2, v8, v9 do
        v6 = ProtoVariableMapper.mapHydrationContentTypeToLua(j.content_type)

        if not v6 then
            error((("Unsupported contentType %*"):format(j.content_type)))
        end

        id_binding = j.id_binding
            and j.id_binding.kind and j.id_binding.kind.type
        id_binding_2 = j.id_binding
            and j.id_binding.kind and j.id_binding.kind.value
        v2 = nil

        if id_binding ~= "literal" then
            if id_binding ~= "input_path" or not id_binding_2 then
                v3 = defaultHydrationIdPaths[v6]

                if not v3 then
                    error((("Unable to find default for unknown contentType: %*"):format(v6)))
                else
                    v4, v5 = tryGetPathFromData(v1, v3)

                    if not v4 or v5 == nil then
                        error((("Unable to resolve default path: %* in data for contentType %*"):format(table.concat(v3, ","), v6)))
                    else
                        v2 = v5
                    end
                end
            else
                v4, v5 = tryGetPathFromData(v1, (splitDottedPath(id_binding_2)))

                if not v4 or v5 == nil then
                    error((("Unable to resolve path from inputPath: %* in data"):format(id_binding_2)))
                else
                    v2 = v5
                end
            end
        elseif id_binding_2 then
            v2 = id_binding_2
        elseif id_binding ~= "input_path" or not id_binding_2 then
            v3 = defaultHydrationIdPaths[v6]

            if not v3 then
                error((("Unable to find default for unknown contentType: %*"):format(v6)))
            else
                v4, v5 = tryGetPathFromData(v1, v3)

                if not v4 or v5 == nil then
                    error((("Unable to resolve default path: %* in data for contentType %*"):format(table.concat(v3, ","), v6)))
                else
                    v2 = v5
                end
            end
        else
            v4, v5 = tryGetPathFromData(v1, (splitDottedPath(id_binding_2)))

            if not v4 or v5 == nil then
                error((("Unable to resolve path from inputPath: %* in data"):format(id_binding_2)))
            else
                v2 = v5
            end
        end

        alias = if not j.alias then v6 else if j.alias == "" then v6 else j.alias
        v7[alias] = {contentType = v6, id = v2, fetchIfMissing = j.client_fetch}
    end

    return v7
end