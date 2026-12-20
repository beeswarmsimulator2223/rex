-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.useChannelTabUnreadWriter
-- Decompile time: 3.07 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local SetChannelUnreadStatus = require(ExpChat.Actions.SetChannelUnreadStatus)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

if SharedFlags.FFlagExpChatUseChannelTabsStore then
    return function(a1) -- Line: 16; upvalues: GetChannelTabsStore (val), React (val); types: a1: string
        local u3 = GetChannelTabsStore(false)
        return React.useCallback(
            function(a1_2) -- Line: 18; upvalues: u3 (val), a1 (val); types: a1_2: boolean
                u3.setChannelUnreadStatus(a1, a1_2)
            end,
            {u3, a1}
        )
    end
end

return function(a1)
    -- Line: 23
    -- upvalues: useDispatch (val), React (val), SetChannelUnreadStatus (val)
    -- types: a1: string
    local u2 = useDispatch()
    return React.useCallback(
        function(a1_2)
            -- Line: 25
            -- upvalues: u2 (val), SetChannelUnreadStatus (upval), a1 (val)
            -- types: a1_2: boolean
            u2(SetChannelUnreadStatus(a1, a1_2))
        end,
        {u2, a1}
    )
end