-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Loaders.useLoader
-- Decompile time: 5.81 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local LoaderContext = require(script.Parent.LoaderContext)

local function isLoadDescriptor(a1) -- Line: 19
    local v1 = false

    if typeof(a1) == "table" then
        v1 = a1["$load"] ~= nil
    end

    return v1
end

local function cacheKey(a1, a2) -- Line: 26; types: a1: string, a2: table?
    local v1

    if not a2 then
        return a1 .. "::{}"
    end

    local v2 = {}

    for k in pairs(a2) do
        table.insert(v2, k)
    end

    table.sort(v2)

    local v3 = {}

    for i, v in ipairs(v2) do
        v1 = a2[v]
        table.insert(v3, v .. "=" .. v1)
    end

    return a1 .. "::" .. table.concat(v3, ",")
end

local function useLoader(a1) -- Line: 60; upvalues: LoaderContext (val), React (val), cacheKey (val)
    local v1 = LoaderContext.useLoaderContext()
    local registryRef = v1.registryRef
    local cacheRef = v1.cacheRef
    local u12 = false

    if typeof(a1) == "table" then
        u12 = a1["$load"] ~= nil
    end

    local u16 = if not u12 then nil else a1["$load"]
    local params = if not u12 then nil else a1.params
    local v2, u30 = React.useState(
        if not u12 then {loading = false, data = a1} else {loading = true}
    )
    local v3, u35 = React.useState(0)
    local v4 = {params, a1, v3, u12}

    React.useEffect(
        function()
            -- Line: 78
            -- upvalues: u12 (val), u30 (val), a1 (val), registryRef (val), u16 (val), cacheKey (upval), params (val)
            -- upvalues: cacheRef (val)
            if not u12 then
                u30({loading = false, data = a1})
                return
            end

            local v1 = registryRef.current[u16]

            if not v1 then
                u30({
                    loading = false,
                    error = string.format("Loader \"%s\" not found in registry", u16),
                })
                return
            end

            local u19 = cacheKey(u16, params)
            local v2 = cacheRef.current[u19]

            if v2 then
                u30({loading = false, data = v2})
                return
            end

            local u26 = false
            u30({loading = true})

            ;((v1.fetch(
                params or {}
            )):andThen(function(a1) -- Line: 109; upvalues: u26 (ref), cacheRef (upval), u19 (val), u30 (upval)
                if u26 then
                    return
                end

                cacheRef.current[u19] = a1
                u30({loading = false, data = a1})
            end)):catch(function(a1) -- Line: 116; upvalues: u26 (ref), u30 (upval)
                if u26 then
                    return
                end

                u30({loading = false, error = tostring(a1)})
            end)

            return function() -- Line: 127; upvalues: u26 (ref)
                u26 = true
            end
        end,
        v4
    )

    v4 = {a1, params, u12}

    return {
        data = v2.data,
        loading = v2.loading,
        error = v2.error,
        retry = React.useCallback(
            function()
                -- Line: 132
                -- upvalues: u12 (val), cacheRef (val), cacheKey (upval), u16 (val), params (val), u35 (val)
                if not u12 then
                    return
                end

                cacheRef.current[(cacheKey(u16, params))] = nil
                u35(function(a1) -- Line: 137
                    return a1 + 1
                end)
            end,
            v4
        ),
    }
end

return {
    useLoader = useLoader,
    useListLoader = function(a1) -- Line: 156; upvalues: useLoader (val)
        local v1 = useLoader(a1)
        return {
            data = v1.data,
            loading = v1.loading,
            error = v1.error,
            retry = v1.retry,
        }
    end,
    useGroupedListLoader = function(a1) -- Line: 172; upvalues: useLoader (val)
        local v1 = useLoader(a1)
        return {
            data = v1.data,
            loading = v1.loading,
            error = v1.error,
            retry = v1.retry,
        }
    end,
}