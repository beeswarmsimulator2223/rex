-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.createBackFunc
-- Decompile time: 2.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreens = require(AppChat.EnumScreens)
local FFlagAppChatFixBackButtonOnRotation = require(AppChat.Flags.FFlagAppChatFixBackButtonOnRotation)
local canPopParentStack = require(AppChat.Utils.canPopParentStack)

return function(a1)
    -- Line: 14
    -- upvalues: FFlagAppChatFixBackButtonOnRotation (val), canPopParentStack (val), EnumScreens (val)
    -- types: a1: table
    local navigateToRootStack = a1.navigateToRootStack

    if navigateToRootStack then
        return function()
            -- Line: 18
            -- upvalues: a1 (val), FFlagAppChatFixBackButtonOnRotation (upval), canPopParentStack (upval)
            -- upvalues: EnumScreens (upval), navigateToRootStack (val)
            if a1.closeInputBar then
                a1.closeInputBar()
            end

            if not a1.isRoot then
                a1.navigation.pop()
                return
            end

            if FFlagAppChatFixBackButtonOnRotation and canPopParentStack(a1.navigation) then
                a1.navigation.pop()
                return
            end

            a1.navigation.navigate(EnumScreens.EmptyConversation)
            navigateToRootStack()
        end
    end

    return a1.navigation.pop
end