-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.BubbleUsername
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
require(script.Parent.Parent.Parent.Types)

local Sizing = require(script.Parent.Parent.Parent.Sizing)
local useIdentityNameStyle = require(script.Parent.Parent.Parent.Identity.useIdentityNameStyle)
local u40 = {ItemLineAlignment = Enum.ItemLineAlignment.Start}

return function(a1)
    -- Line: 24
    -- upvalues: SignalsReact (val), useIdentityNameStyle (val), Sizing (val), Foundation (val), React (val), u40 (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalBinding(a1.getIdentity)
    return React.createElement(
        Foundation.Text,
        {
            tag = Foundation.Hooks.useDefaultTags((Sizing.useSizing()).username.tag, "auto-xy text-align-x-left"),
            flexItem = u40,
            Text = v1:map(function(a1) -- Line: 33
                if a1 then
                    return a1.displayName
                end

                return ""
            end),
            textStyle = useIdentityNameStyle(v1),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end