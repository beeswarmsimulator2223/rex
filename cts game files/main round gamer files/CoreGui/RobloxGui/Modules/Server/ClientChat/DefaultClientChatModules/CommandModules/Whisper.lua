-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.Whisper
-- Decompile time: 8.10 ms

local Util = require(script.Parent:WaitForChild("Util"))
local ChatSettings = require(script.Parent.Parent:WaitForChild("ChatSettings"))
local Players = game:GetService("Players")
local u22 = nil

pcall(function() -- Line: 13; upvalues: u22 (ref)
    u22 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

local LocalPlayer = Players.LocalPlayer

while LocalPlayer == nil do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local u34 = {}
u34.__index = u34
local u35 = {}

function u34.TrimWhisperCommand(a1, a2) -- Line: 26
    if string.sub(a2, 1, 3):lower() == "/w " then
        return (string.sub(a2, 4))
    end

    if string.sub(a2, 1, 9):lower() == "/whisper " then
        return (string.sub(a2, 10))
    end

    return nil
end

function u34.TrimWhiteSpace(a1, a2) -- Line: 35
    return (string.gsub(a2, "%s+", "")), a2[#a2] == " "
end

function u34.ShouldAutoCompleteNames(a1) -- Line: 41; upvalues: ChatSettings (val)
    if ChatSettings.WhisperCommandAutoCompletePlayerNames ~= nil then
        return ChatSettings.WhisperCommandAutoCompletePlayerNames
    end

    return true
end

function u34:GetWhisperingPlayer(a2) -- Line: 48; upvalues: Players (val), LocalPlayer (ref), ChatSettings (val)
    local v1 = self:TrimWhisperCommand((a2:lower()))

    if v1 then
        local v2
        local v3, v4 = self:TrimWhiteSpace(v1)
        local v5 = {}
        local v6 = {}
        local Players_2 = Players:GetPlayers()
        local v7 = #Players_2

        for i = 1, v7 do
            if Players_2[i] ~= LocalPlayer then
                if string.sub(Players_2[i].Name:lower(), 1, (string.len(v3))) == v3 then
                    v5[Players_2[i]] = (Players_2[i].Name:lower())
                end

                if ChatSettings.WhisperByDisplayName then
                    v2 = Players_2[i].DisplayName:lower()

                    if string.sub(v2, 1, (string.len(v3))) == v3 then
                        v6[Players_2[i]] = v2
                    end
                end
            end
        end

        v7 = 0
        local v8 = nil
        local v9 = nil

        for k, v in pairs(v5) do
            v7 = v7 + 1
            v8 = k
            v9 = v

            if v == v3 and v4 then
                return k
            end
        end

        if ChatSettings.WhisperByDisplayName then
            for k2, j in pairs(v6) do
                if v8 ~= k2 then
                    v7 = v7 + 1
                    v8 = k2
                    v9 = j
                end
            end
        end

        if v7 == 1 and (self:ShouldAutoCompleteNames() or v9 == v3) then
            return v8
        end
    end

    return nil
end

function u34:GetWhisperChanneNameColor() -- Line: 106
    if self.ChatSettings.WhisperChannelNameColor then
        return self.ChatSettings.WhisperChannelNameColor
    end

    return Color3.fromRGB(102, 14, 102)
end

function u34:EnterWhisperState(a2) -- Line: 113; upvalues: ChatSettings (val), u22 (ref)
    self.PlayerNameEntered = true
    self.PlayerName = a2.Name
    self.PlayerDisplayName = a2.DisplayName
    self.MessageModeButton.Size = UDim2.new(0, 1000, 1, 0)
    local v1 = if not ChatSettings.PlayerDisplayNamesEnabled then
        string.format("[To %s]", a2.Name)
    else
        if not ChatSettings.WhisperByDisplayName then
            string.format("[To %s]", a2.Name)
        else
            string.format("[To %s]", a2.DisplayName)

    if u22.tryLocalize then
        v1 = u22:tryLocalize(v1)
    end

    self.MessageModeButton.Text = v1
    self.MessageModeButton.TextColor3 = self:GetWhisperChanneNameColor()
    local v2 = math.ceil(self.MessageModeButton.TextBounds.X)
    self.MessageModeButton.Size = UDim2.new(0, v2, 1, 0)
    self.TextBox.Size = UDim2.new(1, -v2, 1, 0)
    self.TextBox.Position = UDim2.new(0, v2, 0, 0)
    self.TextBox.Text = " "
end

function u34:TextUpdated() -- Line: 142
    local Text = self.TextBox.Text

    if not self.PlayerNameEntered then
        local WhisperingPlayer = self:GetWhisperingPlayer(Text)

        if not WhisperingPlayer then
            return
        end

        self:EnterWhisperState(WhisperingPlayer)

        return
    end

    if Text == "" then
        self.MessageModeButton.Text = ""
        self.MessageModeButton.Size = UDim2.new(0, 0, 0, 0)
        self.TextBox.Size = UDim2.new(1, 0, 1, 0)
        self.TextBox.Position = UDim2.new(0, 0, 0, 0)
        self.TextBox.Text = ""
        self.PlayerNameEntered = false

        self.ChatBar:ResetCustomState()
        self.ChatBar:CaptureFocus()
    end
end

function u34.GetMessage(a1) -- Line: 166
    if a1.PlayerNameEntered then
        return "/w " .. a1.PlayerName .. " " .. a1.TextBox.Text
    end

    return a1.TextBox.Text
end

function u34.ProcessCompletedMessage(a1) -- Line: 173
    return false
end

function u34.Destroy(a1) -- Line: 177
    a1.MessageModeConnection:disconnect()

    a1.Destroyed = true
end

function u35.new(a1, a2, a3, a4) -- Line: 182; upvalues: u34 (val)
    local u7 = setmetatable(
        {},
        u34
    )
    u7.Destroyed = false
    u7.ChatWindow = a1
    u7.ChatBar = a2
    u7.ChatSettings = a3
    u7.TextBox = a2:GetTextBox()
    u7.MessageModeButton = a2:GetMessageModeTextButton()
    u7.OriginalWhisperText = ""
    u7.PlayerNameEntered = false
    u7.MessageModeConnection = u7.MessageModeButton.MouseButton1Click:connect(function()
        -- Line: 193
        -- upvalues: u7 (val)
        local Text = u7.TextBox.Text

        if string.sub(Text, 1, 1) == " " then
            Text = string.sub(Text, 2)
        end

        u7.ChatBar:ResetCustomState()
        u7.ChatBar:SetTextBoxText(Text)
        u7.ChatBar:CaptureFocus()
    end)

    if a4 then
        u7:EnterWhisperState(a4)
        return u7
    end

    u7:TextUpdated()

    return u7
end

function ProcessMessage(a1, a2, a3, a4) -- Line: 212; upvalues: u35 (val)
    if string.sub(a1, 1, 3):lower() ~= "/w "
        and string.sub(a1, 1, 9):lower() ~= "/whisper " then
        return nil
    end

    return u35.new(a2, a3, a4)
end

function CreateCustomState(a1, a2, a3, a4) -- Line: 219; upvalues: u35 (val)
    return u35.new(a2, a3, a4, a1)
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.IN_PROGRESS_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage
v1.CustomStateCreator = CreateCustomState

return v1