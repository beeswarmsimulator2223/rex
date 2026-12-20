-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallEndedSnackbar.CallEndedSnackbar
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local getCallEndedMessage = require(script.Parent.getCallEndedMessage)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 19
    -- upvalues: useTokens (val), getCallEndedMessage (val), React (val), Snackbar_DEPRECATED (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = getCallEndedMessage(a1.endReason)

    if v2 == nil then
        return nil
    end

    return React.createElement(
        Snackbar_DEPRECATED,
        {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -math.max(20, v1.Padding.XLarge)),
            testId = a1.testId or "friends-calling-call-ended-snackbar",
            title = v2,
        }
    )
end