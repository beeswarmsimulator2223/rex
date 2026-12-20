-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.userOwnsGamePass
-- Decompile time: 1.79 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local Promise = require(Parent.Promise)

return function(a1) -- Line: 21; upvalues: Promise (val), Players (val), MarketplaceService (val); types: a1: number
    return Promise.new(function(a1_2, a2) -- Line: 22; upvalues: Players (upval), MarketplaceService (upval), a1 (val)
        task.spawn(function()
            -- Line: 23
            -- upvalues: Players (upval), a2 (val), MarketplaceService (upval), a1 (upval), a1_2 (val)
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                a2("userOwnsGamePass: no LocalPlayer")
                return
            end

            local success, err = pcall(function()
                -- Line: 29
                -- upvalues: MarketplaceService (upval), LocalPlayer (val), a1 (upval)
                return MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, a1)
            end)

            if success then
                a1_2(err == true)
                return
            end

            a2((tostring(err)))
        end)
    end)
end