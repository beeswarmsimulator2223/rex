-- Script path: game:GetService("StarterGui").SpawnGui.modevote.Frame.modevoteclient
-- Decompile time: 7.36 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("TweenService")

local Shared = ReplicatedStorage:WaitForChild("Shared")
local v1 = Shared:WaitForChild("RemoteEvent")
local RemoteFunction = Shared:WaitForChild("RemoteFunction")
local Parent = script.Parent.Parent
local Value = script:WaitForChild("list").Value

TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

local u38 = {}
local u39 = nil
local u40 = {
    ["Advance to Yew Kay"] = "rbxassetid://12175632522",
    Afghantis = "rbxassetid://13179474556",
    ["Arctic Sea"] = "rbxassetid://12175630587",
    ["Fields of Ae"] = "rbxassetid://13065797927",
    Karelia = "rbxassetid://12313806429",
    ["Red Desert"] = "rbxassetid://12175627526",
    ["Red Desert Central"] = "rbxassetid://12175627526",
    ["The Square"] = "rbxassetid://12175625422",
    ["The Square (Full)"] = "rbxassetid://12175625422",
    ["Broken Arrow"] = "rbxassetid://12314665640",
    ["3Fort"] = "rbxassetid://12314666991",
    ["[BASEPLATE]"] = "rbxassetid://12314691309",
    ["Production Line"] = "rbxassetid://12824968885",
    ["The Moon"] = "rbxassetid://13976089288",
    ["Nuclear Winter"] = "rbxassetid://13976088923",
    ["Middle East"] = "rbxassetid://15159395384",
    Sinai = "rbxassetid://15234638432",
    ["Arctic Base"] = "rbxassetid://16287247078",
    ["Point Alpha"] = "rbxassetid://87303280338003",
    ["Point Beta"] = "rbxassetid://87303280338003",
    Garage = "rbxassetid://90646110726440",
    ["Advance to Middle East"] = "rbxassetid://91882346629509",
    ["Business District"] = "rbxassetid://88549601100566",
    Jungle = "rbxassetid://87057858692748",
    TEST_MAP = "rbxassetid://12314691309",
    TEST_MAP1 = "rbxassetid://12314691309",
}
local u67 = {
    Battle = "rbxassetid://109582762456142",
    ["Capture The Flag"] = "rbxassetid://109737878192169",
    Domination = "rbxassetid://81300807682061",
    ["Kill Confirmed"] = "rbxassetid://83629524352143",
    ["King Of The Hill"] = "rbxassetid://133831373844238",
    MVP = "rbxassetid://110924479839131",
    Skirmish = "rbxassetid://71620332226738",
    ["Team Deathmatch"] = "rbxassetid://77185535696606",
}

v1.OnClientEvent:Connect(function(a1, a2, a3, a4, ...)
    -- Line: 56
    -- upvalues: u38 (ref), u39 (ref), Value (val), u40 (val), u67 (val), RemoteFunction (val), Parent (val)
    local v1, v2, v3
    local v4 = {...}

    if a1 == "vote" then
        local v5

        if a2 ~= "mode" then
            return
        end

        for k14, i11 in pairs(u38) do
            i11:Disconnect()
        end

        u39 = nil
        u38 = {}
        Value.map.ImageLabel.Image = u40[v4[1]] or ""
        Value.map.info.vote.Text = v4[1]

        for k15, i12 in pairs(Value:GetChildren()) do
            if tonumber(i12.Name) then
                i12.UIStroke.Enabled = false
            end
        end

        for k16, i13 in pairs(a3) do
            if Value:FindFirstChild(k16) then
                v5 = Value:FindFirstChild(k16)
                v5.opt.Value = i13
                v5.info.vote.Text = i13
                v5.info.Folder.ImageLabel.vote.Text = "0"
                v5.progress.Size = UDim2.new(0, 0, 1, 0)
                v5.button.img.Image = u67[i13] or ""
                v1 = v5.button.MouseButton1Click:Connect(function()
                    -- Line: 89
                    -- upvalues: RemoteFunction (upval), i13 (val), u39 (upval), Value (upval)
                    local v1 = RemoteFunction:InvokeServer("vote", "mode", i13)

                    for k, v in pairs(Value:GetChildren()) do
                        if tonumber(v.Name) then
                            if v.opt.Value ~= i13 then
                                v.UIStroke.Enabled = false
                            else
                                v.UIStroke.Enabled = v1
                            end
                        end
                    end
                end)

                table.insert(u38, v1)
            end
        end

        for k17, i14 in pairs(Parent:GetChildren()) do
            i14.Visible = true
        end

        return
    end

    if a1 ~= "stopvoting" then
        if a1 == "updatevotes" and a2 == "mode" and a3 then
            v3 = 0

            for k9, i6 in pairs(v4) do
                for k10, i7 in pairs(i6) do
                    v3 = v3 + 1
                end
            end

            for k11, i8 in pairs(a3) do
                if Value:FindFirstChild(k11) then
                    v1 = Value:FindFirstChild(k11)
                    v1.opt.Value = i8
                    v1.info.vote.Text = i8
                    v2 = 0

                    for k12, i9 in pairs(v4) do
                        for k13, i10 in pairs(i9) do
                            if i10 == i8 then
                                v2 = v2 + 1
                            end
                        end
                    end

                    v1.info.Folder.ImageLabel.vote.Text = v2
                    v1.progress.Size = UDim2.new(v2 / v3, 0, 1, 0)
                end
            end
        end

        return
    end

    if a2 ~= "mode" and a2 ~= true then
        if a1 == "updatevotes" and a2 == "mode" and a3 then
            v3 = 0

            for k, v in pairs(v4) do
                for k2, i in pairs(v) do
                    v3 = v3 + 1
                end
            end

            for k3, j in pairs(a3) do
                if Value:FindFirstChild(k3) then
                    v1 = Value:FindFirstChild(k3)
                    v1.opt.Value = j
                    v1.info.vote.Text = j
                    v2 = 0

                    for k4, k5 in pairs(v4) do
                        for k6, n in pairs(k5) do
                            if n == j then
                                v2 = v2 + 1
                            end
                        end
                    end

                    v1.info.Folder.ImageLabel.vote.Text = v2
                    v1.progress.Size = UDim2.new(v2 / v3, 0, 1, 0)
                end
            end
        end

        return
    end

    for k7, m in pairs(Parent:GetChildren()) do
        m.Visible = false
    end

    for k8, i5 in pairs(u38) do
        i5:Disconnect()
    end
end)