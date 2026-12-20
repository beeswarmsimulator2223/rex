-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.PinSeparation
-- Decompile time: 3.98 ms

return {
    resolve = function(a1, a2) -- Line: 18; types: a1: table, a2: table
        local minDistance, v1, v2
        local v3 = table.clone(a1)

        table.sort(
            v3,
            function(a1, a2) -- Line: 20; types: a1: table, a2: table
                if a1.priority ~= a2.priority then
                    return a2.priority < a1.priority
                end

                return a1.id < a2.id
            end
        )

        local previouslyHidden = a2.previouslyHidden or {}
        local v4 = a2.hysteresis or 0
        local v5 = {}
        local v6 = {}
        local v7 = nil
        local v8 = nil

        for i, j in v3, v7, v8 do
            minDistance = a2.minDistance
            v1 = minDistance + (if not previouslyHidden[j.id] then 0 else v4)
            v2 = false

            for k, n in v5 do
                if (j.position - n.position).Magnitude < v1 then
                    v2 = true
                    break
                end
            end

            if not v2 then
                table.insert(v5, j)
            else
                v6[j.id] = true
            end
        end

        return v6
    end,
    pinStatesEqual = function(a1, a2) -- Line: 55; types: a1: table, a2: table
        local v1

        for i, j in a1 do
            v1 = a2[i]

            if v1
                and v1.position == j.position
                and v1.opacity == j.opacity
                and v1.isFocused == j.isFocused then
                continue
            end

            return false
        end

        for k in a2 do
            if not a1[k] then
                return false
            end
        end

        return true
    end,
}