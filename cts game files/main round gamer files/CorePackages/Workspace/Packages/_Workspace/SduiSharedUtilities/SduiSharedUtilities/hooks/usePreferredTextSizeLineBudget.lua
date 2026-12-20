-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.usePreferredTextSizeLineBudget
-- Decompile time: 1.36 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local TextSize = require(Parent.TextSize)
local getPreferredTextSizeLineBudget = require(SduiSharedUtilities.getPreferredTextSizeLineBudget)

return function(a1)
    -- Line: 15
    -- upvalues: React (val), TextSize (val), getPreferredTextSizeLineBudget (val), SignalsReact (val)
    -- types: a1: number?
    return SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 16; upvalues: TextSize (upval), getPreferredTextSizeLineBudget (upval), a1 (val)
                return getPreferredTextSizeLineBudget(TextSize.getTextSizeStore(a1_2).getTextSizeOffset(a1_2), a1)
            end,
            {a1}
        ))
    )
end