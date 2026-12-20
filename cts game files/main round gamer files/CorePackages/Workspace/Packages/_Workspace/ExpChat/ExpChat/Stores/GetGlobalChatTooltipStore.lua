-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetGlobalChatTooltipStore
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Signals = require(Parent.Signals)
local createGlobalChatTooltipStore = require(script.createGlobalChatTooltipStore)
local fetchGlobalChatTooltipEligibility = require(script.fetchGlobalChatTooltipEligibility)

return Signals.createComputed(function()
    -- Line: 7
    -- upvalues: createGlobalChatTooltipStore (val), fetchGlobalChatTooltipEligibility (val)
    local u1 = createGlobalChatTooltipStore()
    u1.reportImpression = fetchGlobalChatTooltipEligibility.reportImpression

    fetchGlobalChatTooltipEligibility.fetchEligibility(function(a1) -- Line: 11; upvalues: u1 (val)
        u1.setIsGlobalChatTooltipEligible(a1.shouldShowTooltip)
    end)

    return u1
end)