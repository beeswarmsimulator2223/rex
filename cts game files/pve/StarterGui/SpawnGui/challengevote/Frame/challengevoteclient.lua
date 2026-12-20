-- Script path: game:GetService("StarterGui").SpawnGui.challengevote.Frame.challengevoteclient
-- Decompile time: 8.67 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local v1 = ReplicatedStorage:WaitForChild("Shared")
local v2 = v1:WaitForChild("RemoteEvent")
local RemoteFunction = v1:WaitForChild("RemoteFunction")
local Parent = script.Parent.Parent
local Value = (script:WaitForChild("list")).Value
local u35 = {}
local u36 = nil
local u37 = {["No Minimap"] = "", ["No Hitcam"] = "", LARP = "rbxassetid://124726570134013"}

v2.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: LocalPlayer (val), u35 (ref), u36 (ref), Value (val), u37 (val), RemoteFunction (val), Parent (val)
    local v1, v2

    if a1 ~= "vote" then
        if a1 == "stopvoting" then
            local GameGui_2

            if a2 == "challenge" then
                for k, v in pairs(Parent:GetChildren()) do
                    v.Visible = false
                end

                for k2, i in pairs(u35) do
                    i:Disconnect()
                end

                if LocalPlayer.PlayerGui:FindFirstChild("GameGui") then
                    GameGui_2 = LocalPlayer.PlayerGui.GameGui
                end
            elseif a2 == true then
                for k3, j in pairs(Parent:GetChildren()) do
                    j.Visible = false
                end

                for k4, k5 in pairs(u35) do
                    k5:Disconnect()
                end

                if LocalPlayer.PlayerGui:FindFirstChild("GameGui") then
                    GameGui_2 = LocalPlayer.PlayerGui.GameGui
                end
            end
        end

        return
    end

    if a2 ~= "challenge" then
        return
    end

    if LocalPlayer.PlayerGui:FindFirstChild("GameGui") then
        local GameGui = LocalPlayer.PlayerGui.GameGui

        if GameGui:FindFirstChild("MapBG") then
            GameGui.MapBG.Visible = false
        end

        if GameGui:FindFirstChild("MapBGDetail") then
            GameGui.MapBGDetail.Visible = false
        end
    end

    for k6, n in pairs(u35) do
        n:Disconnect()
    end

    u36 = nil
    u35 = {}

    for k7, m in pairs(Value:GetChildren()) do
        if m.Name:match("opt") then
            m.ImageLabel.UIStroke.Enabled = false
        end
    end

    for k8, i5 in pairs(a3) do
        v2 = Value

        if v2:FindFirstChild((("opt%*"):format(k8))) then
            v2 = Value:FindFirstChild((("opt%*"):format(k8)))
            v2.opt.Value = i5
            v2.ImageLabel.Image = u37[i5] or ""
            v2.info.vote.Text = i5
            v1 = v2.ImageLabel.MouseButton1Click:Connect(function()
                -- Line: 58
                -- upvalues: RemoteFunction (upval), i5 (val), u36 (upval), Value (upval)
                local v1 = RemoteFunction:InvokeServer("vote", "challenge", i5)

                for k, v in pairs(Value:GetChildren()) do
                    if v.Name:match("opt") then
                        if v.opt.Value ~= i5 then
                            v.ImageLabel.UIStroke.Enabled = false
                        else
                            v.ImageLabel.UIStroke.Enabled = v1
                        end
                    end
                end
            end)

            table.insert(u35, v1)
        end
    end

    for k9, i6 in pairs(Parent:GetChildren()) do
        i6.Visible = true
    end
end)