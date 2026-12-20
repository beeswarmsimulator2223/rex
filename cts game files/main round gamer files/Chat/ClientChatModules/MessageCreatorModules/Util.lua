-- Script path: game:GetService("Chat").ClientChatModules.MessageCreatorModules.Util
-- Decompile time: 16.62 ms

local v1, v2
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local Parent = script.Parent.Parent
local ChatSettings = require(Parent:WaitForChild("ChatSettings"))
local ChatConstants = require(Parent:WaitForChild("ChatConstants"))
local v3 = {}
local u34 = {}
u34.__index = u34

function u34.GetStringTextBounds(a1, a2, a3, a4, a5) -- Line: 32; upvalues: TextService (val)
    return TextService:GetTextSize(a2, a4, a3, a5 or Vector2.new(10000, 10000))
end

function u34.GetMessageHeight(a1, a2, a3, a4) -- Line: 37
    local StringTextBounds = a1:GetStringTextBounds(a2.Text, a2.Font, a2.TextSize, (Vector2.new(a4 or a3.AbsoluteSize.X, 1000)))

    if StringTextBounds.Y ~= math.floor(StringTextBounds.Y) then
        return StringTextBounds.Y + 1
    end

    return StringTextBounds.Y
end

function u34.GetNumberOfSpaces(a1, a2, a3, a4) -- Line: 47
    return (math.ceil((a1:GetStringTextBounds(a2, a3, a4)).X / (a1:GetStringTextBounds(" ", a3, a4)).X))
end

function u34.CreateBaseMessage(a1, a2, a3, a4, a5) -- Line: 53
    local FromObjectPool = a1:GetFromObjectPool("Frame")
    FromObjectPool.Selectable = false
    FromObjectPool.Size = UDim2.new(1, 0, 0, 18)
    FromObjectPool.Visible = true
    FromObjectPool.BackgroundTransparency = 1
    local FromObjectPool_2 = a1:GetFromObjectPool("TextLabel")
    FromObjectPool_2.Selectable = false
    FromObjectPool_2.Size = UDim2.new(1, -14, 1, 0)
    FromObjectPool_2.Position = UDim2.new(0, 8, 0, 0)
    FromObjectPool_2.BackgroundTransparency = 1
    FromObjectPool_2.Font = a3
    FromObjectPool_2.TextSize = a4
    FromObjectPool_2.TextXAlignment = Enum.TextXAlignment.Left
    FromObjectPool_2.TextYAlignment = Enum.TextYAlignment.Top
    FromObjectPool_2.TextTransparency = 0
    FromObjectPool_2.TextStrokeTransparency = 0.75
    FromObjectPool_2.TextColor3 = a5
    FromObjectPool_2.TextWrapped = true
    FromObjectPool_2.ClipsDescendants = true
    FromObjectPool_2.Text = a2
    FromObjectPool_2.Visible = true
    FromObjectPool_2.Parent = FromObjectPool

    return FromObjectPool, FromObjectPool_2
end

function u34.AddNameButtonToBaseMessage(a1, a2, a3, a4, a5) -- Line: 83
    local StringTextBounds = a1:GetStringTextBounds(a4, a2.Font, a2.TextSize)
    local FromObjectPool = a1:GetFromObjectPool("TextButton")
    FromObjectPool.Selectable = false
    FromObjectPool.Size = UDim2.new(0, StringTextBounds.X, 0, StringTextBounds.Y)
    FromObjectPool.Position = UDim2.new(0, 0, 0, 0)
    FromObjectPool.BackgroundTransparency = 1
    FromObjectPool.Font = a2.Font
    FromObjectPool.TextSize = a2.TextSize
    FromObjectPool.TextXAlignment = a2.TextXAlignment
    FromObjectPool.TextYAlignment = a2.TextYAlignment
    FromObjectPool.TextTransparency = a2.TextTransparency
    FromObjectPool.TextStrokeTransparency = a2.TextStrokeTransparency
    FromObjectPool.TextColor3 = a3
    FromObjectPool.Text = a4
    FromObjectPool.Visible = true
    FromObjectPool.Parent = a2
    local u41 = FromObjectPool.MouseButton1Click:connect(function()
        -- Line: 101
        -- upvalues: a1 (val), FromObjectPool (val), a5 (val)
        a1:NameButtonClicked(FromObjectPool, a5)
    end)
    local u42 = nil
    u42 = (FromObjectPool.Changed:connect(function(a1) -- Line: 106; upvalues: u41 (val), u42 (ref)
        if a1 == "Parent" then
            u41:Disconnect()
            u42:Disconnect()
        end
    end))

    return FromObjectPool
end

function u34.AddChannelButtonToBaseMessage(a1, a2, a3, a4, a5) -- Line: 116
    local StringTextBounds = a1:GetStringTextBounds(a4, a2.Font, a2.TextSize)
    local FromObjectPool = a1:GetFromObjectPool("TextButton")
    FromObjectPool.Selectable = false
    FromObjectPool.Size = UDim2.new(0, StringTextBounds.X, 0, StringTextBounds.Y)
    FromObjectPool.Position = UDim2.new(0, 0, 0, 0)
    FromObjectPool.BackgroundTransparency = 1
    FromObjectPool.Font = a2.Font
    FromObjectPool.TextSize = a2.TextSize
    FromObjectPool.TextXAlignment = a2.TextXAlignment
    FromObjectPool.TextYAlignment = a2.TextYAlignment
    FromObjectPool.TextTransparency = a2.TextTransparency
    FromObjectPool.TextStrokeTransparency = a2.TextStrokeTransparency
    FromObjectPool.TextColor3 = a3
    FromObjectPool.Text = a4
    FromObjectPool.Visible = true
    FromObjectPool.Parent = a2
    local u41 = FromObjectPool.MouseButton1Click:connect(function()
        -- Line: 134
        -- upvalues: a1 (val), FromObjectPool (val), a5 (val)
        a1:ChannelButtonClicked(FromObjectPool, a5)
    end)
    local u42 = nil
    u42 = (FromObjectPool.Changed:connect(function(a1) -- Line: 139; upvalues: u41 (val), u42 (ref)
        if a1 == "Parent" then
            u41:Disconnect()
            u42:Disconnect()
        end
    end))

    return FromObjectPool
end

function u34.AddTagLabelToBaseMessage(a1, a2, a3, a4) -- Line: 149
    local StringTextBounds = a1:GetStringTextBounds(a4, a2.Font, a2.TextSize)
    local FromObjectPool = a1:GetFromObjectPool("TextLabel")
    FromObjectPool.Selectable = false
    FromObjectPool.Size = UDim2.new(0, StringTextBounds.X, 0, StringTextBounds.Y)
    FromObjectPool.Position = UDim2.new(0, 0, 0, 0)
    FromObjectPool.BackgroundTransparency = 1
    FromObjectPool.Font = a2.Font
    FromObjectPool.TextSize = a2.TextSize
    FromObjectPool.TextXAlignment = a2.TextXAlignment
    FromObjectPool.TextYAlignment = a2.TextYAlignment
    FromObjectPool.TextTransparency = a2.TextTransparency
    FromObjectPool.TextStrokeTransparency = a2.TextStrokeTransparency
    FromObjectPool.TextColor3 = a3
    FromObjectPool.Text = a4
    FromObjectPool.Visible = true
    FromObjectPool.Parent = a2

    return FromObjectPool
end

function GetWhisperChannelPrefix() -- Line: 170; upvalues: ChatConstants (val)
    if ChatConstants.WhisperChannelPrefix then
        return ChatConstants.WhisperChannelPrefix
    end

    return "To "
end

function u34:NameButtonClicked(a2, a3) -- Line: 177; upvalues: ChatSettings (val), Players (val), LocalPlayer (ref)
    if not self.ChatWindow then
        return
    end

    if ChatSettings.ClickOnPlayerNameToWhisper then
        local v1 = Players:FindFirstChild(a3)

        if v1 and v1 ~= LocalPlayer then
            local v2 = GetWhisperChannelPrefix() .. a3

            if self.ChatWindow:GetChannel(v2) then
                self.ChatBar:ResetCustomState()

                if self.ChatWindow:GetTargetMessageChannel() ~= v2 then
                    self.ChatWindow:SwitchCurrentChannel(v2)
                end

                self.ChatBar:SetText("/w " .. a3)
                self.ChatBar:CaptureFocus()

                return
            end

            if not self.ChatBar:IsInCustomState() then
                self.ChatBar:SetText("/w " .. a3)
                self.ChatBar:CaptureFocus()
            end
        end
    end
end

function u34:ChannelButtonClicked(a2, a3) -- Line: 207; upvalues: ChatSettings (val)
    if not self.ChatWindow then
        return
    end

    if ChatSettings.ClickOnChannelNameToSetMainChannel and self.ChatWindow:GetChannel(a3) then
        self.ChatBar:ResetCustomState()

        if self.ChatWindow:GetTargetMessageChannel() ~= a3 then
            self.ChatWindow:SwitchCurrentChannel(a3)
        end

        self.ChatBar:ResetText()
        self.ChatBar:CaptureFocus()
    end
end

function u34.RegisterChatWindow(a1, a2) -- Line: 225
    a1.ChatWindow = a2
    a1.ChatBar = a2:GetChatBar()
end

function u34:GetFromObjectPool(a2) -- Line: 230
    if self.ObjectPool == nil then
        return Instance.new(a2)
    end

    return self.ObjectPool:GetInstance(a2)
end

function u34.RegisterObjectPool(a1, a2) -- Line: 237
    a1.ObjectPool = a2
end

function u34.CreateFadeFunctions(a1, a2) -- Line: 241
    local v1, v2
    local u38 = {}

    for k, v in pairs(a2) do
        u38[k] = {}

        for k2, i in pairs(v) do
            v1 = u38[k]
            v2 = {NormalizedExptValue = 1, Target = i.FadedIn, Current = k[k2]}
            v1[k2] = v2
        end
    end

    local function AnimGuiObjects() -- Line: 272; upvalues: u38 (val)
        for k, v in pairs(u38) do
            for k2, i in pairs(v) do
                k[k2] = i.Current
            end
        end
    end

    return function(a1, a2_2) -- Line: 254; upvalues: u38 (val), a2 (val)
        for k, v in pairs(u38) do
            for k2, i in pairs(v) do
                i.Target = a2[k][k2].FadedIn
                i.NormalizedExptValue = v1:NormalizedDefaultExptValueInSeconds(v2)
            end
        end
    end,
        function(a1, a2_2) -- Line: 263; upvalues: u38 (val), a2 (val)
            for k, v in pairs(u38) do
                for k2, i in pairs(v) do
                    i.Target = a2[k][k2].FadedOut
                    i.NormalizedExptValue = v1:NormalizedDefaultExptValueInSeconds(v2)
                end
            end
        end,
        function(a1, a2) -- Line: 280; upvalues: u38 (val), AnimGuiObjects (val)
            for k, v in pairs(u38) do
                for k2, i in pairs(v) do
                    i.Current = v1:Expt(i.Current, i.Target, i.NormalizedExptValue, v2)
                end
            end

            AnimGuiObjects()
        end
end

function u34.NewBindableEvent(a1, a2) -- Line: 298
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = a2

    return BindableEvent
end

function u34.RegisterGuiRoot(a1) -- Line: 304
end

function v3.new() -- Line: 308; upvalues: u34 (val)
    local v1 = setmetatable(
        {},
        u34
    )
    v1.ObjectPool = nil
    v1.ChatWindow = nil
    v1.DEFAULT_MESSAGE_CREATOR = "UnknownMessage"
    v1.MESSAGE_CREATOR_MODULES_VERSION = 1
    v1.KEY_MESSAGE_TYPE = "MessageType"
    v1.KEY_CREATOR_FUNCTION = "MessageCreatorFunc"
    v1.KEY_BASE_FRAME = "BaseFrame"
    v1.KEY_BASE_MESSAGE = "BaseMessage"
    v1.KEY_UPDATE_TEXT_FUNC = "UpdateTextFunction"
    v1.KEY_GET_HEIGHT = "GetHeightFunction"
    v1.KEY_FADE_IN = "FadeInFunction"
    v1.KEY_FADE_OUT = "FadeOutFunction"
    v1.KEY_UPDATE_ANIMATION = "UpdateAnimFunction"

    return v1
end

return (v3.new())