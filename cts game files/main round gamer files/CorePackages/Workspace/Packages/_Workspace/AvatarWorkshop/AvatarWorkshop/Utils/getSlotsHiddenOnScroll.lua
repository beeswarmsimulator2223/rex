-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getSlotsHiddenOnScroll
-- Decompile time: 2.80 ms

return {
    HIDE_DISTANCE = 8,
    SHOW_DISTANCE = 8,
    getInitialState = function() -- Line: 20
        return {isHidden = false}
    end,
    getNextState = function(a1, a2, a3, a4) -- Line: 26; types: a1: table, a2: number, a3: number, a4: number
        local v1
        local v2 = math.clamp(a2, 0, (math.max(a3, 0)))

        if v2 <= a4 then
            if not a1.isHidden and a1.anchorY == v2 then
                return a1
            end

            return {isHidden = false, anchorY = v2}
        end

        local anchorY = a1.anchorY

        if anchorY == nil then
            return {isHidden = a1.isHidden, anchorY = v2}
        end

        if a1.isHidden then
            v1 = math.max(anchorY, v2)

            if 8 <= v1 - v2 then
                return {isHidden = false, anchorY = v2}
            end

            if v1 ~= anchorY then
                return {isHidden = true, anchorY = v1}
            end

            return a1
        end

        v1 = math.min(anchorY, v2)

        if 8 <= v2 - v1 then
            return {isHidden = true, anchorY = v2}
        end

        if v1 ~= anchorY then
            return {isHidden = false, anchorY = v1}
        end

        return a1
    end,
}