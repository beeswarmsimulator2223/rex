-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Adornments.MessageAvatar
-- Decompile time: 2.05 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
require(script.Parent.Parent.Types)

local function toAvatarImage(a1) -- Line: 22
    if a1 and a1.avatarContent then
        return a1.avatarContent
    end

    return ""
end

local function AvatarImage(a1)
    -- Line: 33
    -- upvalues: SignalsReact (val), React (val), toAvatarImage (val), Foundation (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalBinding(a1.getIdentity)
    return React.createElement(
        Foundation.Image,
        {
            tag = Foundation.Hooks.useDefaultTags(a1.sizeTag, "stroke-standard stroke-default radius-circle"),
            Image = React.useMemo(
                function() -- Line: 35; upvalues: u4 (val), toAvatarImage (upval)
                    return u4:map(toAvatarImage)
                end,
                {u4}
            ),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: React (val), Foundation (val), AvatarImage (val)
    -- types: a1: table
    if a1.visible then
        return React.createElement(
            AvatarImage,
            {
                getIdentity = a1.getIdentity,
                sizeTag = a1.sizeTag,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            }
        )
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {}
    local gutterTag = a1.gutterTag or a1.sizeTag
    v1.tag = gutterTag
    v1.LayoutOrder = a1.LayoutOrder
    v1.testId = a1.testId

    return createElement(View, v1)
end)