-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createEmoteSchema
-- Decompile time: 0.58 ms

local u0 = {
    "ThumbnailCharacterRotation",
    "ThumbnailHorizontalOffset",
    "ThumbnailKeyframe",
    "ThumbnailVerticalOffset",
    "ThumbnailZoom",
    "ThumbnailTime",
    "ThumbnailFieldOfView",
}
return function() -- Line: 15; upvalues: u0 (val)
    local v1 = {ClassName = "Animation", _children = {}}

    for i, j in u0 do
        table.insert(
            v1._children,
            {ClassName = "NumberValue", _optional = true, Name = j}
        )
    end

    return v1
end