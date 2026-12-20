-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.wiring.getOutputWires
-- Decompile time: 0.61 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
require(SceneUnderstanding.wiring.types)

return function(a1) -- Line: 7
    local v1 = {}
    local v2 = a1:GetOutputPins()
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        for k, n in a1:GetConnectedWires(j) do
            table.insert(v1, n)
        end
    end

    return v1
end