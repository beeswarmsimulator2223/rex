-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsTagUtility
-- Decompile time: 1.15 ms

local CollectionService = game:GetService("CollectionService")
local Constants = require(script.Parent.Constants)

return {
    AddTag = function(self, a2, a3) -- Line: 4; upvalues: Constants (val), CollectionService (val)
        local current = self and self.current or nil

        if a2 and current then
            if not a3 then
                warn("addTag: impression instance not tagged, missing index")
            else
                current:SetAttribute(Constants.ItemIndex, a3)

                if not CollectionService:HasTag(current, a2) then
                    CollectionService:AddTag(current, a2)
                end
            end
        end
    end,
    RemoveTag = function(self, a2, a3) -- Line: 18; upvalues: Constants (val), CollectionService (val)
        local current = self and self.current or nil

        if a2 and current then
            if a3 then
                current:SetAttribute(Constants.ItemIndex, nil)
            end

            CollectionService:RemoveTag(current, a2)
        end
    end,
}