-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.createMomentScene
-- Decompile time: 0.57 ms

require(script.Parent.Types)

local builders = require(script.Parent.builders)

return function(a1, a2) -- Line: 14; upvalues: builders (val)
    local v1 = (a2 or builders)[a1.type]

    if v1 == nil then
        error((("createMomentScene: unknown scene type '%*'"):format(a1.type)))
    end

    return v1(a1.args)
end