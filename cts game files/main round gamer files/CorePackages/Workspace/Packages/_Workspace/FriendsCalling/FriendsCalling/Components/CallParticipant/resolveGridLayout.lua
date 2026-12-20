-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallParticipant.resolveGridLayout
-- Decompile time: 1.65 ms

local u0 = {columns = 0, rows = 0, cardSize = Vector2.zero}
return function(a1, a2, a3) -- Line: 12; upvalues: u0 (val); types: a1: userdata, a2: number, a3: number
    if not (a2 <= 0) and not (a1.X <= 0) and not (a1.Y <= 0) then
        local v1, v2
        local v3 = u0
        local v4 = 0
        local v5, v6, v7 = a2, a1, a3

        for i = 1, a2 do
            v2 = math.ceil(v5 / i)
            v1 = math.min((v6.X - (i - 1) * v7) / i, (v6.Y - (v2 - 1) * v7) / v2 * 0.75)

            if v4 < v1 then
                v4 = v1
                v3 = {
                    columns = i,
                    rows = v2,
                    cardSize = Vector2.new(math.floor(v1), (math.floor(v1 / 0.75))),
                }
            end
        end

        return v3
    end

    return u0
end