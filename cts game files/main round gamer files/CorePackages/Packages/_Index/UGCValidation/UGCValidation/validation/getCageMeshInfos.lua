-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.getCageMeshInfos
-- Decompile time: 2.18 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Analytics = require(Parent.Analytics)
local getEditableMeshFromContext = require(Parent.util.getEditableMeshFromContext)
local u14 = {"InnerCage", "OuterCage"}
local u17 = {"ReferenceMeshId", "CageMeshId"}
local u20 = {
    Analytics.ErrorType.validateLayeredClothingAccessory_NoInnerCageId,
    Analytics.ErrorType.validateLayeredClothingAccessory_NoOuterCageId,
}

return function(a1, a2)
    -- Line: 17
    -- upvalues: u17 (val), u14 (val), Analytics (val), u20 (val), getEditableMeshFromContext (val)
    -- types: a1: userdata
    local Name, allowEditableInstances, format_2, v1, v2, v3, v4
    local WrapLayer = a1:FindFirstChild("Handle"):FindFirstChildOfClass("WrapLayer")
    local v5 = {}
    local v6 = {}

    if not WrapLayer then
        return false, {"Missing wraplayer"}, nil
    end

    local v7 = {WrapLayer.ReferenceMeshId, WrapLayer.CageMeshId}
    local v8 = nil
    local v9 = nil
    local v10, v11 = a1, a2

    for i, j in u17, v8, v9 do
        v1 = {
            fullName = string.format("%s %s", WrapLayer:GetFullName(), u14[i]),
            fieldName = j,
            contentId = v7[i],
            context = v10.Name,
        }

        if v1.contentId == "" then
            allowEditableInstances = v11.allowEditableInstances
        else
            allowEditableInstances = true

            if v1.contentId == nil then
                allowEditableInstances = v11.allowEditableInstances
            end
        end

        if allowEditableInstances then
            v2, v3 = getEditableMeshFromContext(WrapLayer, j, v11)

            if v2 then
                v1.editableMesh = v3
                table.insert(v5, v1)
            else
                table.insert(v6, (string.format("Failed to %s for layered clothing accessory '%s'. Make sure mesh exists and try again.", u14[i], v10.Name)))
            end
        else
            Analytics.reportFailure(u20[i], nil, v11)

            format_2 = string.format
            v4 = u14[i]
            Name = v10.Name

            table.insert(v6, (format_2("Missing %s (i.e. invalid %s) on layered clothing accessory '%s'. Make sure you are using a valid meshId and try again.\n", v4, j, Name)))
        end
    end

    if #v6 > 0 then
        return false, v6, nil
    end

    return true, nil, v5
end