-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.engineHasWrapLayerDeformationMaps
-- Decompile time: 0.37 ms

return function() -- Line: 4
    local WrapLayer = Instance.new("WrapLayer")
    local success = pcall(function() -- Line: 6; upvalues: WrapLayer (val)
        return WrapLayer.RotateScaleDeformationMap
    end)

    WrapLayer:Destroy()

    return success
end