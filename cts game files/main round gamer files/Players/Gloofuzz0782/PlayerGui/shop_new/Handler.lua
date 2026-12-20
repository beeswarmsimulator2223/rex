-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame["for"].Recipient.Handler
-- Decompile time: 5.28 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("RunService")
game:GetService("TweenService")

local CollectionService = game:GetService("CollectionService")
local UserService = game:GetService("UserService")
local PlayerGui = Players.LocalPlayer.PlayerGui
local Parent = script.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local lbl = Parent_2:WaitForChild("lbl")
local u46 = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local u59 = ReplicatedStorage:WaitForChild("plrcheck")

task.delay(
    3,
    function() -- Line: 21; upvalues: CollectionService (val), u46 (val), Notifications (val)
        for k, v in pairs(CollectionService:GetTagged("gift_warn")) do
            task.spawn(function() -- Line: 23; upvalues: v (val), u46 (upval), Notifications (upval)
                v.MouseButton1Click:Connect(function() -- Line: 24; upvalues: u46 (upval), Notifications (upval)
                    if _G.gifting then
                        u46.New(
                            Notifications,
                            ("This purchase will be gifted to <font color='rgb(185, 255, 207)'><u>%*</u></font> instead of you!"):format(_G.gifting),
                            true,
                            {TextColor3 = Color3.fromRGB(126, 234, 165)}
                        )

                        u46.New(
                            Notifications,
                            "Please double check your gift recipient <u>before</u> making a purchase!",
                            true,
                            {TextColor3 = Color3.fromRGB(234, 85, 35)}
                        )
                    end
                end)
            end)
        end
    end
)

function clear() -- Line: 34; upvalues: Parent (val), lbl (val)
    Parent.Text = ""
    lbl.Text = "FOR: MYSELF"
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    _G.gifting = nil
end

function u59.OnClientInvoke(a1) -- Line: 45
    if not a1 then
        return
    end

    clear()
end

Parent.FocusLost:Connect(function()
    -- Line: 55
    -- upvalues: Parent (val), u59 (val), u46 (val), Notifications (val), UserService (val), lbl (val)
    Parent.Text = Parent.Text:gsub(" ", "")
    local Text = Parent.Text

    if Text ~= "" and not ((Text:len()) <= 3) then
        Parent.Text = "..."
        local u16 = nil
        local u17 = nil
        local u18 = nil

        if not pcall(function() -- Line: 71; upvalues: u16 (ref), u17 (ref), u18 (ref), u59 (upval), Text (val)
            local v1, v2, v3 = u59:InvokeServer(Text)
            u16 = v1
            u17 = v2
            u18 = v3
        end) then
            u46.New(
                Notifications,
                "Failed to check gift recipient entry! Try again later!",
                true,
                {TextColor3 = Color3.fromRGB(234, 85, 35)}
            )

            clear()

            return
        end

        if u16 then
            u46.New(
                Notifications,
                "Found user! Recipient <u>must rejoin Garage</u> to recieve the gift after purchase!",
                true,
                {TextColor3 = Color3.fromRGB(139, 234, 81)}
            )

            Parent.Text = Text
            local v1 = UserService:GetUserInfosByUserIdsAsync({u18})[1]
            lbl.Text = "FOR: " .. v1.Username .. " (@" .. v1.DisplayName .. ")"
            lbl.TextColor3 = Color3.fromRGB(146, 227, 144)
            _G.gifting = Text

            return
        end

        if u17 == 1 then
            u46.New(
                Notifications,
                "Failed to check gift recipient entry! Try again later!",
                true,
                {TextColor3 = Color3.fromRGB(234, 85, 35)}
            )

            clear()

            return
        end

        if u17 == 2 then
            u46.New(
                Notifications,
                "Invalid user!",
                true,
                {TextColor3 = Color3.fromRGB(234, 85, 35)}
            )

            clear()

            return
        end

        if u17 == 3 then
            u46.New(
                Notifications,
                "User has no data! Cannot gift this user!",
                true,
                {TextColor3 = Color3.fromRGB(234, 85, 35)}
            )

            clear()

            return
        end

        if u17 ~= 4 then
            return
        end

        u46.New(
            Notifications,
            "Cannot use this feature on yourself! Choose a different user!",
            true,
            {TextColor3 = Color3.fromRGB(234, 85, 35)}
        )

        clear()

        return
    end

    u59:InvokeServer(nil, true)
    clear()
end)