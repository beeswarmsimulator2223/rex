-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getTimestampFromCapture
-- Decompile time: 0.67 ms

local Parent = script.Parent.Parent
local getCaptureMetadata = require(Parent.Utils.getCaptureMetadata)

require(Parent.Types)

return function(a1) -- Line: 6; upvalues: getCaptureMetadata (val)
    local v1 = getCaptureMetadata(a1)

    if v1 then
        return v1.unixTimestamp
    end

    return nil
end