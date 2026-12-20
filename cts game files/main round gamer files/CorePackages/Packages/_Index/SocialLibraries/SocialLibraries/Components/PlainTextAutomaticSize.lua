-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.PlainTextAutomaticSize
-- Decompile time: 3.64 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local ChatBubbleContainerAutomaticSize = require(script.Parent.ChatBubbleContainerAutomaticSize)
local Roact = dependencies.Roact
local withStyle = dependencies.UIBlox.Style.withStyle
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local useTextBounds = require(SocialLibraries.Utils.useTextBounds)

game:DefineFastFlag("FixPlainTextAutomaticSizeClippingText", false)

local FastFlag = game:GetFastFlag("FixPlainTextAutomaticSizeClippingText")
local u35 = {
    text = "",
    maxWidth = 0,
    innerPadding = 0,
    isIncoming = false,
    hasTail = false,
    LayoutOrder = 0,
    isPending = false,
}

u35[Roact.Change.AbsoluteSize] = function() -- Line: 21
end

local function TextContent(a1)
    -- Line: 33
    -- upvalues: useTextBounds (val), Roact (val), normalizeFontFace (val), FastFlag (val)
    -- types: a1: table
    local v1 = useTextBounds(a1.text, a1.font, a1.textSize, a1.contentMaxWidth)
        or Vector2.new(0, a1.textSize)
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        Text = a1.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = a1.textColor3,
        AutomaticSize = Enum.AutomaticSize.XY,
        FontFace = normalizeFontFace(a1.font),
        TextSize = a1.textSize,
    }
    local v3 = FastFlag
        and UDim2.fromOffset(math.ceil(v1.X), (math.ceil(v1.Y)))
        or UDim2.new(0, v1.X, 0, v1.Y)
    v2.Size = v3
    v2.TextTransparency = a1.textTransparency
    v2.TextYAlignment = Enum.TextYAlignment.Top

    return createElement(
        "TextLabel",
        v2,
        {
            SizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(a1.contentMaxWidth, (1 / 0))}
            ),
        }
    )
end

return function(a1)
    -- Line: 58
    -- upvalues: withStyle (val), u35 (val), Roact (val), ChatBubbleContainerAutomaticSize (val), TextContent (val)
    return withStyle(function(a1_2)
        -- Line: 59
        -- upvalues: a1 (val), u35 (upval), Roact (upval), ChatBubbleContainerAutomaticSize (upval), TextContent (upval)
        local maxWidth = a1.maxWidth or u35.maxWidth
        local innerPadding = a1.innerPadding or u35.innerPadding
        local v1 = math.max(0, maxWidth - innerPadding)
        local Body = a1_2.Font.Body
        local textSize = a1.textSize or a1_2.Font.BaseSize * Body.RelativeSize
        local text = a1.text or u35.text
        local font = a1.font or Body.Font
        local createElement = Roact.createElement
        local v2 = ChatBubbleContainerAutomaticSize
        local v3 = {}
        local isIncoming = a1.isIncoming or u35.isIncoming
        v3.isIncoming = isIncoming
        local hasTail = a1.hasTail or u35.hasTail
        v3.hasTail = hasTail
        local isPending = a1.isPending or u35.isPending
        v3.isPending = isPending
        v3.padding = innerPadding
        local LayoutOrder = a1.LayoutOrder or u35.LayoutOrder
        v3.LayoutOrder = LayoutOrder
        local AbsoluteSize = Roact.Change.AbsoluteSize
        local v4 = a1[Roact.Change.AbsoluteSize] or u35[Roact.Change.AbsoluteSize]
        v3[AbsoluteSize] = v4
        local v5 = {}
        local createElement_2 = Roact.createElement
        local v6 = {
            text = text,
            font = font,
            textSize = textSize,
            contentMaxWidth = v1,
            textColor3 = a1_2.Theme.TextEmphasis.Color,
        }
        v6.textTransparency = a1.isPending and a1_2.Theme.TextMuted.Transparency or 0
        v5.textContent = createElement_2(TextContent, v6)

        return createElement(v2, v3, v5)
    end)
end