-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsExternalNavigationAvailable
-- Decompile time: 8.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local isPageAvailable = require(AppChat.Utils.isPageAvailable)
local useChatPlacementContext = (require(AppChat.Contexts.ChatPlacementContext)).useChatPlacementContext
local FFlagAppChatOnConsoles = (require(Parent.SharedFlags)).FFlagAppChatOnConsoles
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy

return function(a1)
    -- Line: 21
    -- upvalues: useChatPlacementContext (val), FFlagAppChatOnConsoles (val), useAppPolicy (val), isPageAvailable (val)
    -- types: a1: table
    local chatPlacement = useChatPlacementContext().chatPlacement
    local v1 = if not FFlagAppChatOnConsoles then
        nil
    else
        useAppPolicy(function(a1) -- Line: 24
            return a1.getWebViewSupport()
        end)
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v2[j] = (isPageAvailable(j, chatPlacement, if not FFlagAppChatOnConsoles then nil else v1))
    end

    return v2
end