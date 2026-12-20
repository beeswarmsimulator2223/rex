-- Script path: game:GetService("ReplicatedStorage").Notification
-- Decompile time: 22.70 ms

local u0 = {grace_period = 1, max_notifications = 5, normal_display_time = 3, priority_display_time = 10}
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
u0.active_timers = {}
u0.recently_despawned = {}
u0.create_tween = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
u0.normal_tween_i = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
u0.priority_tween_i = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

function sort(a1) -- Line: 36; upvalues: u0 (val)
    for k, v in pairs(u0.notifications) do
        if v and v.Parent then
            v.Parent = u0.temp
        end
    end

    table.sort(
        u0.notifications,
        function(a1, a2) -- Line: 43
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

function add() -- Line: 56; upvalues: u0 (val)
    local v1 = "1"
    local v2 = #u0.priority - 1

    for i = 1, v2 do
        v1 = v1 .. "0"
    end

    return (tonumber(v1))
end

function get_original_text(a1) -- Line: 66
    return a1:GetAttribute("OriginalText") or a1.Text
end

function update_notif_text(a1, a2) -- Line: 71
    local Attribute = a1:GetAttribute("OriginalText")

    if a2 > 1 then
        a1.Text = ("x%* %*"):format(a2, Attribute)
        return
    end

    a1.Text = Attribute
end

function is_in_grace_period(a1) -- Line: 80; upvalues: u0 (val)
    local v1 = os.clock()

    if u0.recently_despawned[a1] and v1 < u0.recently_despawned[a1] then
        return true
    end

    if u0.recently_despawned[a1] then
        u0.recently_despawned[a1] = nil
    end

    return false
end

function add_to_grace_period(a1) -- Line: 92; upvalues: u0 (val)
    u0.recently_despawned[a1] = os.clock() + u0.grace_period
end

function find_duplicate(a1) -- Line: 96; upvalues: u0 (val)
    for k, v in pairs(u0.notifications) do
        if v and v.Parent and not v:GetAttribute("Fading") and get_original_text(v) == a1 then
            return v
        end
    end

    return nil
end

function despawn_notification(a1, a2, a3, a4, a5) -- Line: 108; upvalues: u0 (val)
    a1:SetAttribute("Fading", true)

    local v1 = u0.services.tweenservice:Create(
        a1,
        a3,
        {TextTransparency = 1, TextStrokeTransparency = 1, Size = UDim2.new(1, 0, 0, 0)}
    )

    if a4 then
        u0.services.tweenservice:Create(
            a4,
            v1.TweenInfo,
            {Thickness = 0, Transparency = 1}
        ):Play()
    end

    v1:Play()
    u0.services.debris:AddItem(a1, v1.TweenInfo.Time)
    task.wait(v1.TweenInfo.Time)

    v1 = get_original_text(a1)

    if not a1:GetAttribute("Persistent") then
        add_to_grace_period(v1)
    end

    if table.find(u0.notifications, a1) then
        table.remove(u0.notifications, table.find(u0.notifications, a1))
        sort(a2)
    end

    if a5 and table.find(u0.priority, a1) then
        table.remove(u0.priority, table.find(u0.priority, a1))
    end

    u0.active_timers[a1] = nil
end

function handle_notif(a1, a2, a3, a4, a5) -- Line: 139; upvalues: u0 (val)
    if a1 and a2 then
        local Text, active_timers_2, active_timers_3, spawn_3, spawn_4, v1, v2, v3
        local u7 = find_duplicate(a2.Text)

        if u7 then
            local priority_display_time, priority_tween_i

            if u7:GetAttribute("Persistent") then
                a2:Destroy()
                return
            end

            v3 = (u7:GetAttribute("Count") or 1) + 1
            u7:SetAttribute("Count", v3)
            update_notif_text(u7, v3)

            if u0.active_timers[u7] then
                task.cancel(u0.active_timers[u7])
            end

            local u44 = u7:GetAttribute("Priority") ~= 0

            if not u44 then
                priority_display_time = u0.normal_display_time
            else
                priority_display_time = u0.priority_display_time

                if not priority_display_time then
                    priority_display_time = u0.normal_display_time
                end
            end

            if not u44 then
                priority_tween_i = u0.normal_tween_i
            else
                priority_tween_i = u0.priority_tween_i

                if not priority_tween_i then
                    priority_tween_i = u0.normal_tween_i
                end
            end

            local UIStroke = u7:FindFirstChildOfClass("UIStroke")
            u0.active_timers[u7] = (task.spawn(function()
                -- Line: 166
                -- upvalues: priority_display_time (val), u7 (val), a1 (val), priority_tween_i (val), UIStroke (val)
                -- upvalues: u44 (val)
                task.wait(priority_display_time)
                despawn_notification(u7, a1, priority_tween_i, UIStroke, u44)
            end))

            a2:Destroy()

            return
        end

        local v4 = is_in_grace_period(a2.Text)
        v3 = #u0.notifications

        if not (v3 < u0.max_notifications) then
            if a3 then
                v3 = #u0.priority

                if v3 < u0.max_notifications then
                    if table.find(u0.overflow, a2) then
                        table.remove(u0.overflow, table.find(u0.overflow, a2))
                    end

                    if not table.find(u0.notifications, a2) then
                        if not pcall(function() -- Line: 183; upvalues: a2 (ref), a1 (val)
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

                        Text = a2.Text
                        a2:SetAttribute("OriginalText", Text)
                        a2:SetAttribute("Count", if not v4 then 1 else 2)
                        update_notif_text(a2, v3)
                        a2:SetAttribute("Fading", false)

                        v2 = a5 == true
                        a2:SetAttribute("Persistent", v2)

                        if v4 then
                            u0.recently_despawned[a2.Text] = nil
                        end

                        v1 = a2
                        table.insert(u0.notifications, v1)

                        if not a3 then
                            if not a3 then
                                a2:SetAttribute("Priority", 0)

                                a2.Name = "Notif"

                                if not a5 then
                                    active_timers_3 = u0.active_timers
                                    spawn_4 = task.spawn
                                    active_timers_3[a2] = (spawn_4(function()
                                        -- Line: 232
                                        -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                                        task.wait(u0.normal_display_time)
                                        despawn_notification(a2, a1, u0.normal_tween_i, a4, false)
                                    end))
                                end
                            end
                        elseif #u0.priority < u0.max_notifications then
                            v3 = math.max(#u0.priority, 1)
                            a2:SetAttribute("Priority", v3)

                            a2.Name = ("%*Notif"):format(v3)
                            v1 = a2

                            table.insert(u0.priority, v1)

                            if not a5 then
                                active_timers_2 = u0.active_timers
                                spawn_3 = task.spawn
                                active_timers_2[a2] = (spawn_3(function()
                                    -- Line: 222
                                    -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                                    task.wait(u0.priority_display_time)
                                    despawn_notification(a2, a1, u0.priority_tween_i, a4, true)
                                end))
                            end
                        elseif not a3 then
                            a2:SetAttribute("Priority", 0)

                            a2.Name = "Notif"

                            if not a5 then
                                active_timers_3 = u0.active_timers
                                spawn_4 = task.spawn
                                active_timers_3[a2] = (spawn_4(function()
                                    -- Line: 232
                                    -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                                    task.wait(u0.normal_display_time)
                                    despawn_notification(a2, a1, u0.normal_tween_i, a4, false)
                                end))
                            end
                        end
                    end

                    sort(a1)

                    return
                end
            end

            if not table.find(u0.overflow, a2) then
                local v5 = a2
                table.insert(u0.overflow, v5)

                task.spawn(function()
                    -- Line: 244
                    -- upvalues: u0 (upval), a1 (val), a2 (ref), a3 (val), a4 (val), a5 (val)
                    repeat
                        task.wait(0.25)
                    until #u0.notifications < u0.max_notifications

                    handle_notif(a1, a2, a3, a4, a5)
                end)
            end

            return
        end

        if table.find(u0.overflow, a2) then
            table.remove(u0.overflow, table.find(u0.overflow, a2))
        end

        if not table.find(u0.notifications, a2) then
            if not pcall(function() -- Line: 183; upvalues: a2 (ref), a1 (val)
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

            Text = a2.Text
            a2:SetAttribute("OriginalText", Text)
            a2:SetAttribute("Count", if not v4 then 1 else 2)
            update_notif_text(a2, v3)
            a2:SetAttribute("Fading", false)

            v2 = a5 == true
            a2:SetAttribute("Persistent", v2)

            if v4 then
                u0.recently_despawned[a2.Text] = nil
            end

            v1 = a2
            table.insert(u0.notifications, v1)

            if not a3 then
                if not a3 then
                    a2:SetAttribute("Priority", 0)

                    a2.Name = "Notif"

                    if not a5 then
                        active_timers_3 = u0.active_timers
                        spawn_4 = task.spawn
                        active_timers_3[a2] = (spawn_4(function()
                            -- Line: 232
                            -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                            task.wait(u0.normal_display_time)
                            despawn_notification(a2, a1, u0.normal_tween_i, a4, false)
                        end))
                    end
                end
            elseif #u0.priority < u0.max_notifications then
                v3 = math.max(#u0.priority, 1)
                a2:SetAttribute("Priority", v3)

                a2.Name = ("%*Notif"):format(v3)
                v1 = a2

                table.insert(u0.priority, v1)

                if not a5 then
                    active_timers_2 = u0.active_timers
                    spawn_3 = task.spawn
                    active_timers_2[a2] = (spawn_3(function()
                        -- Line: 222
                        -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                        task.wait(u0.priority_display_time)
                        despawn_notification(a2, a1, u0.priority_tween_i, a4, true)
                    end))
                end
            elseif not a3 then
                a2:SetAttribute("Priority", 0)

                a2.Name = "Notif"

                if not a5 then
                    active_timers_3 = u0.active_timers
                    spawn_4 = task.spawn
                    active_timers_3[a2] = (spawn_4(function()
                        -- Line: 232
                        -- upvalues: u0 (upval), a2 (ref), a1 (val), a4 (val)
                        task.wait(u0.normal_display_time)
                        despawn_notification(a2, a1, u0.normal_tween_i, a4, false)
                    end))
                end
            end
        end

        sort(a1)
    end
end

function u0.SetTemplate(a1) -- Line: 253; upvalues: u0 (val)
    u0.template = a1
end

local function create_notif(a1, a2, a3, a4, a5) -- Line: 257; upvalues: u0 (val)
    assert(u0.template, (("No template provided! (%*)"):format(script.Name)))

    local v1 = u0.template:Clone()
    v1.Text = a2
    local UIStroke = v1:FindFirstChildOfClass("UIStroke")
    local _pairs = pairs

    for k, v in _pairs(a4 or u0.default_properties) do
        v1[k] = v
    end

    handle_notif(a1, v1, a3, UIStroke, a5)

    return v1
end

function u0.New(a1, a2, a3, a4) -- Line: 274; upvalues: create_notif (val)
    return (create_notif(a1, a2, a3, a4, false))
end

function u0.NewPersistent(a1, a2, a3, a4) -- Line: 278; upvalues: create_notif (val)
    return (create_notif(a1, a2, a3, a4, true))
end

function u0.Dismiss(a1) -- Line: 282; upvalues: u0 (val)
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
        if u0.active_timers[a1] then
            task.cancel(u0.active_timers[a1])

            u0.active_timers[a1] = nil
        end

        local v2 = (a1:GetAttribute("Priority") or 0) ~= 0
        task.spawn(despawn_notification, a1, Parent, v2 and u0.priority_tween_i or u0.normal_tween_i, a1:FindFirstChildOfClass("UIStroke"), v2)
    end
end

function u0.Clear() -- Line: 312; upvalues: u0 (val)
    for k, v in pairs(u0.active_timers) do
        task.cancel(v)
    end

    u0.active_timers = {}
    u0.recently_despawned = {}

    for k2, i in pairs(u0.overflow) do
        i:Destroy()
        table.remove(u0.overflow, k2)
    end

    for k3, j in pairs(u0.notifications) do
        j:Destroy()
        table.remove(u0.notifications, k3)
    end

    for k4, k5 in pairs(u0.priority) do
        k5:Destroy()
        table.remove(u0.priority, k4)
    end

    u0.overflow = {}
    u0.notifications = {}
    u0.priority = {}
end

return u0