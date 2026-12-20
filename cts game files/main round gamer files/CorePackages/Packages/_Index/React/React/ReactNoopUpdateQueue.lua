-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactNoopUpdateQueue
-- Decompile time: 2.50 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local u10 = {}

local function warnNoop(a1, a2)
    -- Line: 16
    -- upvalues: ReactGlobals (val), u10 (val), console (val)
    -- types: a2: string
    if ReactGlobals.__DEV__ then
        local v1 = a1.__componentName or "ReactClass"
        local v2 = v1 .. "." .. a2

        if u10[v2] then
            return
        end

        console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", a2, v1)

        u10[v2] = true
    end
end

return {
    isMounted = function(a1) -- Line: 51
        return false
    end,
    enqueueForceUpdate = function(a1, a2, a3) -- Line: 69; upvalues: ReactGlobals (val), u10 (val), console (val)
        if ReactGlobals.__DEV__ then
            local v1 = a1.__componentName or "ReactClass"
            local v2 = v1 .. ".forceUpdate"

            if u10[v2] then
                return
            end

            console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "forceUpdate", v1)

            u10[v2] = true
        end
    end,
    enqueueReplaceState = function(a1, a2, a3, a4) -- Line: 85; upvalues: ReactGlobals (val), u10 (val), console (val)
        if ReactGlobals.__DEV__ then
            local v1 = a1.__componentName or "ReactClass"
            local v2 = v1 .. ".replaceState"

            if u10[v2] then
                return
            end

            console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "replaceState", v1)

            u10[v2] = true
        end
    end,
    enqueueSetState = function(a1, a2, a3, a4) -- Line: 100; upvalues: ReactGlobals (val), u10 (val), console (val)
        if ReactGlobals.__DEV__ then
            local v1 = a1.__componentName or "ReactClass"
            local v2 = v1 .. ".setState"

            if u10[v2] then
                return
            end

            console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "setState", v1)

            u10[v2] = true
        end
    end,
}