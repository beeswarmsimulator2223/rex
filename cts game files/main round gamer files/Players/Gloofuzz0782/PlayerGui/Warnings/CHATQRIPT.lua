-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Warnings.CHATQRIPT
-- Decompile time: 5.21 ms

local AbsolutePosition, AbsoluteSize, X, Y, v1, v2, v3
local ChatWindowConfiguration = game.TextChatService.ChatWindowConfiguration
local ChatInputBarConfiguration = game.TextChatService.ChatInputBarConfiguration
local ChatImg = script.Parent.ChatImg
local ImageTransparency = ChatImg.ImageTransparency
local u212 = (1 / 0)
local Mouse = game.Players.LocalPlayer:GetMouse()
local v4 = false

while not v4 do
    v4 = pcall(function() -- Line: 10; upvalues: ChatImg (val)
        ChatImg.Visible = game.StarterGui:GetCore("ChatActive")
    end)

    if not v4 then
        task.wait(0.2)
    end
end

game.TextChatService.MessageReceived:Connect(function() -- Line: 18; upvalues: u212 (ref)
    u212 = tick() + 30
end)

ChatInputBarConfiguration.Changed:Connect(function(a1)
    -- Line: 22
    -- upvalues: ChatInputBarConfiguration (val), u212 (ref)
    if a1 == "IsFocused" and ChatInputBarConfiguration.IsFocused == true then
        u212 = tick() + 30
    end
end)

local v5 = nil
local v6 = nil
local v7 = nil
v4 = 0

while task.wait() do
    AbsoluteSize = ChatWindowConfiguration.AbsoluteSize
    AbsolutePosition = ChatWindowConfiguration.AbsolutePosition

    if AbsoluteSize ~= v5 or AbsolutePosition ~= v6 then
        v5 = AbsoluteSize
        v6 = AbsolutePosition
        ChatImg.Size = UDim2.new(0, AbsoluteSize.X + 16, 0, AbsoluteSize.Y + 24)
        ChatImg.Position = UDim2.new(0, AbsolutePosition.X - 8, 0, AbsolutePosition.Y - 16)
    end

    v3 = false
    X = Mouse.X

    if AbsolutePosition.X - 8 <= X then
        v3 = false

        if Mouse.X <= AbsolutePosition.X + AbsoluteSize.X + 8 then
            v3 = false
            Y = Mouse.Y

            if AbsolutePosition.Y - 16 <= Y then
                v3 = Mouse.Y <= AbsolutePosition.Y + AbsoluteSize.Y + 24
            end
        end
    end

    if v3 then
        u212 = tick() + 30
    end

    if v4 <= os.clock() then
        v4 = os.clock() + 0.25
        local u118 = false
        v2 = pcall(function() -- Line: 49; upvalues: u118 (ref)
            u118 = game.StarterGui:GetCore("ChatActive")
        end)
            and u118
            or false

        if ChatImg.Visible ~= v2 then
            ChatImg.Visible = v2
        end
    end

    if ChatImg.Visible then
        v1 = ChatInputBarConfiguration.IsFocused and ImageTransparency
            or math.clamp((tick() - u212) / ImageTransparency, ImageTransparency, 1)

        if v1 ~= v7 then
            v7 = v1
            ChatImg.ImageTransparency = v1
        end
    end
end