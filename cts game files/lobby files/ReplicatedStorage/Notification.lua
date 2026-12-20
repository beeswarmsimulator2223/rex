-- Script path: game:GetService("ReplicatedStorage").Notification
-- Decompile time: 126.34 ms

local u0 = {max_notifications = 5, normal_display_time = 3, priority_display_time = 10}
u0.template = script:WaitForChild("Template")
u0.temp = script:WaitForChild("temp")
u0.default_properties = {TextColor3 = Color3.fromRGB(255, 255, 255), TextScaled = true, TextTransparency = 0}
u0.services = {
    debris = game:GetService("Debris"),
    players = game:GetService("Players"),
    tweenservice = game:GetService("TweenService"),
}
u0.priority = {}
u0.notifications = {}
u0.overflow = {}
u0.create_tween = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
u0.normal_tween_i = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
u0.priority_tween_i = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

function sort(a1) -- Line: 31; upvalues: u0 (val)
    for k, v in pairs(u0.notifications) do
        if v and v.Parent then
            v.Parent = u0.temp
        end
    end

    table.sort(
        u0.notifications,
        function(a1, a2) -- Line: 38
            if a1 and a2 and a1:GetAttribute("Priority") and a2:GetAttribute("Priority") then
                return (a1:GetAttribute("Priority")) < a2:GetAttribute("Priority")
            end
        end
    )

    for k2, i in pairs(u0.notifications) do
        if i and i.Parent then
            i.Parent = a1
        end
    end
end

function add() -- Line: 51; upvalues: u0 (val)
    local v1 = "1"
    local v2 = #u0.priority - 1

    for i = 1, v2 do
        v1 = v1 .. "0"
    end

    return (tonumber(v1))
end

function handle_notif(a1, a2, a3, a4, a5, a6) -- Line: 61; upvalues: u0 (val)
    if a1 and a2 then
        local v1
        local v2 = #u0.notifications

        if not (v2 < u0.max_notifications) then
            if a3 then
                v2 = #u0.priority

                if v2 < u0.max_notifications then
                    if table.find(u0.overflow, a2) then
                        table.remove(u0.overflow, table.find(u0.overflow, a2))
                    end

                    if not table.find(u0.notifications, a2) then
                        if not pcall(function() -- Line: 69; upvalues: a2 (ref), a1 (val)
                            a2.Parent = a1
                        end) then
                            if a2 then
                                a2:Destroy()

                                a2 = nil
                            end

                            return
                        end

                        a2.Visible = true
                        v1 = a2

                        u0.services.tweenservice:Create(
                            v1,
                            u0.create_tween,
                            {Size = UDim2.new(1, 0, 0, 20)}
                        ):Play()

                        v1 = a2
                        table.insert(u0.notifications, v1)

                        if not a3 then
                            if not a3 then
                                a2:SetAttribute("Priority", 0)

                                a2.Name = "Notif"

                                if not a6 then
                                    task.spawn(function()
                                        -- Line: 123
                                        -- upvalues: u0 (upval), a2 (ref), a4 (val), a1 (val)
                                        task.wait(u0.normal_display_time)

                                        local v1 = u0.services.tweenservice:Create(
                                            a2,
                                            u0.normal_tween_i,
                                            {
                                                TextTransparency = 1,
                                                TextStrokeTransparency = 1,
                                                Size = UDim2.new(1, 0, 0, 0),
                                            }
                                        )
                                        u0.services.tweenservice:Create(
                                            a4,
                                            v1.TweenInfo,
                                            {Thickness = 0, Transparency = 1}
                                        ):Play()

                                        v1:Play()
                                        u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                                        task.wait(v1.TweenInfo.Time)

                                        if table.find(u0.notifications, a2) then
                                            table.remove(u0.notifications, table.find(u0.notifications, a2))
                                            sort(a1)
                                        end
                                    end)
                                end
                            end
                        elseif #u0.priority < u0.max_notifications then
                            v2 = math.max(#u0.priority, 1)
                            a2:SetAttribute("Priority", v2)

                            a2.Name = ("%*Notif"):format(v2)
                            v1 = a2

                            table.insert(u0.priority, v1)

                            if not a6 then
                                task.spawn(function()
                                    -- Line: 96
                                    -- upvalues: a5 (val), u0 (upval), a2 (ref), a4 (val), a1 (val)
                                    task.wait(a5 or u0.priority_display_time)

                                    local v1 = u0.services.tweenservice:Create(
                                        a2,
                                        u0.priority_tween_i,
                                        {
                                            TextTransparency = 1,
                                            TextStrokeTransparency = 1,
                                            Size = UDim2.new(1, 0, 0, 0),
                                        }
                                    )
                                    u0.services.tweenservice:Create(
                                        a4,
                                        v1.TweenInfo,
                                        {Thickness = 0, Transparency = 1}
                                    ):Play()

                                    v1:Play()
                                    u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                                    task.wait(v1.TweenInfo.Time)

                                    if table.find(u0.notifications, a2) then
                                        table.remove(u0.notifications, table.find(u0.notifications, a2))
                                        sort(a1)
                                    end

                                    if table.find(u0.priority, a2) then
                                        table.remove(u0.priority, table.find(u0.priority, a2))
                                    end
                                end)
                            end
                        elseif not a3 then
                            a2:SetAttribute("Priority", 0)

                            a2.Name = "Notif"

                            if not a6 then
                                task.spawn(function() -- Line: 123; upvalues: u0 (upval), a2 (ref), a4 (val), a1 (val)
                                    task.wait(u0.normal_display_time)

                                    local v1 = u0.services.tweenservice:Create(
                                        a2,
                                        u0.normal_tween_i,
                                        {
                                            TextTransparency = 1,
                                            TextStrokeTransparency = 1,
                                            Size = UDim2.new(1, 0, 0, 0),
                                        }
                                    )
                                    u0.services.tweenservice:Create(
                                        a4,
                                        v1.TweenInfo,
                                        {Thickness = 0, Transparency = 1}
                                    ):Play()

                                    v1:Play()
                                    u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                                    task.wait(v1.TweenInfo.Time)

                                    if table.find(u0.notifications, a2) then
                                        table.remove(u0.notifications, table.find(u0.notifications, a2))
                                        sort(a1)
                                    end
                                end)
                            end
                        end
                    end

                    sort(a1)

                    return
                end
            end

            if not table.find(u0.overflow, a2) then
                local v3 = a2
                table.insert(u0.overflow, v3)

                task.spawn(function()
                    -- Line: 148
                    -- upvalues: u0 (upval), a1 (val), a2 (ref), a3 (val), a4 (val), a5 (val), a6 (val)
                    repeat
                        task.wait(0.25)
                    until #u0.notifications < u0.max_notifications

                    handle_notif(a1, a2, a3, a4, a5, a6)
                end)
            end

            return
        end

        if table.find(u0.overflow, a2) then
            table.remove(u0.overflow, table.find(u0.overflow, a2))
        end

        if not table.find(u0.notifications, a2) then
            if not pcall(function() -- Line: 69; upvalues: a2 (ref), a1 (val)
                a2.Parent = a1
            end) then
                if a2 then
                    a2:Destroy()

                    a2 = nil
                end

                return
            end

            a2.Visible = true
            v1 = a2

            u0.services.tweenservice:Create(
                v1,
                u0.create_tween,
                {Size = UDim2.new(1, 0, 0, 20)}
            ):Play()

            v1 = a2
            table.insert(u0.notifications, v1)

            if not a3 then
                if not a3 then
                    a2:SetAttribute("Priority", 0)

                    a2.Name = "Notif"

                    if not a6 then
                        task.spawn(function() -- Line: 123; upvalues: u0 (upval), a2 (ref), a4 (val), a1 (val)
                            task.wait(u0.normal_display_time)

                            local v1 = u0.services.tweenservice:Create(
                                a2,
                                u0.normal_tween_i,
                                {
                                    TextTransparency = 1,
                                    TextStrokeTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            )
                            u0.services.tweenservice:Create(
                                a4,
                                v1.TweenInfo,
                                {Thickness = 0, Transparency = 1}
                            ):Play()

                            v1:Play()
                            u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                            task.wait(v1.TweenInfo.Time)

                            if table.find(u0.notifications, a2) then
                                table.remove(u0.notifications, table.find(u0.notifications, a2))
                                sort(a1)
                            end
                        end)
                    end
                end
            elseif #u0.priority < u0.max_notifications then
                v2 = math.max(#u0.priority, 1)
                a2:SetAttribute("Priority", v2)

                a2.Name = ("%*Notif"):format(v2)
                v1 = a2

                table.insert(u0.priority, v1)

                if not a6 then
                    task.spawn(function() -- Line: 96; upvalues: a5 (val), u0 (upval), a2 (ref), a4 (val), a1 (val)
                        task.wait(a5 or u0.priority_display_time)

                        local v1 = u0.services.tweenservice:Create(
                            a2,
                            u0.priority_tween_i,
                            {
                                TextTransparency = 1,
                                TextStrokeTransparency = 1,
                                Size = UDim2.new(1, 0, 0, 0),
                            }
                        )
                        u0.services.tweenservice:Create(
                            a4,
                            v1.TweenInfo,
                            {Thickness = 0, Transparency = 1}
                        ):Play()

                        v1:Play()
                        u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                        task.wait(v1.TweenInfo.Time)

                        if table.find(u0.notifications, a2) then
                            table.remove(u0.notifications, table.find(u0.notifications, a2))
                            sort(a1)
                        end

                        if table.find(u0.priority, a2) then
                            table.remove(u0.priority, table.find(u0.priority, a2))
                        end
                    end)
                end
            elseif not a3 then
                a2:SetAttribute("Priority", 0)

                a2.Name = "Notif"

                if not a6 then
                    task.spawn(function() -- Line: 123; upvalues: u0 (upval), a2 (ref), a4 (val), a1 (val)
                        task.wait(u0.normal_display_time)

                        local v1 = u0.services.tweenservice:Create(
                            a2,
                            u0.normal_tween_i,
                            {
                                TextTransparency = 1,
                                TextStrokeTransparency = 1,
                                Size = UDim2.new(1, 0, 0, 0),
                            }
                        )
                        u0.services.tweenservice:Create(
                            a4,
                            v1.TweenInfo,
                            {Thickness = 0, Transparency = 1}
                        ):Play()

                        v1:Play()
                        u0.services.debris:AddItem(a2, v1.TweenInfo.Time)
                        task.wait(v1.TweenInfo.Time)

                        if table.find(u0.notifications, a2) then
                            table.remove(u0.notifications, table.find(u0.notifications, a2))
                            sort(a1)
                        end
                    end)
                end
            end
        end

        sort(a1)
    end
end

function u0.SetTemplate(a1) -- Line: 157; upvalues: u0 (val)
    u0.template = a1
end

local function create_notif(a1, a2, a3, a4, a5, a6) -- Line: 161; upvalues: u0 (val)
    assert(u0.template, (("No template provided! (%*)"):format(script.Name)))

    local v1 = u0.template:Clone()
    v1.Text = a2
    local UIStroke = v1:FindFirstChildOfClass("UIStroke")
    local _pairs = pairs

    for k, v in _pairs(a4 or u0.default_properties) do
        v1[k] = v
    end

    handle_notif(a1, v1, a3, UIStroke, a5, a6)

    return v1
end

function u0.New(a1, a2, a3, a4, a5) -- Line: 178; upvalues: create_notif (val)
    return (create_notif(a1, a2, a3, a4, a5, false))
end

function u0.NewPersistent(a1, a2, a3, a4) -- Line: 182; upvalues: create_notif (val)
    return (create_notif(a1, a2, a3, a4, nil, true))
end

function u0.Dismiss(a1) -- Line: 186; upvalues: u0 (val)
    if not a1 then
        return
    end

    local v1 = table.find(u0.overflow, a1)

    if v1 then
        table.remove(u0.overflow, v1)
        a1:Destroy()

        return
    end

    local Parent = a1.Parent

    if Parent and not a1:GetAttribute("Fading") then
        a1:SetAttribute("Fading", true)

        local u30 = table.find(u0.priority, a1) ~= nil
        local UIStroke = a1:FindFirstChildOfClass("UIStroke")

        task.spawn(function() -- Line: 204; upvalues: u0 (upval), a1 (val), u30 (val), UIStroke (val), Parent (val)
            local v1 = u0.services.tweenservice:Create(
                a1,
                u30 and u0.priority_tween_i or u0.normal_tween_i,
                {
                    TextTransparency = 1,
                    TextStrokeTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                }
            )

            if UIStroke then
                u0.services.tweenservice:Create(
                    UIStroke,
                    v1.TweenInfo,
                    {Thickness = 0, Transparency = 1}
                ):Play()
            end

            v1:Play()
            u0.services.debris:AddItem(a1, v1.TweenInfo.Time)
            task.wait(v1.TweenInfo.Time)

            if table.find(u0.notifications, a1) then
                table.remove(u0.notifications, table.find(u0.notifications, a1))
                sort(Parent)
            end

            if table.find(u0.priority, a1) then
                table.remove(u0.priority, table.find(u0.priority, a1))
            end
        end)
    end
end

function u0.Clear() -- Line: 227; upvalues: u0 (val)
    for k, v in pairs(u0.overflow) do
        v:Destroy()
        table.remove(u0.overflow, k)
    end

    for k2, i in pairs(u0.notifications) do
        i:Destroy()
        table.remove(u0.notifications, k2)
    end

    for k3, j in pairs(u0.priority) do
        j:Destroy()
        table.remove(u0.priority, k3)
    end

    u0.overflow = {}
    u0.notifications = {}
    u0.priority = {}
end

return u0