-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.SystemItem
-- Decompile time: 2.04 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local formatInlineIcon = require(ChatUIPrimitives.Utils.formatInlineIcon)
local SystemContentModel = require(script.Parent.Parent.ContentKinds.System.SystemContentModel)
local Sizing = require(script.Parent.Parent.Sizing)

require(script.Parent.groupMessages)

local function systemRichText(a1)
    -- Line: 19
    -- upvalues: SystemContentModel (val), escapeRichText (val), formatInlineIcon (val)
    local v1
    local v2 = a1.message.contents[1]

    if (if v2 == nil then nil else SystemContentModel.getDetail(v2)) == nil then
        return ""
    end

    local text = if v1.richText ~= true then escapeRichText(v1.text) else v1.text

    if v1.iconName ~= nil then
        return (("%* %*"):format(
            formatInlineIcon(
                v1.iconName,
                {weight = "600"}
            ),
            text
        ))
    end

    return text
end

return function(a1)
    -- Line: 33
    -- upvalues: SignalsReact (val), systemRichText (val), Sizing (val), Foundation (val), React (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            RichText = true,
            testId = "message-system",
            tag = Foundation.Hooks.useDefaultTags((Sizing.useSizing()).system.tag, "size-full-0 auto-y text-wrap text-align-x-center content-muted"),
            Text = SignalsReact.useSignalBinding(function(a1_2) -- Line: 34; upvalues: systemRichText (upval), a1 (val)
                return (systemRichText(a1.itemSignal(a1_2)))
            end),
        }
    )
end