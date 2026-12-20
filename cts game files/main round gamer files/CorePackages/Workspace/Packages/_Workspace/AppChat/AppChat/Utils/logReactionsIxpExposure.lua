-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.logReactionsIxpExposure
-- Decompile time: 1.00 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local FStringAppChatReactionsIxpLayer = require(AppChat.Flags.FStringAppChatReactionsIxpLayer)

return function(a1, a2)
    -- Line: 14
    -- upvalues: UniversalAppPolicy (val), FStringAppChatReactionsIxpLayer (val)
    -- types: a1: userdata?, a2: function?
    if not (a2 or UniversalAppPolicy.getAppFeaturePolicies)().getPartyChatReactionsEligible() then
        return
    end

    local u21 = a1

    if u21 == nil then
        if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
            return
        end

        u21 = game:GetService("IXPService")
    end

    pcall(function() -- Line: 31; upvalues: u21 (ref), FStringAppChatReactionsIxpLayer (upval)
        u21:LogFlagLinkedUserLayerExposure(FStringAppChatReactionsIxpLayer)
    end)
end