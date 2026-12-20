-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.PromptPurchase
-- Decompile time: 3.47 ms

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Analytics = require(Parent.Services.Analytics)
local Constants = require(Parent.Constants)
local SetItemBeingPurchased = require(Parent.Actions.SetItemBeingPurchased)
local SendCounter = require(Parent.Thunks.SendCounter)
local ReportPurchaseAttemptUnifiedEvent = require(Parent.Thunks.ReportPurchaseAttemptUnifiedEvent)
local FFlagAXIaBSinglePurchaseUnifiedEvents = require(Parent.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)
local u44 = game:DefineFastFlag("FixInspectAndBuyThirdPartySales", false)
local u45 = {Analytics}

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 22
    -- upvalues: Thunk (val), u45 (val), Analytics (val), Constants (val), FFlagAXIaBSinglePurchaseUnifiedEvents (val)
    -- upvalues: SetItemBeingPurchased (val), MarketplaceService (val), Players (val), SendCounter (val), u44 (val)
    -- upvalues: ReportPurchaseAttemptUnifiedEvent (val)
    return Thunk.new(
        script.Name,
        u45,
        function(a1_2, a2_2)
            -- Line: 31
            -- upvalues: Analytics (upval), a4 (val), a2 (val), Constants (upval)
            -- upvalues: FFlagAXIaBSinglePurchaseUnifiedEvents (upval), a6 (val), SetItemBeingPurchased (upval)
            -- upvalues: a1 (val), MarketplaceService (upval), Players (upval), a3 (val), a5 (val), SendCounter (upval)
            -- upvalues: a7 (val), u44 (upval), ReportPurchaseAttemptUnifiedEvent (upval)
            local v1 = a2_2[Analytics]
            local v2 = false

            if a4 ~= nil then
                v2 = a2 ~= Constants.ItemType.Bundle
            end

            a1_2:dispatch((SetItemBeingPurchased(a1, a2, if not FFlagAXIaBSinglePurchaseUnifiedEvents then nil else if not v2 then nil else a6)))

            if v2 then
                MarketplaceService:PromptCollectiblesPurchase(Players.LocalPlayer, a1, a3, a5, a4, a6)
                a1_2:dispatch((SendCounter(Constants.Counters.PromptLimitedCollectiblesPurchase)))
            elseif a2 == Constants.ItemType.Bundle then
                MarketplaceService:PromptBundlePurchase(Players.LocalPlayer, a1)
                a1_2:dispatch((SendCounter(Constants.Counters.PromptBundlePurchase)))
            elseif a2 ~= Constants.ItemType.Asset then
                a1_2:dispatch((SendCounter(Constants.Counters.PromptPurchaseUnknownItemType)))
            else
                local v3 = not a7

                if u44 or a3 == nil or not v3 then
                    MarketplaceService:PromptRobloxPurchase(a1, false)
                    a1_2:dispatch((SendCounter(Constants.Counters.PromptRobloxPurchase)))
                else
                    MarketplaceService:PromptPurchase(Players.LocalPlayer, a1, false)
                    a1_2:dispatch((SendCounter(Constants.Counters.PromptUnlimitedCollectiblePurchase)))
                end
            end

            if FFlagAXIaBSinglePurchaseUnifiedEvents then
                local v4
                a1_2:dispatch((ReportPurchaseAttemptUnifiedEvent(a1, a2, v4)))

                return
            end

            v1.reportPurchaseAttempt(a2, a1)
        end
    )
end