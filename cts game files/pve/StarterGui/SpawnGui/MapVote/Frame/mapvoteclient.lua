-- Script path: game:GetService("StarterGui").SpawnGui.mapvote.Frame.mapvoteclient
-- Decompile time: 4.35 ms

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v1 = Shared:WaitForChild("RemoteEvent")
local RemoteFunction = Shared:WaitForChild("RemoteFunction")
local Parent = script.Parent.Parent
local Value = (script:WaitForChild("list")).Value
local u28 = {}
local u29 = nil
local u30 = {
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

v1.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: u28 (ref), u29 (ref), Value (val), u30 (val), RemoteFunction (val), Parent (val)
    local v1, v2

    if a1 ~= "vote" then
        if a1 == "stopvoting" then
            if a2 == "map" then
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

    if a2 ~= "map" then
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
                -- Line: 65
                -- upvalues: RemoteFunction (upval), i5 (val), u29 (upval), Value (upval)
                local v1 = RemoteFunction:InvokeServer("vote", "map", i5)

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