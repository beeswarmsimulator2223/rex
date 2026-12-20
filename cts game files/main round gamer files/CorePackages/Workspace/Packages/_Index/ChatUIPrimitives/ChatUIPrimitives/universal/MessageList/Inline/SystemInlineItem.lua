-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Inline.SystemInlineItem
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)

require(Parent.Signals)

local SystemContentModel = require(script.Parent.Parent.Parent.ContentKinds.System.SystemContentModel)
local SystemInline = require(script.Parent.Parent.Parent.ContentKinds.System.SystemInline)

require(script.Parent.Parent.Parent.ContentKinds.System.SystemTypes)
require(script.Parent.Parent.groupMessages)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), SystemContentModel (val), SystemInline (val)
    -- types: a1: table
    local itemSignal = a1.itemSignal
    return React.createElement(
        SystemInline,
        {
            getContent = React.useMemo(
                function() -- Line: 19; upvalues: itemSignal (val), SystemContentModel (upval)
                    return function(a1) -- Line: 20; upvalues: itemSignal (upval), SystemContentModel (upval)
                        local v1 = itemSignal(a1).message.contents[1]

                        if v1 ~= nil then
                            return (SystemContentModel.getDetail(v1))
                        end

                        return nil
                    end
                end,
                {itemSignal}
            ),
        }
    )
end