-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.Team
-- Decompile time: 4.04 ms

local Players = game:GetService("Players")
local u5 = {"/team ", "/t ", "% "}

function IsTeamCommand(a1) -- Line: 10; upvalues: u5 (val)
    local v1
    local v2 = #u5

    for i = 1, v2 do
        v1 = u5[i]

        if string.sub(a1, 1, (v1:len())):lower() == v1 then
            return true
        end
    end

    return false
end

local u10 = {}
u10.__index = u10
local Util = require(script.Parent:WaitForChild("Util"))
local u19 = {}

function u10:EnterTeamChat() -- Line: 27
    self.TeamChatEntered = true
    self.MessageModeButton.Size = UDim2.new(0, 1000, 1, 0)
    self.MessageModeButton.Text = "[Team]"
    self.MessageModeButton.TextColor3 = self:GetTeamChatColor()
    local X = self.MessageModeButton.TextBounds.X
    self.MessageModeButton.Size = UDim2.new(0, X, 1, 0)
    self.TextBox.Size = UDim2.new(1, -X, 1, 0)
    self.TextBox.Position = UDim2.new(0, X, 0, 0)
    self.OriginalTeamText = self.TextBox.Text
    self.TextBox.Text = " "
end

function u10.TextUpdated(a1) -- Line: 41
    local Text = a1.TextBox.Text

    if not a1.TeamChatEntered then
        if not IsTeamCommand(Text) then
            return
        end

        a1:EnterTeamChat()

        return
    end

    if Text == "" then
        a1.MessageModeButton.Text = ""
        a1.MessageModeButton.Size = UDim2.new(0, 0, 0, 0)
        a1.TextBox.Size = UDim2.new(1, 0, 1, 0)
        a1.TextBox.Position = UDim2.new(0, 0, 0, 0)
        a1.TextBox.Text = ""
        a1.TeamChatEntered = false

        a1.ChatBar:ResetCustomState()
        a1.ChatBar:CaptureFocus()
    end
end

function u10.GetMessage(a1) -- Line: 64
    if a1.TeamChatEntered then
        return "/t " .. a1.TextBox.Text
    end

    return a1.TextBox.Text
end

function u10.ProcessCompletedMessage(a1) -- Line: 71
    return false
end

function u10.Destroy(a1) -- Line: 75
    a1.MessageModeConnection:disconnect()

    a1.Destroyed = true
end

function u10:GetTeamChatColor() -- Line: 80; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer.Team then
        return LocalPlayer.Team.TeamColor.Color
    end

    if self.ChatSettings.DefaultChannelNameColor then
        return self.ChatSettings.DefaultChannelNameColor
    end

    return Color3.fromRGB(35, 76, 142)
end

function u19.new(a1, a2, a3) -- Line: 91; upvalues: u10 (val)
    local u6 = setmetatable(
        {},
        u10
    )
    u6.Destroyed = false
    u6.ChatWindow = a1
    u6.ChatBar = a2
    u6.ChatSettings = a3
    u6.TextBox = a2:GetTextBox()
    u6.MessageModeButton = a2:GetMessageModeTextButton()
    u6.OriginalTeamText = ""
    u6.TeamChatEntered = false
    u6.MessageModeConnection = u6.MessageModeButton.MouseButton1Click:connect(function()
        -- Line: 102
        -- upvalues: u6 (val)
        local Text = u6.TextBox.Text

        if string.sub(Text, 1, 1) == " " then
            Text = string.sub(Text, 2)
        end

        u6.ChatBar:ResetCustomState()
        u6.ChatBar:SetTextBoxText(Text)
        u6.ChatBar:CaptureFocus()
    end)

    u6:EnterTeamChat()

    return u6
end

function ProcessMessage(a1, a2, a3, a4) -- Line: 117; upvalues: u19 (val)
    if a3.TargetChannel == "Team" then
        return
    end

    if IsTeamCommand(a1) then
        return u19.new(a2, a3, a4)
    end

    return nil
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.IN_PROGRESS_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage

return v1