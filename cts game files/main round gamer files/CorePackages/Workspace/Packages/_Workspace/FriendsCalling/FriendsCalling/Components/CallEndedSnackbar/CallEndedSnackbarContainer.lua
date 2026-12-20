-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallEndedSnackbar.CallEndedSnackbarContainer
-- Decompile time: 2.33 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local CallEndedSnackbar = require(script.Parent.CallEndedSnackbar)
local getCallEndedMessage = require(script.Parent.getCallEndedMessage)
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 19
    -- upvalues: GetFriendsCallingStore (val), useSignalState (val), getCallEndedMessage (val), React (val)
    -- upvalues: CallEndedSnackbar (val)
    -- types: a1: table
    local u3 = GetFriendsCallingStore(false)
    useSignalState(u3.getCallEndedReason)

    local v1 = u3.getCallEndedReason(false)
    local u13 = if v1 == nil then nil else getCallEndedMessage(v1)
    local v2 = {u13, u3}

    React.useEffect(
        function() -- Line: 27; upvalues: u13 (val), u3 (val)
            if u13 == nil then
                return
            end

            local u5 = task.delay(4, u3.clearCallEndedReason)

            return function() -- Line: 32; upvalues: u5 (val)
                task.cancel(u5)
            end
        end,
        v2
    )

    if u13 ~= nil and v1 ~= nil then
        return React.createElement(
            "ScreenGui",
            {
                DisplayOrder = a1.displayOrder,
                IgnoreGuiInset = true,
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                [React.Tag] = "data-testid=friends-calling-call-ended-screen",
            },
            {
                Snackbar = React.createElement(
                    CallEndedSnackbar,
                    {endReason = v1}
                ),
            }
        )
    end

    return nil
end