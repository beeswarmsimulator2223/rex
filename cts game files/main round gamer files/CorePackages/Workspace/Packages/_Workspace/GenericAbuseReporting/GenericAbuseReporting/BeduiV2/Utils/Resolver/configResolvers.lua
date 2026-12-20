-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Resolver.configResolvers
-- Decompile time: 7.69 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(script.Parent.ResolverTypes)

local transformJsonLeafFirst = require(script.Parent.transformJsonLeafFirst)
require(GenericAbuseReporting.BeduiV2.Types)

local function getByPath(a1, a2) -- Line: 18; types: a2: string
    local v1 = a1

    for i, v in ipairs((string.split(a2, "."))) do
        if type(v1) == "table" and v1 ~= nil then
            v1 = v1[v]

            if v1 ~= nil then
                continue
            end

            return nil
        end

        return nil
    end

    return v1
end

local function isTruthy(a1) -- Line: 47
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= false then
            v1 = a1 ~= ""
        end
    end

    return v1
end

local u27 = {}
u27["$attribute"] = {
    is = function(a1) -- Line: 57
        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1["$attribute"] ~= nil then
                v1 = type(a1["$attribute"]) == "string"
            end
        end

        return v1
    end,
    resolve = function(a1, a2) -- Line: 60; upvalues: getByPath (val); types: a2: table
        return (getByPath(a2.attribute, a1["$attribute"]))
    end,
}
u27["$resource"] = {
    is = function(a1) -- Line: 66
        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1["$resource"] ~= nil then
                v1 = type(a1["$resource"]) == "string"
            end
        end

        return v1
    end,
    resolve = function(a1, a2) -- Line: 69; types: a2: table
        local v1 = a2.resources[a1["$resource"]]

        if v1 then
            return v1.value
        end

        return nil
    end,
}
u27["$switch"] = {
    is = function(a1) -- Line: 75
        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1["$switch"] ~= nil then
                v1 = type(a1["$switch"]) == "table"
            end
        end

        return v1
    end,
    resolve = function(a1, a2) -- Line: 78; types: a2: table
        local condition, v1

        for i, v in ipairs(a1["$switch"]) do
            if type(v) == "string" then
                return v
            end

            if type(v) == "table" and v.condition then
                condition = v.condition
                v1 = false

                if condition ~= nil then
                    v1 = false

                    if condition ~= false then
                        v1 = condition ~= ""
                    end
                end

                if v1 then
                    return v.value
                end
            end
        end

        return nil
    end,
}
u27["$store"] = {
    is = function(a1) -- Line: 93
        local v1 = false

        if type(a1) == "table" then
            v1 = false

            if a1["$store"] ~= nil then
                v1 = type(a1["$store"]) == "string"
            end
        end

        return v1
    end,
    resolve = function(a1, a2) -- Line: 96; upvalues: getByPath (val); types: a2: table
        return (getByPath(a2.store, a1["$store"]))
    end,
}

return {
    resolveArConfig = function(a1, a2) -- Line: 139; upvalues: u27 (val), transformJsonLeafFirst (val); types: a2: table
        local resources = a1.resources
        local u3 = {attribute = a1.attributes}
        u3.resources = {}
        u3.store = a2.store
        local u13 = {
            attribute = a1.attributes,
            resources = transformJsonLeafFirst(
                resources,
                function(a1) -- Line: 113; upvalues: u27 (upval), u3 (val)
                    if type(a1) == "table" then
                        if u27["$attribute"].is(a1) then
                            return u27["$attribute"].resolve(a1, u3)
                        end

                        if u27["$resource"].is(a1) then
                            return u27["$resource"].resolve(a1, u3)
                        end

                        if u27["$switch"].is(a1) then
                            return u27["$switch"].resolve(a1, u3)
                        end

                        if u27["$store"].is(a1) then
                            return u27["$store"].resolve(a1, u3)
                        end
                    end

                    return a1
                end
            ),
            store = a2.store,
        }

        return (transformJsonLeafFirst(
            a1,
            function(a1) -- Line: 113; upvalues: u27 (upval), u13 (val)
                if type(a1) == "table" then
                    if u27["$attribute"].is(a1) then
                        return u27["$attribute"].resolve(a1, u13)
                    end

                    if u27["$resource"].is(a1) then
                        return u27["$resource"].resolve(a1, u13)
                    end

                    if u27["$switch"].is(a1) then
                        return u27["$switch"].resolve(a1, u13)
                    end

                    if u27["$store"].is(a1) then
                        return u27["$store"].resolve(a1, u13)
                    end
                end

                return a1
            end
        ))
    end,
    resolveConfig = function(a1, a2) -- Line: 105; upvalues: u27 (val), transformJsonLeafFirst (val); types: a2: table
        return (transformJsonLeafFirst(
            a1,
            function(a1) -- Line: 113; upvalues: u27 (upval), a2 (val)
                if type(a1) == "table" then
                    if u27["$attribute"].is(a1) then
                        return u27["$attribute"].resolve(a1, a2)
                    end

                    if u27["$resource"].is(a1) then
                        return u27["$resource"].resolve(a1, a2)
                    end

                    if u27["$switch"].is(a1) then
                        return u27["$switch"].resolve(a1, a2)
                    end

                    if u27["$store"].is(a1) then
                        return u27["$store"].resolve(a1, a2)
                    end
                end

                return a1
            end
        ))
    end,
}