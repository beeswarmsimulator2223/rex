-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.System.SystemInline
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local formatSystemRichText = require(script.Parent.formatSystemRichText)

require(script.Parent.SystemTypes)

return function(a1)
    -- Line: 17
    -- upvalues: SignalsReact (val), formatSystemRichText (val), React (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
            RichText = true,
            testId = "message-system",
            Text = SignalsReact.useSignalBinding(function(a1_2) -- Line: 18; upvalues: formatSystemRichText (upval), a1 (val)
                return formatSystemRichText(a1.getContent(a1_2))
            end),
        }
    )
end