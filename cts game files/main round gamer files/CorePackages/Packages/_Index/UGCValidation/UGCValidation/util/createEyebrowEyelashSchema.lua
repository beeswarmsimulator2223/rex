-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createEyebrowEyelashSchema
-- Decompile time: 0.68 ms

return function(a1) -- Line: 2
    assert(a1, "attachmentName cannot be nil")
    return {
        ClassName = "Accessory",
        _children = {
            {
                Name = "ThumbnailConfiguration",
                ClassName = "Configuration",
                _optional = true,
                _children = {{Name = "SkinColorValue", ClassName = "Color3Value"}},
            },
            {
                Name = "Handle",
                ClassName = "MeshPart",
                _children = {
                    {ClassName = "Attachment", Name = a1},
                    {ClassName = "WrapLayer"},
                    {ClassName = "SurfaceAppearance", _optional = true},
                    {ClassName = "StringValue", Name = "AvatarPartScaleType", _optional = true},
                    {ClassName = "TouchTransmitter", _optional = true},
                },
            },
        },
    }
end