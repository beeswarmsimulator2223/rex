-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createAccessorySchema
-- Decompile time: 1.27 ms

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
                ClassName = "Part",
                _children = {
                    {ClassName = "Attachment", Name = a1},
                    {ClassName = "SpecialMesh"},
                    {ClassName = "StringValue", Name = "AvatarPartScaleType", _optional = true},
                    {ClassName = "TouchTransmitter", _optional = true},
                },
            },
        },
    }
end