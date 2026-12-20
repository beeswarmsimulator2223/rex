-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.openRobuxStore
-- Decompile time: 2.62 ms

local Parent = script.Parent.Parent
local SetPromptState = require(Parent.Actions.SetPromptState)
local PromptState = require(Parent.Enums.PromptState)
local PlatformInterface = require(Parent.Services.PlatformInterface)
local Thunk = require(Parent.Thunk)
local u18 = {PlatformInterface}

return function()
    -- Line: 13
    -- upvalues: Thunk (val), u18 (val), PlatformInterface (val), SetPromptState (val), PromptState (val)
    return Thunk.new(
        script.Name,
        u18,
        function(a1, a2) -- Line: 14; upvalues: PlatformInterface (upval), SetPromptState (upval), PromptState (upval)
            local v1 = a2[PlatformInterface]
            a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))
            v1.openRobuxStore()
        end
    )
end