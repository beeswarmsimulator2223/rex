-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.createLegalLinkRenderer
-- Decompile time: 2.09 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Cryo = require(Parent.Cryo)
local InlineLayout = require(Parent.InlineLayout)

require(Parent.InlineRichText)

local TextElement = InlineLayout.Components.InlineLayoutElements.TextElement
local LinkElement = InlineLayout.Components.InlineLayoutElements.LinkElement
local u21 = {name = "u", attributes = {}}

return function(a1)
    -- Line: 21
    -- upvalues: Cryo (val), TextElement (val), u21 (val), LinkElement (val)
    -- types: a1: function
    return function(a1_2, a2)
        -- Line: 22
        -- upvalues: Cryo (upval), TextElement (upval), u21 (upval), LinkElement (upval), a1 (val)
        local u4 = a1_2.attributes.href or ""
        local v1 = a2.processChildren(a1_2, a2)
        local v2 = Cryo.List.map(
            v1,
            function(a1, a2_2) -- Line: 25; upvalues: TextElement (upval), Cryo (upval), u21 (upval), a2 (val)
                return TextElement.new({
                    LayoutOrder = a2_2,
                    EngineTags = Cryo.List.join(
                        {u21},
                        a1.engineTags
                    ),
                    Text = a1.text,
                    fontStyle = a2.styles.fontStyle,
                    textStyle = a2.styles.textStyle,
                })
            end
        )

        if #v2 == 0 then
            return {}
        end

        return {
            LinkElement.new(
                v2,
                {
                    onActivated = function() -- Line: 41; upvalues: a1 (upval), u4 (val)
                        a1(u4)
                    end,
                }
            ),
        }
    end
end