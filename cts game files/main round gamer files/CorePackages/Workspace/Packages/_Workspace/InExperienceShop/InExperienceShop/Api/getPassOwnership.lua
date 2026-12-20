-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.getPassOwnership
-- Decompile time: 1.86 ms

local MarketplaceService = game:GetService("MarketplaceService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)

require(InExperienceShop.Types)

return {
    getPassOwnership = function(a1, a2) -- Line: 12; upvalues: Promise (val), MarketplaceService (val); types: a1: userdata, a2: number
        return Promise.new(function(a1_2, a2_2) -- Line: 13; upvalues: MarketplaceService (upval), a1 (val), a2 (val)
            task.spawn(function()
                -- Line: 14
                -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval), a2_2 (val), a1_2 (val)
                local v1
                local success, err = pcall(function()
                    -- Line: 15
                    -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval)
                    return MarketplaceService:GetPassOwnershipAsync(a1, a2)
                end)

                if not success then
                    a2_2((tostring(err)))
                    return
                end

                if typeof(err) ~= "table" then
                    v1 = nil
                else
                    v1 = {Owned = err.Owned == true}
                    v1.Active = err.Active == true
                    v1.StartTime = err.StartTime
                    v1.EndTime = err.EndTime
                end

                a1_2(v1)
            end)
        end)
    end,
}