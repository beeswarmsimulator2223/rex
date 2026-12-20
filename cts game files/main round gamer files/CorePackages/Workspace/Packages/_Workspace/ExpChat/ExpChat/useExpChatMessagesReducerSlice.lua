-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.useExpChatMessagesReducerSlice
-- Decompile time: 0.94 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoactUtils = require(Parent.RoactUtils)
local tutils = require(Parent.tutils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

require(ExpChat.installReducer.Messages)

return function() -- Line: 14; upvalues: useSelector (val), tutils (val)
    return (useSelector(
        function(a1) -- Line: 15
            return a1.Messages
        end,
        tutils.shallowEqual
    ))
end