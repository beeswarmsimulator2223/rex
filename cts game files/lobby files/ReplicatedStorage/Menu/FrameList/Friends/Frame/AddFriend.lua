-- Script path: game:GetService("ReplicatedStorage").Menu.FrameList.Friends.Frame.AddFriend
-- Decompile time: 6.74 ms

local Players = game:GetService("Players")
local UserService = game:GetService("UserService")

local function matchstring(a1) -- Line: 4
    local _next = next
    local Children, Children_2 = script.Parent:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("Frame") then
            if not string.match(string.lower(v:GetAttribute("search")), string.lower(a1)) then
                v.Visible = false
            else
                v.Visible = true
            end
        end
    end
end

script.Parent.Parent.TextBox.Changed:Connect(function(...) -- Line: 16; upvalues: matchstring (val)
    if (...) == "Text" then
        matchstring(script.Parent.Parent.TextBox.Text)
    end
end)

local u20 = {}

function getUsernameFromUserId(a1) -- Line: 23; upvalues: u20 (val), UserService (val)
    if u20[a1] then
        return u20[a1]
    end

    local success, err = pcall(function() -- Line: 27; upvalues: UserService (upval), a1 (val)
        return UserService:GetUserInfosByUserIdsAsync({(tonumber(a1))})
    end)

    if not success then
        print("error")
        return
    end

    for i, v in ipairs(err) do
        u20[a1] = {v.Username, v.DisplayName}
        return u20[a1]
    end
end

game.ReplicatedStorage.PlrMemory.OnClientEvent:Connect(function(a1)
    -- Line: 40
    -- upvalues: matchstring (val), Players (val)
    local HeadShot, ImageLabel, Size150x150, UIGradient, UIGradient_2, UIGradient_3, _shared, new, v1, v2, v3
    local v4 = {}
    shared.friendslistCtr = 0

    matchstring(script.Parent.Parent.TextBox.Text)

    local _next = next
    local Children, Children_2 = script.Parent:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("Frame") then
            v:Destroy()
        end
    end

    local _next_2 = next
    local v5 = nil

    for k2, i in _next_2, a1, v5 do
        if Players.LocalPlayer:IsFriendsWith((tonumber(k2)))
            and k2 ~= game.Players.LocalPlayer.UserId then
            _shared = shared
            _shared.friendslistCtr = _shared.friendslistCtr + 1

            if not script.Parent:FindFirstChild(k2) then
                v2 = getUsernameFromUserId(k2)
                v3 = game.ReplicatedStorage.NameFrame:Clone()
                v3.Parent = script.Parent

                v3:SetAttribute("search", "@" .. v2[1] .. "%%%" .. v2[2])

                v3.TextLabelName.Text = "@" .. v2[1]
                v3.TextLabelDisplayName.Text = v2[2]
                v3.Name = k2
                ImageLabel = v3.ImageLabel
                HeadShot = Enum.ThumbnailType.HeadShot
                Size150x150 = Enum.ThumbnailSize.Size150x150
                ImageLabel.Image = Players:GetUserThumbnailAsync(k2, HeadShot, Size150x150)

                table.insert(v4, v3)
            end

            if i == "In Garage" then
                UIGradient = (script.Parent:FindFirstChild((tostring(k2)))):FindFirstChild("UIGradient")
                UIGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(119, 190, 255)),
                    (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
                })
            elseif i ~= "In Queue" then
                UIGradient_3 = (script.Parent:FindFirstChild((tostring(k2)))):FindFirstChild("UIGradient")
                UIGradient_3.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(98, 177, 80)),
                    (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
                })
            else
                UIGradient_2 = (script.Parent:FindFirstChild((tostring(k2)))):FindFirstChild("UIGradient")
                UIGradient_2.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 168, 61)),
                    (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
                })
            end
        end
    end

    for k3, j in next, v4 do
        new = UDim2.new
        v1 = 1 / shared.friendslistCtr
        j.Size = new(1, 0, v1, 0)
    end

    script.Parent.Size = UDim2.new(2, 0, shared.friendslistCtr, 0)
end)