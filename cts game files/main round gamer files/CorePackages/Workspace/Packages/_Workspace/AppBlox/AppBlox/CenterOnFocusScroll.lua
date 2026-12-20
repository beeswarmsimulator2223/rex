-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.CenterOnFocusScroll
-- Decompile time: 0.70 ms

return {
    getRevealOnlyCanvasY = function(a1, a2, a3, a4, a5) -- Line: 4; types: a1: number, a2: number, a3: userdata, a4: number, a5: number
        local v1 = a4 + a5

        if a4 <= a1 and a1 + a2 <= v1 then
            return nil
        end

        local v2 = a3.Y + (a1 - a4) - (a5 - a2) / 2

        if (math.abs(v2 - a3.Y)) < 1 then
            return nil
        end

        return v2
    end,
}