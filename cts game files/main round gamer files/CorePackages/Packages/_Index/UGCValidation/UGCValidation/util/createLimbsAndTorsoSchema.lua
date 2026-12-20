-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createLimbsAndTorsoSchema
-- Decompile time: 0.98 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local createIndividualBodyPartSchema = require(Parent.util.createIndividualBodyPartSchema)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: Constants (val), createIndividualBodyPartSchema (val)
    -- types: a2: string
    local v1 = Constants.ASSET_TYPE_INFO[a1]
    local v2 = {ClassName = "Folder", Name = {a2}, _children = {}}

    for k in pairs(v1.subParts) do
        table.insert(v2._children, (createIndividualBodyPartSchema(a1, k, a3)))
    end

    return v2
end