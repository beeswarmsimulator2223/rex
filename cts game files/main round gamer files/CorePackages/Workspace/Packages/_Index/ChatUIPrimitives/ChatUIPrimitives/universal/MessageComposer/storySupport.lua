-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.storySupport
-- Decompile time: 4.05 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(script.Parent.MessageComposer)
require(script.Parent.Parent.Types)

local PlainTextContentModel = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModel = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModel = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local u47 = {}
u47.noopDelivery = {
    sendMessageDraft = function(a1) -- Line: 20
    end,
}

function u47.draftLabel(a1)
    -- Line: 23
    -- upvalues: PlainTextContentModel (val), PresetContentModel (val), EmojiContentModel (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.contents, v5, v6 do
        v1 = PlainTextContentModel.getDraft(j)

        if v1 then
            table.insert(v4, (("plainText \"%*\""):format(v1.text)))
        end

        v2 = PresetContentModel.getDraft(j)

        if v2 then
            table.insert(v4, (("preset \"%*\" \"%*\""):format(v2.presetId, v2.displayText)))
        end

        v3 = EmojiContentModel.getDraft(j)

        if v3 then
            table.insert(v4, (("emoji \"%*\" %*"):format(v3.emojiId, v3.unicode)))
        end
    end

    if #v4 == 0 then
        return "(no content)"
    end

    return table.concat(v4, ", ")
end

function u47.useEventLog() -- Line: 46; upvalues: React (val)
    local v1, u4 = React.useState({})
    return v1,
        (React.useCallback(
            function(a1) -- Line: 48; upvalues: u4 (val); types: a1: string
                u4(function(a1_2) -- Line: 49; upvalues: a1 (val); types: a1_2: table
                    local v1 = table.clone(a1_2)
                    table.insert(v1, a1)

                    return v1
                end)
            end,
            {}
        ))
end

function u47.useDeliveryLog() -- Line: 64; upvalues: u47 (val), React (val)
    local v1, u3 = u47.useEventLog()
    local v2 = {u3}
    local u9 = React.useCallback(
        function(a1) -- Line: 67; upvalues: u3 (val), u47 (upval)
            u3((("sent: %*"):format((u47.draftLabel(a1)))))
        end,
        v2
    )
    local v3 = {u9}

    return {
        messageDelivery = React.useMemo(
            function() -- Line: 71; upvalues: u9 (val)
                return {sendMessageDraft = u9}
            end,
            v3
        ),
        entries = v1,
    }
end

function u47.LogPanel(a1) -- Line: 90; upvalues: React (val), Foundation (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = 0

    for i, j in a1.header or {} do
        v3 = v3 + 1
        v1 = ("header-%*"):format(i)
        v2[v1] = (React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
                Text = j,
                LayoutOrder = v3,
            }
        ))
    end

    if #a1.lines ~= 0 then
        for k, n in a1.lines do
            v3 = v3 + 1
            v1 = ("line-%*"):format(k)
            v2[v1] = (React.createElement(
                Foundation.Text,
                {
                    tag = "size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
                    Text = n,
                    LayoutOrder = v3,
                }
            ))
        end
    else
        v3 = v3 + 1
        v2.empty = React.createElement(
            Foundation.Text,
            {
                tag = "content-muted size-full-0 auto-y text-wrap text-align-x-left text-caption-medium",
                Text = a1.emptyText,
                LayoutOrder = v3,
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "col gap-xsmall auto-y",
            Size = UDim2.fromOffset(300, 0),
            LayoutOrder = a1.LayoutOrder,
        },
        v2
    )
end

function u47.Layout(a1) -- Line: 135; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "row gap-large auto-xy"},
        {
            composerColumn = React.createElement(
                Foundation.View,
                {
                    tag = "col gap-medium auto-y",
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(400, 0),
                },
                {
                    toolbar = if not a1.toolbar then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {tag = "size-full-0 auto-y", LayoutOrder = 1},
                            a1.toolbar
                        ),
                    composer = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 auto-y", LayoutOrder = 2},
                        a1.composer
                    ),
                }
            ),
            panel = if not a1.panel then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {tag = "auto-xy", LayoutOrder = 2},
                    a1.panel
                ),
        }
    )
end

return u47