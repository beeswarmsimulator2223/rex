-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingPrompts
-- Decompile time: 0.87 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.React)

local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)

return function(a1) -- Line: 14; upvalues: useNavigationFocus (val), useChatIsVisible (val); types: a1: table
    local v1 = useNavigationFocus()
    local v2 = useChatIsVisible()

    if v1 and v2 then
        return a1.renderPrompts()
    end

    return nil
end