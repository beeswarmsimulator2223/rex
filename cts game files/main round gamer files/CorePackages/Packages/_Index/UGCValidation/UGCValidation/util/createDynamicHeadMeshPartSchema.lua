-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createDynamicHeadMeshPartSchema
-- Decompile time: 0.42 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local createIndividualBodyPartSchema = require(Parent.util.createIndividualBodyPartSchema)

return function(a1) -- Line: 7; upvalues: createIndividualBodyPartSchema (val)
    local v1 = createIndividualBodyPartSchema(Enum.AssetType.DynamicHead, "Head", a1)
    table.insert(
        v1._children,
        {ClassName = "FaceControls", Name = {"FaceControls"}}
    )

    return v1
end