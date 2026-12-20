-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.ProtoVariableMapper
-- Decompile time: 15.26 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.ServiceContractsProto)

local SduiActionType = require(SduiCoreSystem.SduiActionType)
local SduiComponentType = require(SduiCoreSystem.SduiComponentType)
local SduiDataBindingContentType = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local snakeToCamel = require(SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils).snakeToCamel
local u24 = {
    AUTOMATIC_SIZE_XY = "XY",
    SIZE_CONSTRAINT_RELATIVE_XY = "RelativeXY",
    SIZE_CONSTRAINT_RELATIVE_XX = "RelativeXX",
    SIZE_CONSTRAINT_RELATIVE_YY = "RelativeYY",
}
local u25 = {}

local function convertToLuaEnum(a1, a2, a3) -- Line: 50; types: a2: string, a3: boolean?
    local v1 = string.match(a1, "^" .. a2 .. "(.*)")

    if not v1 then
        return a1
    end

    local v2 = v1:lower():gsub(
        "_(%l)",
        function(a1) -- Line: 64
            return a1:upper()
        end
    )

    if a3 then
        return v2:gsub("^%l", string.upper)
    end

    return v2
end

return {
    mapProtoEnumFormatToLua = function(a1, a2, a3) -- Line: 82; upvalues: u24 (val), convertToLuaEnum (val); types: a2: string, a3: boolean?
        local v1 = u24[a1]

        if not v1 then
            u24[a1] = (convertToLuaEnum(a1, a2, a3))
        end

        return v1
    end,
    mapLuaEnumFormatToProto = function(a1, a2, a3) -- Line: 95; upvalues: u25 (val); types: a1: string, a2: string
        local v1 = a2 .. a1
        local v2 = u25[v1]

        if v2 == false then
            return nil
        end

        if v2 ~= nil then
            return v2
        end

        local v3 = a3.fromName(a2 .. string.upper((a1:gsub("(%l)(%u)", "%1_%2"))))
        u25[v1] = v3 or false

        return v3
    end,
    mapUiComponentTypeToLua = function(a1) -- Line: 132; upvalues: u24 (val), convertToLuaEnum (val), SduiComponentType (val)
        if a1 == nil then
            return nil
        end

        local v1 = u24[a1]

        if not v1 then
            u24[a1] = (convertToLuaEnum(a1, "UI_COMPONENT_TYPE_", true))
        end

        if SduiComponentType[v1] then
            return SduiComponentType[v1]
        end

        return nil
    end,
    mapHydrationContentTypeToLua = function(a1) -- Line: 166; upvalues: u24 (val), SduiDataBindingContentType (val)
        if a1 == nil then
            return nil
        end

        local v1 = u24[a1]

        if not v1 then
            local v2 = string.match(a1, "^HYDRATION_CONTENT_TYPE_(.*)")
            u24[a1] = if v2 then
                v2:lower():gsub(
                    "_(%l)",
                    function(a1) -- Line: 64
                        return a1:upper()
                    end
                )
            else
                a1
        end

        if SduiDataBindingContentType[v1] then
            return SduiDataBindingContentType[v1]
        end

        return nil
    end,
    mapActionTypeToLua = function(a1) -- Line: 149; upvalues: u24 (val), convertToLuaEnum (val), SduiActionType (val)
        if a1 == nil then
            return nil
        end

        local v1 = u24[a1]

        if not v1 then
            u24[a1] = (convertToLuaEnum(a1, "ACTION_TYPE_", true))
        end

        if SduiActionType[v1] then
            return SduiActionType[v1]
        end

        return nil
    end,
    mapPropName = function(a1) -- Line: 186; upvalues: u24 (val), snakeToCamel (val)
        if a1 == nil then
            return nil
        end

        if typeof(a1) == "number" then
            return a1
        end

        local v1 = u24[a1]

        if not v1 then
            u24[a1] = (snakeToCamel(a1))
        end

        return v1
    end,
    camelCaseKeys = function(a1) -- Line: 207; upvalues: u24 (val), snakeToCamel (val)
        local v1, v2

        if type(a1) ~= "table" then
            return a1
        end

        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            if type(i) ~= "string" then
                v1 = i
            elseif i == nil then
                v1 = nil
            elseif typeof(i) ~= "number" then
                v2 = u24[i]

                if not v2 then
                    v2 = snakeToCamel(i)
                    u24[i] = v2
                end

                v1 = v2
            else
                v1 = i
            end

            v3[v1] = j
        end

        return v3
    end,
    mapProtoEngineEnumToLua = function(a1, a2, a3)
        -- Line: 111
        -- upvalues: u24 (val), convertToLuaEnum (val)
        -- types: a1: string, a2: string, a3: function
        if a1 == nil then
            return nil
        end

        local v1 = u24[a1]

        if not v1 then
            u24[a1] = (convertToLuaEnum(a1, a2, true))
        end

        if v1 then
            return a3(v1)
        end

        return nil
    end,
}