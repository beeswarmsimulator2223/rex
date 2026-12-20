-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getTextBounds
-- Decompile time: 3.95 ms

local CoreGui = game:GetService("CoreGui")
local ExpChat = script:FindFirstAncestor("ExpChat")
local TextChatService = game:GetService("TextChatService")
local TextService = game:GetService("TextService")
local getAbsolutePaddingbyDimension = require(ExpChat.BubbleChat.Helpers.getAbsolutePaddingbyDimension)
local getFFlagExpChatAlwaysRunTCS = (require(ExpChat.Parent.SharedFlags)).getFFlagExpChatAlwaysRunTCS

local function u30(a1, a2)
    -- Line: 9
    -- upvalues: CoreGui (val), getAbsolutePaddingbyDimension (val)
    -- types: a1: string
    local v1
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Enabled = false
    ScreenGui.Name = "RichTextSizingLabel"
    ScreenGui.Parent = CoreGui
    local TextLabel = Instance.new("TextLabel")
    TextLabel.TextWrapped = true
    TextLabel.RichText = true
    TextLabel.Parent = ScreenGui
    TextLabel.Text = a1
    TextLabel.TextSize = a2.TextSize

    if not a2.FontFace then
        TextLabel.Font = a2.Font
    else
        TextLabel.FontFace = a2.FontFace
    end

    TextLabel.Size = UDim2.fromOffset(a2.MaxWidth, 10000)
    local TextBounds = TextLabel.TextBounds

    ScreenGui:Destroy()

    if not a2.UIPadding then
        local Padding = a2.Padding
        v1 = Vector2.new(Padding * 4, Padding * 2)
    else
        local v2 = getAbsolutePaddingbyDimension(a2.UIPadding.PaddingLeft, TextBounds.X)
        local v3 = getAbsolutePaddingbyDimension(a2.UIPadding.PaddingRight, TextBounds.X)
        local v4 = getAbsolutePaddingbyDimension(a2.UIPadding.PaddingTop, TextBounds.Y)
        local v5 = getAbsolutePaddingbyDimension(a2.UIPadding.PaddingBottom, TextBounds.Y)
        v1 = Vector2.new((v2 + v3) * 2, v4 + v5)
    end

    return v1 + TextBounds
end

return function(a1, a2, a3)
    -- Line: 51
    -- upvalues: TextChatService (val), getFFlagExpChatAlwaysRunTCS (val), u30 (val), TextService (val)
    -- types: a1: string
    if a3 == nil then
        a3 = TextChatService
    end

    if not getFFlagExpChatAlwaysRunTCS()
        and a3.ChatVersion ~= Enum.ChatVersion.TextChatService then
        return (TextService:GetTextSize(a1, a2.TextSize, a2.Font, (Vector2.new(a2.MaxWidth, 10000))))
            + Vector2.new(a2.Padding * 4, a2.Padding * 2)
    end

    return (u30(a1, a2))
end