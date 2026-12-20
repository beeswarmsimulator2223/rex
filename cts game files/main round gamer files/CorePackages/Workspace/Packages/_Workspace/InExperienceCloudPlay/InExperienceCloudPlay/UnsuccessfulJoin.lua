-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.UnsuccessfulJoin
-- Decompile time: 1.19 ms

local MemStorageService = game:GetService("MemStorageService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")

require(InExperienceCloudPlay.CloudPlayTelemetry)

return {
    markUnsuccessfulJoin = function(a1) -- Line: 11; upvalues: MemStorageService (val)
        MemStorageService:SetItem("CloudPlayUnsuccessfulJoin", a1 or "true")
    end,
    consumeUnsuccessfulJoin = function() -- Line: 15; upvalues: MemStorageService (val)
        local Item = MemStorageService:GetItem("CloudPlayUnsuccessfulJoin")

        if Item == "" then
            return false, nil
        end

        MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")

        return true, if Item ~= "cloud" then if Item ~= "restyle" then nil else "restyle" else "cloud"
    end,
}