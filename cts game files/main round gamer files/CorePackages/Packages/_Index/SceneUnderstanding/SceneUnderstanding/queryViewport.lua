-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.queryViewport
-- Decompile time: 2.36 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local ViewportQueryOptions = require(SceneUnderstanding.options.ViewportQueryOptions)

return function(a1, a2, a3) -- Line: 8; upvalues: ViewportQueryOptions (val); types: a1: userdata, a2: function
    local v1, v2, v3, v4
    local v5 = ViewportQueryOptions.new(a3)
    local v6 = 0
    local v7 = 1
    local v8 = 0
    local v9 = 0
    local v10 = 1
    local v11 = 0
    local maxScreenDivisions = v5.maxScreenDivisions
    local v12 = math.ceil(maxScreenDivisions / 2) - 1
    local v13 = {}
    local v14 = maxScreenDivisions * maxScreenDivisions
    local v15, v16 = a1, a2

    for i = 1, v14 do
        v1 = Vector2.new((v6 + 0.5 + v12) * (v15.ViewportSize.X / maxScreenDivisions), (v8 + 0.5 + v12) * (v15.ViewportSize.Y / maxScreenDivisions))
        v2 = v15:ScreenPointToRay(v1.X, v1.Y)
        v3 = workspace:Raycast(v2.Origin, v2.Direction * v5.maxDistance, v5.raycastParams)

        if v3
            and v3.Instance
            and not table.find(v13, v3.Instance)
            and v16(v3.Instance) then
            table.insert(v13, v3.Instance)

            if v5.limit <= #v13 then
                return v13
            end
        end

        v6 = v6 + v7
        v8 = v8 + v9
        v11 = v11 + 1

        if v11 == v10 then
            v11 = 0
            v4 = v7
            v7 = -v9

            if v4 == 0 then
                v10 = v10 + 1
            end
        end
    end

    return v13
end