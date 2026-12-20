-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberDevToolsHook.new"]
-- Decompile time: 7.52 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

require(Parent.LuauPolyfill)

local v1 = {}

local function isCallable(a1) -- Line: 29
    if typeof(a1) == "function" then
        return true
    end

    if typeof(a1) == "table" then
        local v1 = getmetatable(a1)

        if v1 and rawget(v1, "__call") then
            return true
        end

        if a1._isMockFunction then
            return true
        end
    end

    return false
end

local enableProfilerTimer = require(Parent.Shared).ReactFeatureFlags.enableProfilerTimer

require(script.Parent.ReactInternalTypes)
require(Parent.Shared)

local DidCapture = (require(script.Parent.ReactFiberFlags)).DidCapture
local u34 = nil
local u35 = nil
local u36 = false

function v1.isDevToolsPresent() -- Line: 64; upvalues: ReactGlobals (val)
    return ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ ~= nil
end

function v1.injectInternals(a1) -- Line: 68; upvalues: ReactGlobals (val), console (val), u34 (ref), u35 (ref)
    if ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__ == nil then
        return false
    end

    local __REACT_DEVTOOLS_GLOBAL_HOOK__ = ReactGlobals.__REACT_DEVTOOLS_GLOBAL_HOOK__

    if __REACT_DEVTOOLS_GLOBAL_HOOK__.isDisabled then
        return true
    end

    if not __REACT_DEVTOOLS_GLOBAL_HOOK__.supportsFiber then
        if ReactGlobals.__DEV__ then
            console.error("The installed version of React DevTools is too old and will not work with the current version of React. Please update React DevTools. https://reactjs.org/link/react-devtools")
        end

        return true
    end

    local success, err = pcall(function()
        -- Line: 91
        -- upvalues: u34 (upval), __REACT_DEVTOOLS_GLOBAL_HOOK__ (val), a1 (val), u35 (upval)
        u34 = __REACT_DEVTOOLS_GLOBAL_HOOK__.inject(a1)
        u35 = __REACT_DEVTOOLS_GLOBAL_HOOK__
    end)

    if not success and ReactGlobals.__DEV__ then
        console.error("React instrumentation encountered an error: %s.", err)
    end

    return true
end

function v1.onScheduleRoot(a1, a2)
    -- Line: 107
    -- upvalues: ReactGlobals (val), u35 (ref), u34 (ref), u36 (ref), console (val)
    if ReactGlobals.__DEV__ and u35 then
        local v1, v2
        local onScheduleFiberRoot = u35.onScheduleFiberRoot

        if typeof(onScheduleFiberRoot) == "function" then
            v1 = true
        elseif typeof(onScheduleFiberRoot) ~= "table" then
            v1 = false
        else
            v2 = getmetatable(onScheduleFiberRoot)
            v1 = if not v2 then
                not not onScheduleFiberRoot._isMockFunction
            else
                if not rawget(v2, "__call") then
                    not not onScheduleFiberRoot._isMockFunction
                else
                    true
        end

        if v1 then
            v2 = u34
            local success, err = pcall(u35.onScheduleFiberRoot, v2, a1, a2)

            if not success and ReactGlobals.__DEV__ and not u36 then
                u36 = true
                console.error("React instrumentation encountered an error: %s", err)
            end
        end
    end
end

function v1.onCommitRoot(a1, a2)
    -- Line: 127
    -- upvalues: u35 (ref), DidCapture (val), enableProfilerTimer (val), u34 (ref), ReactGlobals (val), u36 (ref)
    -- upvalues: console (val)
    if u35 then
        local v1
        local onCommitFiberRoot = u35.onCommitFiberRoot

        if typeof(onCommitFiberRoot) == "function" then
            v1 = true
        elseif typeof(onCommitFiberRoot) ~= "table" then
            v1 = false
        else
            local v2 = getmetatable(onCommitFiberRoot)
            v1 = if not v2 then
                not not onCommitFiberRoot._isMockFunction
            else
                if not rawget(v2, "__call") then
                    not not onCommitFiberRoot._isMockFunction
                else
                    true
        end

        if v1 then
            local success, err = pcall(function()
                -- Line: 133
                -- upvalues: a1 (val), DidCapture (upval), enableProfilerTimer (upval), u35 (upval), u34 (upval)
                -- upvalues: a2 (val)
                local v1 = (bit32.band(a1.current.flags, DidCapture)) == DidCapture

                if enableProfilerTimer then
                    u35.onCommitFiberRoot(u34, a1, a2, v1)
                    return
                end

                u35.onCommitFiberRoot(u34, a1, nil, v1)
            end)

            if not success and ReactGlobals.__DEV__ and not u36 then
                u36 = true
                console.error("React instrumentation encountered an error: %s", err)
            end
        end
    end
end

function v1.onCommitUnmount(a1)
    -- Line: 152
    -- upvalues: u35 (ref), u34 (ref), ReactGlobals (val), u36 (ref), console (val)
    if u35 then
        local v1, v2
        local onCommitFiberUnmount = u35.onCommitFiberUnmount

        if typeof(onCommitFiberUnmount) == "function" then
            v1 = true
        elseif typeof(onCommitFiberUnmount) ~= "table" then
            v1 = false
        else
            v2 = getmetatable(onCommitFiberUnmount)
            v1 = if not v2 then
                not not onCommitFiberUnmount._isMockFunction
            else
                if not rawget(v2, "__call") then
                    not not onCommitFiberUnmount._isMockFunction
                else
                    true
        end

        if v1 then
            v2 = u34
            local success, err = pcall(u35.onCommitFiberUnmount, v2, a1)

            if not success and ReactGlobals.__DEV__ and not u36 then
                u36 = true
                console.error("React instrumentation encountered an error: %s", err)
            end
        end
    end
end

return v1