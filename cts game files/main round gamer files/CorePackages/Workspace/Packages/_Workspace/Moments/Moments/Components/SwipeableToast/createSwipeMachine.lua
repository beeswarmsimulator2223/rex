-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SwipeableToast.createSwipeMachine
-- Decompile time: 5.10 ms

require(script.Parent.swipeMath)
return function(a1) -- Line: 62; types: a1: boolean
    local u1 = "idle"
    local u2 = false
    local u3 = false
    local u4 = a1

    local function arrive(a1) -- Line: 68; upvalues: u1 (ref); types: a1: table
        if u1 ~= "entering" and u1 ~= "settling" then
            if u1 == "leaving" then
                u1 = "gone"
                table.insert(
                    a1,
                    {kind = "exited"}
                )
            end

            return
        end

        u1 = "resting"
        table.insert(
            a1,
            {kind = "restartTimer"}
        )
    end

    local function moveTo(a1, a2, a3)
        -- Line: 78
        -- upvalues: u4 (ref), arrive (val)
        -- types: a1: table, a2: string, a3: boolean
        if not u4 then
            table.insert(
                a1,
                {kind = "spring", target = a2, carryVelocity = a3}
            )
            return
        end

        table.insert(
            a1,
            {kind = "jump", target = a2}
        )

        arrive(a1)
    end

    local function collapse(a1) -- Line: 87; upvalues: u3 (ref); types: a1: table
        if u3 then
            u3 = false
            table.insert(
                a1,
                {kind = "collapse"}
            )
        end
    end

    return {
        getPhase = function() -- Line: 95; upvalues: u1 (ref)
            return u1
        end,
        isExpanded = function() -- Line: 98; upvalues: u3 (ref)
            return u3
        end,
        setReducedMotion = function(a1) -- Line: 101; upvalues: u4 (ref); types: a1: boolean
            u4 = a1
        end,
        start = function() -- Line: 104; upvalues: u1 (ref), u4 (ref), moveTo (val)
            local v1 = {}

            if u1 ~= "idle" then
                return v1
            end

            u1 = "entering"

            if not u4 then
                table.insert(
                    v1,
                    {kind = "jump", target = "exit"}
                )
            end

            moveTo(v1, "rest", false)

            return v1
        end,
        press = function() -- Line: 116; upvalues: u2 (ref), u1 (ref)
            local v1 = {}

            if not u2 and u1 ~= "idle" and u1 ~= "leaving" and u1 ~= "gone" then
                u2 = true

                if u1 == "entering" or u1 == "settling" then
                    table.insert(
                        v1,
                        {kind = "stopSpring"}
                    )
                end

                return v1
            end

            return v1
        end,
        scroll = function() -- Line: 127; upvalues: u2 (ref), u3 (ref), u1 (ref)
            local v1 = {}

            if u2 and not u3 then
                u1 = "dragging"
                u3 = true

                table.insert(
                    v1,
                    {kind = "expand"}
                )

                table.insert(
                    v1,
                    {kind = "pauseTimer"}
                )

                return v1
            end

            return v1
        end,
        release = function(a1) -- Line: 138; upvalues: u2 (ref), u1 (ref), u3 (ref), moveTo (val)
            local v1 = {}

            if not u2 then
                return v1
            end

            u2 = false

            if u1 ~= "dragging" then
                if u1 == "entering" or u1 == "settling" then
                    moveTo(v1, "rest", false)
                end

                return v1
            end

            if u3 then
                u3 = false
                table.insert(
                    v1,
                    {kind = "collapse"}
                )
            end

            if a1 ~= "dismiss" then
                u1 = "settling"
                moveTo(v1, "rest", true)

                return v1
            end

            u1 = "leaving"
            table.insert(
                v1,
                {kind = "dismiss"}
            )

            moveTo(v1, "exit", true)

            return v1
        end,
        requestExit = function() -- Line: 160; upvalues: u1 (ref), u2 (ref), u3 (ref), moveTo (val)
            local v1 = {}

            if u1 ~= "leaving" and u1 ~= "gone" then
                if u1 == "idle" then
                    u1 = "gone"
                    table.insert(
                        v1,
                        {kind = "exited"}
                    )

                    return v1
                end

                u2 = false

                if u3 then
                    u3 = false
                    table.insert(
                        v1,
                        {kind = "collapse"}
                    )
                end

                u1 = "leaving"
                table.insert(
                    v1,
                    {kind = "pauseTimer"}
                )

                moveTo(v1, "exit", false)

                return v1
            end

            return v1
        end,
        settled = function() -- Line: 177; upvalues: u2 (ref), arrive (val)
            local v1 = {}

            if not u2 then
                arrive(v1)
            end

            return v1
        end,
    }
end