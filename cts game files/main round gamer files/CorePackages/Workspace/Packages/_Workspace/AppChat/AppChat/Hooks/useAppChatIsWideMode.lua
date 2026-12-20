-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useAppChatIsWideMode
-- Decompile time: 3.28 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Responsive = require(Parent.Responsive)
local useIsWideMode = require(Parent.SocialCommon).Hooks.useIsWideMode
local FIntAppChatWideBreakpointMinHeight = require(AppChat.Flags.FIntAppChatWideBreakpointMinHeight)
local FIntAppChatWideBreakpointMinWidth = require(AppChat.Flags.FIntAppChatWideBreakpointMinWidth)

return function(a1)
    -- Line: 10
    -- upvalues: useIsWideMode (val), Responsive (val), FIntAppChatWideBreakpointMinWidth (val)
    -- upvalues: FIntAppChatWideBreakpointMinHeight (val)
    -- types: a1: boolean
    local v1 = useIsWideMode()
    local v2 = Responsive.useOrientation()
    local v3 = Responsive.useResponsive({
        {
            Key = "wide",
            minWidth = FIntAppChatWideBreakpointMinWidth,
            minHeight = FIntAppChatWideBreakpointMinHeight,
        },
    })
        == "wide"

    if not a1 then
        return v1
    end

    local v4 = true

    if v2 == Responsive.Keys.Portrait or not v3 then
        v4 = false
    end

    return v4
end