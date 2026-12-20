-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.useInExpConfigLoadingSkeleton
-- Decompile time: 3.89 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)

local function scheduleCancellableDelay(a1, a2) -- Line: 17; types: a1: number, a2: function
    local u2 = false
    local u3 = false
    local u7 = task.delay(
        a1,
        function() -- Line: 20; upvalues: u2 (ref), u3 (ref), a2 (val)
            if not u2 then
                u3 = true
                a2()
            end
        end
    )

    return function() -- Line: 27; upvalues: u2 (ref), u3 (ref), u7 (val)
        u2 = true

        if not u3 then
            task.cancel(u7)
        end
    end
end

return {
    CONFIG_LOADING_DELAY_SECONDS = 0.35,
    CONFIG_LOADING_MINIMUM_DISPLAY_SECONDS = 0.5,
    useInExpConfigLoadingSkeleton = function(a1, a2) -- Line: 35; upvalues: React (val); types: a1: boolean, a2: boolean
        local idle, idle_2 = React.useState("idle")
        local u10 = React.useRef(a1)
        local u14 = React.useRef(a2)
        u10.current = a1
        u14.current = a2
        local v1 = {a1, a2, idle}

        React.useEffect(
            function() -- Line: 42; upvalues: a1 (val), idle_2 (val), a2 (val), idle (val)
                if not a1 then
                    idle_2("idle")
                    return
                end

                if a2 then
                    if idle ~= "idle" then
                        return
                    end

                    idle_2("waiting")

                    return
                end

                if idle == "waiting" or idle == "visible" then
                    idle_2("idle")
                end
            end,
            v1
        )

        v1 = {idle}
        React.useEffect(
            function() -- Line: 54; upvalues: idle (val), u10 (val), u14 (val), idle_2 (val)
                if idle == "waiting" then
                    local function u1() -- Line: 56; upvalues: u10 (upval), u14 (upval), idle_2 (upval)
                        if u10.current and u14.current then
                            idle_2("minimum")
                            return
                        end

                        idle_2("idle")
                    end

                    local u2 = false
                    local u3 = false
                    local u7 = task.delay(
                        0.35,
                        function() -- Line: 20; upvalues: u2 (ref), u3 (ref), u1 (val)
                            if not u2 then
                                u3 = true
                                u1()
                            end
                        end
                    )

                    return function() -- Line: 27; upvalues: u2 (ref), u3 (ref), u7 (val)
                        u2 = true

                        if not u3 then
                            task.cancel(u7)
                        end
                    end
                end

                if idle ~= "minimum" then
                    return nil
                end

                local function u10_2() -- Line: 66; upvalues: u10 (upval), u14 (upval), idle_2 (upval)
                    if u10.current and u14.current then
                        idle_2("visible")
                        return
                    end

                    idle_2("idle")
                end

                local u11 = false
                local u12 = false
                local u16 = task.delay(
                    0.5,
                    function() -- Line: 20; upvalues: u11 (ref), u12 (ref), u10_2 (val)
                        if not u11 then
                            u12 = true
                            u10_2()
                        end
                    end
                )

                return function() -- Line: 27; upvalues: u11 (ref), u12 (ref), u16 (val)
                    u11 = true

                    if not u12 then
                        task.cancel(u16)
                    end
                end
            end,
            v1
        )

        local v2 = a1

        if v2 then
            v2 = true

            if idle ~= "minimum" then
                v2 = idle == "visible"
            end
        end

        return v2
    end,
}