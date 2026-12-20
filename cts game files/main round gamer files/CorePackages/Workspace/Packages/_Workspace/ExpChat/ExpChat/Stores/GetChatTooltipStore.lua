-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatTooltipStore
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Signals = require(Parent.Signals)
local ExpChatShared = require(Parent.ExpChatShared)
local createChatTooltipStore = require(script.createChatTooltipStore)
local promptsApi = require(script.promptsApi)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore

return Signals.createComputed(function()
    -- Line: 15
    -- upvalues: createChatTooltipStore (val), FFlagExpChatUseUnifiedTooltipStore (val), promptsApi (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val)
    local u1 = createChatTooltipStore()

    if FFlagExpChatUseUnifiedTooltipStore then
        promptsApi.fetchAllTooltipEligibility(function(a1)
            -- Line: 19
            -- upvalues: u1 (val), FFlagExpChatPresetChatEnabled (upval)
            local customPrompts = a1.customPrompts
            u1.setIsEligible("GlobalChatTooltip", customPrompts.GlobalChatTooltip ~= nil)

            if FFlagExpChatPresetChatEnabled then
                u1.setIsEligible("PresetChatTooltip", customPrompts.PresetChatTooltip ~= nil)
            end
        end)
    end

    return u1
end)