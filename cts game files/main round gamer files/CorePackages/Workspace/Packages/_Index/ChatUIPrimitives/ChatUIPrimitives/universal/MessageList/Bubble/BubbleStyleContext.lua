-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.BubbleStyleContext
-- Decompile time: 2.28 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Sizing = require(script.Parent.Parent.Parent.Sizing)
local getBubbleTone = require(script.Parent.getBubbleTone)
local u26 = React.createContext(nil)

local function useBubbleStyle() -- Line: 26; upvalues: React (val), u26 (val), Foundation (val), getBubbleTone (val)
    local v1 = React.useContext(u26)
    local u7 = Foundation.Hooks.useTokens()
    local v2 = {u7}
    local v3 = React.useMemo(
        function() -- Line: 29; upvalues: u7 (val), getBubbleTone (upval)
            return {textStyle = getBubbleTone(false, u7).textStyle}
        end,
        v2
    )

    if v1 ~= nil then
        return v1
    end

    return v3
end

return {
    Context = u26,
    createBubbleStyle = function(a1, a2) -- Line: 20; upvalues: getBubbleTone (val); types: a1: boolean
        return {textStyle = getBubbleTone(a1, a2).textStyle}
    end,
    useBubbleStyle = useBubbleStyle,
    useBubbleFontStyle = function() -- Line: 38; upvalues: useBubbleStyle (val), Sizing (val)
        return useBubbleStyle(), Sizing.useSizing().bubble.fontStyle
    end,
}