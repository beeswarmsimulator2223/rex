-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.CustomConversationListRow.useCustomConversationListRowPresentation
-- Decompile time: 1.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)

return function(a1)
    -- Line: 25
    -- upvalues: useChatPagePadding (val), ChatPlacementContext (val), useThemeBackground (val), React (val)
    -- types: a1: table
    local v1 = useChatPagePadding()
    local v2 = ChatPlacementContext.useChatPlacementContext()
    local v3 = useThemeBackground() ~= nil
    local onActivated = a1.onActivated
    local v4 = {onActivated}
    local v5 = React.useCallback(
        function() -- Line: 33; upvalues: onActivated (val)
            if onActivated ~= nil then
                onActivated()
            end
        end,
        v4
    )

    return {
        entryHeight = a1.entryHeight or 64,
        pagePaddingLeft = v1.left,
        pagePaddingRight = v1.right,
        showBackground = not ChatPlacementContext.isPlacementInExperience(v2.chatPlacement) and not v3,
        onActivated = v5,
    }
end