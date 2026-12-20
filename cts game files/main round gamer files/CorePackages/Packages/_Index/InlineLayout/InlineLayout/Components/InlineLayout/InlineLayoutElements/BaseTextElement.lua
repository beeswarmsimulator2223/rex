-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.BaseTextElement
-- Decompile time: 6.91 ms

local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local isCli = (require(Parent_2.MarkdownCore)).Utils.isCli
local TextSplitBy = require(Parent.Enums.TextSplitBy)
local SplitText = require(Parent.Utils.SplitText)

require(Parent.Types)

local Escape = require(Parent_2.MarkdownCore).Utils.Escape
local InlineElementType = require(Parent.Utils.InlineElementType)
local getFontFace = require(Parent.Utils.getFontFace)
local join = Dash.join
local u43 = {}

local function formatTextWithEngineTag(a1, a2) -- Line: 61; upvalues: Dash (val); types: a1: string
    return (("<%*%*>%*</%*>"):format(
        a2.name,
        Dash.reduce(
            a2.attributes,
            function(a1, a2, a3) -- Line: 62
                local v1 = if not string.find(a2, "\"") then "\"" else "'"
                return (("%* %*=%*%*%*"):format(a1, a3, v1, a2, v1))
            end,
            ""
        ),
        a1,
        a2.name
    ))
end

local function getRichText(a1, a2) -- Line: 70; upvalues: Escape (val), Dash (val); types: a1: string, a2: table
    return (Dash.reduce(
        a2,
        function(a1, a2) -- Line: 72; upvalues: Dash (upval)
            return (("<%*%*>%*</%*>"):format(
                a2.name,
                Dash.reduce(
                    a2.attributes,
                    function(a1, a2, a3) -- Line: 62
                        local v1 = if not string.find(a2, "\"") then "\"" else "'"
                        return (("%* %*=%*%*%*"):format(a1, a3, v1, a2, v1))
                    end,
                    ""
                ),
                a1,
                a2.name
            ))
        end,
        (Escape.escapeRichFormatting(a1))
    ))
end

local u46 = {}
u46.__index = u46
u46.__type = InlineElementType

function u46.new(a1, a2, a3)
    -- Line: 82
    -- upvalues: u46 (val), Dash (val), TextSplitBy (val), Escape (val)
    -- types: a1: function, a3: function?
    local v1 = setmetatable(
        {},
        u46
    )
    v1.props = a2
    v1.mapProps = a3 or Dash.identity
    v1.Element = a1
    v1.canForceSplit = v1.splitBy ~= TextSplitBy.Symbol
    local SplitBy = if not v1.props.SplitBy then
        TextSplitBy.Word
    else
        v1.props.SplitBy
    v1.splitBy = SplitBy
    local v2 = false

    if v1.props.EngineTags ~= nil then
        v2 = next(v1.props.EngineTags) ~= nil
    end

    v1.hasRichText = v2

    if v1.hasRichText and v1.props.Text then
        v1.props = Dash.assign(
            v1.props,
            {Text = Escape.unescapeRichFormatting(v1.props.Text)}
        )
    end

    return v1
end

function u46:_clone(a2) -- Line: 116; upvalues: u46 (val)
    return u46.new(self.Element, a2 or self.props, self.mapProps)
end

local TextService = game:GetService("TextService")

if isCli() then
    local v1 = {}
    v1.__index = v1
    TextService = setmetatable(
        {},
        v1
    )

    function v1.GetTextBoundsAsync(a1) -- Line: 127
        return {X = 100}
    end
end

function u46.getWidth(a1) -- Line: 132
    return a1:_getWidth(a1.props.Text)
end

function u46:_getWidth(a2)
    -- Line: 136
    -- upvalues: getFontFace (val), Escape (val), Dash (val), TextService (ref), u43 (val)
    -- types: self: table, a2: string
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Font = getFontFace(self.props.fontStyle)
    GetTextBoundsParams.Size = self.props.fontStyle.FontSize
    GetTextBoundsParams.Text = a2

    if self.hasRichText then
        local EngineTags = self.props.EngineTags
        local v1 = Escape.escapeRichFormatting(a2)
        GetTextBoundsParams.Text = Dash.reduce(
            EngineTags,
            function(a1, a2) -- Line: 72; upvalues: Dash (upval)
                return (("<%*%*>%*</%*>"):format(
                    a2.name,
                    Dash.reduce(
                        a2.attributes,
                        function(a1, a2, a3) -- Line: 62
                            local v1 = if not string.find(a2, "\"") then "\"" else "'"
                            return (("%* %*=%*%*%*"):format(a1, a3, v1, a2, v1))
                        end,
                        ""
                    ),
                    a1,
                    a2.name
                ))
            end,
            v1
        )
        GetTextBoundsParams.RichText = true
    end

    local success, err = pcall(function() -- Line: 148; upvalues: TextService (upval), GetTextBoundsParams (val)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams).X
    end)

    if success then
        return err
    end

    if not u43[GetTextBoundsParams.Text] then
        u43[GetTextBoundsParams.Text] = true
        warn((("Failed to get width for the %* in BaseTextElement"):format(GetTextBoundsParams.Text)))
    end

    GetTextBoundsParams.RichText = false

    return TextService:GetTextBoundsAsync(GetTextBoundsParams).X
end

function u46.split(a1, a2, a3)
    -- Line: 166
    -- upvalues: SplitText (val), TextSplitBy (val), join (val)
    -- types: a1: table, a2: number, a3: boolean?
    local v1, v2 = SplitText(
        if not a1.canForceSplit or not a3 then a1.splitBy else TextSplitBy.Symbol,
        function(a1_2) -- Line: 168; upvalues: a1 (val)
            return a1:_getWidth(a1_2)
        end,
        a1.props.Text,
        a2
    )
    local v3 = a1:_clone(
        (join(
            a1.props,
            {Text = v1}
        ))
    )

    if v2 then
        return v3, (a1:_clone(
            (join(
                a1.props,
                {Text = v2:gsub("^%s*", "")}
            ))
        ))
    end

    return v3, nil
end

function u46.trimStart(a1) -- Line: 181; upvalues: join (val)
    local Text = a1.props.Text

    if Text == nil then
        return a1
    end

    local v1 = Text:gsub("^%s+", "")

    if v1 == "" then
        return nil
    end

    if v1 == Text then
        return a1
    end

    return a1:_clone(
        (join(
            a1.props,
            {Text = v1}
        ))
    )
end

function u46.render(a1, a2, a3)
    -- Line: 196
    -- upvalues: Escape (val), Dash (val), React (val), join (val)
    -- types: a1: table, a3: number
    local Text = a1.props.Text

    if a1.hasRichText and a1.props.Text and a1.props.EngineTags then
        local Text_2 = a1.props.Text
        local EngineTags = a1.props.EngineTags
        local v1 = Escape.escapeRichFormatting(Text_2)
        Text = Dash.reduce(
            EngineTags,
            function(a1, a2) -- Line: 72; upvalues: Dash (upval)
                return (("<%*%*>%*</%*>"):format(
                    a2.name,
                    Dash.reduce(
                        a2.attributes,
                        function(a1, a2, a3) -- Line: 62
                            local v1 = if not string.find(a2, "\"") then "\"" else "'"
                            return (("%* %*=%*%*%*"):format(a1, a3, v1, a2, v1))
                        end,
                        ""
                    ),
                    a1,
                    a2.name
                ))
            end,
            v1
        )
    end

    return React.createElement(
        a1.Element,
        a1.mapProps(
            join(
                a1.props,
                {
                    id = a2,
                    Text = Text,
                    RichText = a1.hasRichText,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    LayoutOrder = a3,
                    key = tostring(a3),
                    EngineTags = Dash.None,
                }
            )
        )
    )
end

return u46