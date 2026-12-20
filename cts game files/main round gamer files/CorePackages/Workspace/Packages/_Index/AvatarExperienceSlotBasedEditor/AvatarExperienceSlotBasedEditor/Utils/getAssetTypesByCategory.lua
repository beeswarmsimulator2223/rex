-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.getAssetTypesByCategory
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local Cryo = require(Parent.Cryo)
local Categories = require(script.Parent.Parent.Enums.Categories)

require(script.Parent.Parent.Types)

local BodyAssetTypes = (require(script.Parent.Parent.Constants)).BodyAssetTypes

return function(a1, a2) -- Line: 11; upvalues: Categories (val), Cryo (val), BodyAssetTypes (val); types: a2: table
    local u2 = {}
    local v1 = {}

    if a1 == Categories.Body then
        v1 = Cryo.List.map(
            BodyAssetTypes,
            function(a1) -- Line: 18
                return (tostring(a1.Value))
            end
        )
    end

    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        v1 = Cryo.List.join(
            v1 or {},
            Cryo.List.map(
                Cryo.List.filter(
                    j.assetTypes,
                    function(a1) -- Line: 32; upvalues: u2 (val)
                        if u2[a1] then
                            return false
                        end

                        u2[a1] = true

                        return true
                    end
                ),
                function(a1) -- Line: 39
                    return (tostring(a1.Value))
                end
            )
        )
    end

    if Cryo.List.find(v1, (tostring(Enum.AssetType.RightShoeAccessory.Value))) then
        table.insert(v1, (tostring(Enum.AssetType.LeftShoeAccessory.Value)))
    end

    return v1
end