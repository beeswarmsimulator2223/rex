-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.AddPrivateServerMemberConfirmation.AddPrivateServerMemberConfirmationContainer
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local React = require(Parent.React)
local AddPrivateServerMemberConfirmationView = require(script.Parent.AddPrivateServerMemberConfirmationView)
local useAddPrivateServerMemberConfirmationViewModel = require(script.Parent.useAddPrivateServerMemberConfirmationViewModel)

return function(a1)
    -- Line: 12
    -- upvalues: useAddPrivateServerMemberConfirmationViewModel (val), React (val)
    -- upvalues: AddPrivateServerMemberConfirmationView (val)
    local v1 = useAddPrivateServerMemberConfirmationViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(AddPrivateServerMemberConfirmationView, v1)
end