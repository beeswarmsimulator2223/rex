-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.wiring.toWirableInstance
-- Decompile time: 0.61 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local isWirable = require(SceneUnderstanding.wiring.isWirable)

require(SceneUnderstanding.wiring.types)

return function(a1) -- Line: 8; upvalues: isWirable (val); types: a1: userdata?
    if a1 and isWirable(a1) then
        return a1
    end

    return nil
end