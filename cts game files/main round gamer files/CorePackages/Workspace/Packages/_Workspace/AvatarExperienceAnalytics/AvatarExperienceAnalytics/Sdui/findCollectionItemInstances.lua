-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Sdui.findCollectionItemInstances
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local CollectionService = game:GetService("CollectionService")
local ItemIndex = (require(Parent.Impressions)).Constants.ItemIndex

return function(a1) -- Line: 14; upvalues: CollectionService (val), ItemIndex (val); types: a1: string?
    local Attribute
    local v1 = {}

    if not a1 then
        return v1
    end

    for i, j in CollectionService:GetTagged(a1) do
        if j:IsA("GuiObject") then
            Attribute = j:GetAttribute(ItemIndex)

            if typeof(Attribute) == "number" then
                v1[Attribute] = j
            end
        end
    end

    return v1
end