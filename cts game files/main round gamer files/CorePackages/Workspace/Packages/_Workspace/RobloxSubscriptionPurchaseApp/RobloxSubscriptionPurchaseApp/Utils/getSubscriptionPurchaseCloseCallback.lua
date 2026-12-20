-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.getSubscriptionPurchaseCloseCallback
-- Decompile time: 2.69 ms

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local EngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
local EngineFeature_2 = game:GetEngineFeature("EnablePromptSignalRobloxSubscriptionPurchaseFinished")

return function()
    -- Line: 8
    -- upvalues: EngineFeature (val), Players (val), EngineFeature_2 (val), MarketplaceService (val)
    local v1 = false

    if EngineFeature then
        local success, err = pcall(function() -- Line: 11; upvalues: Players (upval)
            return Players.LocalPlayer.HasRobloxSubscription
        end)
        v1 = success and err == true
    end

    if not v1 and EngineFeature_2 then
        return function() -- Line: 18; upvalues: MarketplaceService (upval)
            MarketplaceService:signalPromptRobloxSubscriptionPurchaseFinished(" ", true)
        end
    end

    return nil
end