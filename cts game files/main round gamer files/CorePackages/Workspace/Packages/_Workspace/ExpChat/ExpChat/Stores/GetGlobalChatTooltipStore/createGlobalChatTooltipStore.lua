-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetGlobalChatTooltipStore.createGlobalChatTooltipStore
-- Decompile time: 1.36 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Display = require(Parent.Display)
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal

return function() -- Line: 28; upvalues: createSignal (val), Signals (val), Display (val)
    local v1, v2 = createSignal(false)
    local v3, v4 = createSignal(false)
    local v5, v6 = createSignal(false)
    local v7, v8 = createSignal(false)

    return {
        getShouldShowGlobalChatTooltip = v1,
        setShouldShowGlobalChatTooltip = v2,
        getIsChatWindowOpen = v3,
        setIsChatWindowOpen = v4,
        getIsGlobalChatTooltipDismissed = v5,
        setIsGlobalChatTooltipDismissed = v6,
        getIsGlobalChatTooltipEligible = v7,
        setIsGlobalChatTooltipEligible = v8,
        getIsScreenWideEnough = Signals.createComputed(function(a1) -- Line: 34; upvalues: Display (upval)
            return 720 <= Display.GetDisplayStore(a1).getViewportSize(a1).X
        end),
        reportImpression = function() -- Line: 49
        end,
    }
end