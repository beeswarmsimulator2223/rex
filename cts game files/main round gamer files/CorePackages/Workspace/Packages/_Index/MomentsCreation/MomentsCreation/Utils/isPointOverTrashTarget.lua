-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.isPointOverTrashTarget
-- Decompile time: 1.03 ms

return function(a1, a2, a3, a4, a5)
    -- Line: 17
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: number
    local v1 = a1 - a2
    local v2 = false
    local X = v1.X

    if a3.X - a5 <= X then
        v2 = false

        if v1.X <= a3.X + a4.X + a5 then
            v2 = false
            local Y = v1.Y

            if a3.Y - a5 <= Y then
                v2 = v1.Y <= a3.Y + a4.Y + a5
            end
        end
    end

    return v2
end