-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Thunks.GetGameProductInfo
-- Decompile time: 2.27 ms

local MarketplaceService = game:GetService("MarketplaceService")
local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local SetGameProductInfo = require(ExperienceLoadingScript.Actions.SetGameProductInfo)

return function(a1) -- Line: 6; upvalues: MarketplaceService (val), SetGameProductInfo (val)
    return function(a1_2) -- Line: 7; upvalues: a1 (val), MarketplaceService (upval), SetGameProductInfo (upval)
        coroutine.wrap(function()
            -- Line: 8
            -- upvalues: a1 (upval), MarketplaceService (upval), a1_2 (val), SetGameProductInfo (upval)
            local PlaceId = a1

            if not PlaceId or PlaceId <= 0 then
                while game.PlaceId <= 0 do
                    wait()
                end

                PlaceId = game.PlaceId
            end

            local success, err = pcall(function()
                -- Line: 16
                -- upvalues: MarketplaceService (upval), PlaceId (ref), a1_2 (upval), SetGameProductInfo (upval)
                local ProductInfoAsync = MarketplaceService:GetProductInfoAsync(PlaceId)
                a1_2:dispatch((SetGameProductInfo(ProductInfoAsync)))
            end)

            if not success then
                print("LoadingScreen:GetGameProductInfo: %s", err)
            end
        end)()
    end
end