-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.KB.ModuleScript
-- Decompile time: 1.20 ms

local Mouse = game.Players.LocalPlayer:GetMouse()
local v1 = {}
local RunService = game:GetService("RunService")
local u12 = nil
local Gui = script.Parent.Parent.Gui

function v1.CreateGui(a1, a2) -- Line: 8; upvalues: Gui (val), u12 (ref), RunService (val), Mouse (val)
    Gui.Header.Text = a1
    Gui.Body.Text = a2
    Gui.Visible = true
    u12 = RunService.RenderStepped:Connect(function(a1) -- Line: 12; upvalues: Gui (upval), Mouse (upval)
        Gui.Position = UDim2.new(0, Mouse.X + Gui.AbsoluteSize.X * 0.15, 0, Mouse.Y + Gui.AbsoluteSize.Y * 0.15)
    end)
end

function v1.DestroyGui() -- Line: 17; upvalues: Gui (val), u12 (ref)
    Gui.Header.Text = ""
    Gui.Body.Text = ""
    Gui.Visible = false

    u12:Disconnect()
end

return v1