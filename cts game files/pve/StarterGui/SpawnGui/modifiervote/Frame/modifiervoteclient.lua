-- Script path: game:GetService("StarterGui").SpawnGui.modifiervote.Frame.modifiervoteclient
-- Decompile time: 3.86 ms

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v1 = Shared:WaitForChild("RemoteEvent")
local RemoteFunction = Shared:WaitForChild("RemoteFunction")
local Parent = script.Parent.Parent
local Value = (script:WaitForChild("list")).Value
local u28 = {}
local u29 = nil
local u30 = {None = "rbxassetid://81755262847089", LARP = "rbxassetid://124726570134013"}

v1.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: u28 (ref), u29 (ref), Value (val), u30 (val), RemoteFunction (val), Parent (val)
    local v1, v2

    if a1 ~= "vote" then
        if a1 == "stopvoting" then
            if a2 == "modifier" then
                for k, v in pairs(Parent:GetChildren()) do
                    v.Visible = false
                end

                for k2, i in pairs(u28) do
                    i:Disconnect()
                end
            elseif a2 == true then
                for k3, j in pairs(Parent:GetChildren()) do
                    j.Visible = false
                end

                for k4, k5 in pairs(u28) do
                    k5:Disconnect()
                end
            end
        end

        return
    end

    if a2 ~= "modifier" then
        return
    end

    for k6, n in pairs(u28) do
        n:Disconnect()
    end

    u29 = nil
    u28 = {}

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
            v2.ImageLabel.Image = u30[i5] or ""
            v2.info.vote.Text = i5
            v1 = v2.ImageLabel.MouseButton1Click:Connect(function()
                -- Line: 41
                -- upvalues: RemoteFunction (upval), i5 (val), u29 (upval), Value (upval)
                local v1 = RemoteFunction:InvokeServer("vote", "modifier", i5)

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

            table.insert(u28, v1)
        end
    end

    for k9, i6 in pairs(Parent:GetChildren()) do
        i6.Visible = true
    end
end)