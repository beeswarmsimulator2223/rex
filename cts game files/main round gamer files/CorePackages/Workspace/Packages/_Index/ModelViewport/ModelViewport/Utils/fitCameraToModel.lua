-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Utils.fitCameraToModel
-- Decompile time: 0.62 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local CameraMath = require(ModelViewport.CameraMath)

return function(a1, a2) -- Line: 6; upvalues: CameraMath (val); types: a1: userdata
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    return CameraMath.fitCameraToBounds(BoundingBox, BoundingBox_2, a2)
end