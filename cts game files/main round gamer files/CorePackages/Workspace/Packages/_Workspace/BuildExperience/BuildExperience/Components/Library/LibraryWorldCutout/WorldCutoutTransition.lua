-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.WorldCutoutTransition
-- Decompile time: 8.86 ms

local u0 = {phase = "Home", progress = 0}
local u1 = {phase = "World", progress = 1}

return {
    initialState = u0,
    reduce = function(a1, a2) -- Line: 16; upvalues: u1 (val), u0 (val); types: a1: table, a2: table
        if a2.type == "Expand" then
            if a1.phase ~= "Home" and a1.phase ~= "Collapsing" then
                return a1
            end

            return {phase = "Expanding", progress = a1.progress}
        end

        if a2.type == "Collapse" then
            if a1.phase ~= "World" and a1.phase ~= "Expanding" then
                return a1
            end

            return {phase = "Collapsing", progress = a1.progress}
        end

        if a2.type ~= "Progress" then
            if a2.type == "Settle" then
                if a1.phase == "Expanding" then
                    return u1
                end

                if a1.phase == "Collapsing" then
                    return u0
                end

                return a1
            end

            if a1.phase == "Home" then
                return a1
            end

            return u0
        end

        local v1 = math.clamp(a2.progress, 0, 1)

        if a1.phase == "Expanding" then
            if v1 >= 1 then
                return u1
            end

            return {phase = "Expanding", progress = v1}
        end

        if a1.phase ~= "Collapsing" then
            return a1
        end

        if v1 <= 0 then
            return u0
        end

        return {phase = "Collapsing", progress = v1}
    end,
    isTransitioning = function(a1) -- Line: 39; types: a1: string
        local v1 = true

        if a1 ~= "Expanding" then
            v1 = a1 == "Collapsing"
        end

        return v1
    end,
    getTarget = function(a1) -- Line: 43; types: a1: string
        if a1 ~= "Expanding" and a1 ~= "World" then
            return 0
        end

        return 1
    end,
    interpolateRect = function(a1, a2, a3) -- Line: 47; types: a1: userdata, a2: userdata, a3: number
        local v1 = math.clamp(a3, 0, 1)
        return Rect.new(a1.Min:Lerp(a2.Min, v1), a1.Max:Lerp(a2.Max, v1))
    end,
}