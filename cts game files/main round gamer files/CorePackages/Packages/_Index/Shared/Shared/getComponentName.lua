-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.getComponentName
-- Decompile time: 4.19 ms

local getComponentName
local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local console = require(script.Parent.console)
local ReactSymbols = require(script.Parent.ReactSymbols)
local REACT_CONTEXT_TYPE = ReactSymbols.REACT_CONTEXT_TYPE
local REACT_FORWARD_REF_TYPE = ReactSymbols.REACT_FORWARD_REF_TYPE
local REACT_FRAGMENT_TYPE = ReactSymbols.REACT_FRAGMENT_TYPE
local REACT_PORTAL_TYPE = ReactSymbols.REACT_PORTAL_TYPE
local REACT_MEMO_TYPE = ReactSymbols.REACT_MEMO_TYPE
local REACT_PROFILER_TYPE = ReactSymbols.REACT_PROFILER_TYPE
local REACT_PROVIDER_TYPE = ReactSymbols.REACT_PROVIDER_TYPE
local REACT_STRICT_MODE_TYPE = ReactSymbols.REACT_STRICT_MODE_TYPE
local REACT_SUSPENSE_TYPE = ReactSymbols.REACT_SUSPENSE_TYPE
local REACT_SUSPENSE_LIST_TYPE = ReactSymbols.REACT_SUSPENSE_LIST_TYPE
local REACT_LAZY_TYPE = ReactSymbols.REACT_LAZY_TYPE
local REACT_BLOCK_TYPE = ReactSymbols.REACT_BLOCK_TYPE

require(script.Parent.ReactTypes)

local describeError = (require(script.Parent["ErrorHandling.roblox"])).describeError

local function getWrappedName(a1, a2, a3) -- Line: 44; types: a3: string
    local v1 = "<function>"

    if typeof(a2) == "table" then
        v1 = a2.displayName or a2.name or ""
    end

    return a1.displayName or not (v1 == "") and string.format("%s(%s)", a3, v1) or a3
end

local function getContextName(a1) -- Line: 57
    return a1.displayName or "Context"
end

function getComponentName(a1)
    -- Line: 61
    -- upvalues: ReactGlobals (val), console (val), REACT_FRAGMENT_TYPE (val), REACT_PORTAL_TYPE (val)
    -- upvalues: REACT_PROFILER_TYPE (val), REACT_STRICT_MODE_TYPE (val), REACT_SUSPENSE_TYPE (val)
    -- upvalues: REACT_SUSPENSE_LIST_TYPE (val), REACT_CONTEXT_TYPE (val), REACT_PROVIDER_TYPE (val)
    -- upvalues: REACT_FORWARD_REF_TYPE (val), REACT_MEMO_TYPE (val), getComponentName (val), REACT_BLOCK_TYPE (val)
    -- upvalues: REACT_LAZY_TYPE (val), describeError (val)
    local v1, v2

    if a1 == nil then
        return nil
    end

    local v3 = typeof(a1)

    if ReactGlobals.__DEV__ and v3 == "table" and typeof(a1.tag) == "number" then
        console.warn("Received an unexpected object in getComponentName(). This is likely a bug in React. Please file an issue.")
    end

    if v3 == "function" then
        local v4
        v1 = debug.info(a1, "n")

        if v1 and 0 < (string.len(v1)) then
            return v1
        end

        v2, v4 = debug.info(a1, "sl")

        return string.format("%s:%d", v2, v4)
    end

    if v3 == "string" then
        return a1
    end

    if a1 == REACT_FRAGMENT_TYPE then
        return "Fragment"
    end

    if a1 == REACT_PORTAL_TYPE then
        return "Portal"
    end

    if a1 == REACT_PROFILER_TYPE then
        return "Profiler"
    end

    if a1 == REACT_STRICT_MODE_TYPE then
        return "StrictMode"
    end

    if a1 == REACT_SUSPENSE_TYPE then
        return "Suspense"
    end

    if a1 == REACT_SUSPENSE_LIST_TYPE then
        return "SuspenseList"
    end

    if v3 == "table" then
        v1 = a1["$$typeof"]

        if v1 == REACT_CONTEXT_TYPE then
            return (a1.displayName or "Context") .. ".Consumer"
        end

        if v1 == REACT_PROVIDER_TYPE then
            return (a1._context.displayName or "Context") .. ".Provider"
        end

        if v1 == REACT_FORWARD_REF_TYPE then
            local render = a1.render
            local v5 = "<function>"

            if typeof(render) == "table" then
                v5 = render.displayName or render.name or ""
            end

            return a1.displayName
                or not (v5 == "") and string.format("%s(%s)", "ForwardRef", v5) or "ForwardRef"
        end

        if v1 == REACT_MEMO_TYPE then
            return getComponentName(a1.type)
        end

        if v1 == REACT_BLOCK_TYPE then
            return getComponentName(a1._render)
        end

        if v1 == REACT_LAZY_TYPE then
            local success, result = xpcall(a1._init, describeError, a1._payload)

            if success then
                return getComponentName(result)
            end

            return nil
        end

        if a1.displayName then
            return a1.displayName
        end

        if a1.name then
            return a1.name
        end

        v2 = getmetatable(a1)

        if v2 and rawget(v2, "__tostring") then
            return (tostring(a1))
        end
    end

    return nil
end

return getComponentName