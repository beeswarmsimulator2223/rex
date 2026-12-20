-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Profiling.ReactProfiler
-- Decompile time: 4.64 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)
local ReactProfilerContext = require(script.Parent.ReactProfilerContext)
local isReactProfilingEnabled = require(script.Parent.isReactProfilingEnabled)
local u21 = React.createContext(nil)

local function ReactProfiler(a1)
    -- Line: 20
    -- upvalues: React (val), u21 (val), ReactProfilerContext (val)
    -- types: a1: table
    local u4 = React.useRef(0)
    local u8 = React.useRef(0)
    local u12 = React.useContext(u21)
    local u16 = React.useContext(ReactProfilerContext)

    return React.createElement(
        React.Profiler,
        {
            id = a1.id,
            onRender = React.useCallback(
                function(a1, a2, a3, a4, a5, a6)
                    -- Line: 30
                    -- upvalues: u12 (val), u4 (val), u16 (val)
                    -- types: a1: string, a2: string, a3: number, a4: number, a5: number, a6: number
                    if u12 ~= nil then
                        local exclusiveRenderDurationRef = u12.exclusiveRenderDurationRef
                        exclusiveRenderDurationRef.current = exclusiveRenderDurationRef.current - a3
                    end

                    u4.current = u4.current + a3

                    if u16 ~= nil then
                        u16.onRender:fire({
                            profilerId = a1,
                            startTime = a5,
                            commitTime = a6,
                            duration = a3,
                            exclusiveDuration = u4.current,
                        })
                    end

                    u4.current = 0
                end,
                {}
            ),
            onCommit = React.useCallback(
                function(a1, a2, a3, a4)
                    -- Line: 61
                    -- upvalues: u12 (val), u8 (val), u16 (val)
                    -- types: a1: string, a2: string, a3: number, a4: number
                    if u12 ~= nil then
                        local exclusiveEffectDurationRef = u12.exclusiveEffectDurationRef
                        exclusiveEffectDurationRef.current = exclusiveEffectDurationRef.current - a3
                    end

                    u8.current = u8.current + a3

                    if u16 ~= nil then
                        u16.onCommit:fire({
                            profilerId = a1,
                            commitTime = a4,
                            duration = a3,
                            exclusiveDuration = u8.current,
                        })
                    end

                    u8.current = 0
                end,
                {}
            ),
        },
        React.createElement(
            u21.Provider,
            {
                key = "ExclusiveDurationsContext",
                value = React.useMemo(
                    function() -- Line: 83; upvalues: u4 (val), u8 (val)
                        return {exclusiveRenderDurationRef = u4, exclusiveEffectDurationRef = u8}
                    end,
                    {}
                ),
            },
            a1.children
        )
    )
end

return function(a1)
    -- Line: 104
    -- upvalues: isReactProfilingEnabled (val), React (val), ReactProfiler (val)
    -- types: a1: table
    if isReactProfilingEnabled then
        return React.createElement(
            ReactProfiler,
            {id = a1.id},
            a1.children
        )
    end

    return React.createElement(React.Fragment, nil, a1.children)
end