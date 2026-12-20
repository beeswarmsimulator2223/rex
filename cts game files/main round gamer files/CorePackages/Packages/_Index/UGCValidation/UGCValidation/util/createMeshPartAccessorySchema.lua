-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createMeshPartAccessorySchema
-- Decompile time: 0.49 ms

return function(a1) -- Line: 2
    assert(a1, "attachmentName cannot be nil")
    return {
        ClassName = "Accessory",
        _children = {
            {
                Name = "ThumbnailConfiguration",
                ClassName = "Configuration",
                _optional = true,
                _children = {
                    {Name = "ThumbnailCameraTarget", ClassName = "ObjectValue"},
                    {Name = "ThumbnailCameraValue", ClassName = "CFrameValue"},
                },
            },
            {
                Name = "Handle",
                ClassName = "MeshPart",
                _children = {
                    {ClassName = "Attachment", Name = a1},
                    {ClassName = "SurfaceAppearance", Name = "SurfaceAppearance", _optional = true},
                    {ClassName = "StringValue", Name = "AvatarPartScaleType", _optional = true},
                    {ClassName = "TouchTransmitter", Name = "TouchInterest", _optional = true},
                },
            },
        },
    }
end