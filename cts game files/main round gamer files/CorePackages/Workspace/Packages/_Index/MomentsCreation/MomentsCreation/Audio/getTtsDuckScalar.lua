-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.getTtsDuckScalar
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local audioDuckingFastInts = require(Parent.MomentsCommon).Media.audioDuckingFastInts

return function() -- Line: 19; upvalues: audioDuckingFastInts (val)
    local v1 = audioDuckingFastInts.getCompressorParams()

    if v1.ratio <= 0 then
        return 1
    end

    return (math.clamp(10 ^ ((v1.makeupGain - -v1.threshold * (1 - 1 / v1.ratio)) / 20), 0, 1))
end