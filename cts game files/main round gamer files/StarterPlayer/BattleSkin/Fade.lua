-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BattleSkin.Fade
-- Decompile time: 39.08 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local v1 = {}
local u33 = nil
local LightMode = ReplicatedStorage:FindFirstChild("LightMode")

if LightMode and LightMode:IsA("ModuleScript") then
    local success, err = pcall(require, LightMode)

    if success and type(err) == "table" then
        u33 = err
    end
end

local u34 = {
    spawn = {
        prompt = true,
        picker = true,
        invite = true,
        viewnotif = true,
        vote = true,
    },
    SpawnGui = {loadouttooltip = true, loadoutopts = true, loadoutfocus = true, focus = true},
    mvp = {},
    GameGui = {newsettings = true, teamcf = true, vkf = true, vkf_backup = true},
    gameplay = {opts = true},
    Other = {
        prompt = true,
        warning = true,
        Binocs = true,
        UnibarLeftFrame = true,
        compass = true,
    },
    SSG = {},
    ViewPort = {},
    ViewPort2 = {},
    ownNotif = {},
    killcam = {},
    RepairGUIs = {},
}
local u47 = {GameGui = {leaderboard = "LeaderboardOpacity"}}
local u49 = {"ui-keys", "ui-keypart", "ui-keycap", "bar-tabshade"}
local u54 = {roundfill = true, focus = true}

local function level(a1) -- Line: 44; upvalues: Theme (val)
    local _shared = shared
    local v1 = _shared[a1 or Theme.opacityKey]

    if type(v1) ~= "number" then
        return Theme.opacity
    end

    return (math.clamp(v1, Theme.minOpacity, 1))
end

local function faded(a1, a2, a3) -- Line: 54; upvalues: Theme (val)
    if type(a1) == "number" and not (a1 >= 1) then
        if type(a3) ~= "number" or a3 <= 0 then
            a3 = 1
        end

        local v1 = 1 - a1
        local _shared = shared
        local v2 = _shared[a2 or Theme.opacityKey]

        return (math.clamp(1 - v1 * (if type(v2) == "number" then math.clamp(v2, Theme.minOpacity, 1) else Theme.opacity) / a3, 0, 1))
    end

    return a1
end

local function source(a1) -- Line: 64; upvalues: u33 (ref)
    if u33 then
        local success, err = pcall(u33.source, a1)

        if success and typeof(err) == "Color3" then
            return err
        end
    end

    return a1
end

local function dark(a1) -- Line: 74; upvalues: u33 (ref), Skin (val)
    local v1
    local BackgroundColor3 = a1.BackgroundColor3

    if not u33 then
        v1 = BackgroundColor3
    else
        local success, err = pcall(u33.source, BackgroundColor3)
        v1 = if not success then
            BackgroundColor3
        else
            if typeof(err) ~= "Color3" then BackgroundColor3 else err
    end

    return Skin.neutral(v1) and (Skin.brightness(v1)) < 0.3
end

local function alpha(a1, a2) -- Line: 79; upvalues: u33 (ref)
    if u33 and u33.alpha then
        local success, err = pcall(u33.alpha, a1, "BackgroundTransparency", a2)

        if success and type(err) == "number" then
            return err
        end
    end

    return a2
end

local function tagged(a1) -- Line: 89; upvalues: u49 (val)
    for i, j in u49 do
        if a1:HasTag(j) then
            return true
        end
    end

    return false
end

local function styled(a1, a2) -- Line: 98; upvalues: Skin (val)
    local success, err = pcall(a1.GetStyled, a1, a2)
    return success and not Skin.same(err, a1[a2])
end

local function pruned(a1, a2, a3) -- Line: 103; upvalues: u54 (val), u49 (val)
    local v1 = a1:IsA("ViewportFrame")

    if not v1 then
        if a1 == a2 then
            v1 = true

            if u54[a1.Name] ~= true then
                v1 = true

                if a1:GetAttribute("tone") ~= "skip" then
                    for i, j in u49 do
                        if a1:HasTag(j) then
                            v1 = true

                            if not v1 then
                                v1 = false

                                if a1.Parent == a2 then
                                    v1 = a3[a1.Name] == true
                                end
                            end

                            return v1
                        end
                    end

                    v1 = false

                    if not v1 then
                        v1 = false

                        if a1.Parent == a2 then
                            v1 = a3[a1.Name] == true
                        end
                    end
                end
            end
        else
            v1 = a1:IsA("LayerCollector")

            if not v1 then
                v1 = true

                if u54[a1.Name] ~= true then
                    v1 = true

                    if a1:GetAttribute("tone") ~= "skip" then
                        for k, n in u49 do
                            if a1:HasTag(n) then
                                v1 = true

                                if not v1 then
                                    v1 = false

                                    if a1.Parent == a2 then
                                        v1 = a3[a1.Name] == true
                                    end
                                end

                                return v1
                            end
                        end

                        v1 = false

                        if not v1 then
                            v1 = false

                            if a1.Parent == a2 then
                                v1 = a3[a1.Name] == true
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function blocked(a1, a2, a3) -- Line: 112; upvalues: pruned (val)
    local Parent = a1

    while Parent do
        if Parent == a2 then
            break
        end

        if pruned(Parent, a2, a3) then
            return true
        end

        Parent = Parent.Parent
    end

    return Parent ~= a2
end

local function keyOf(a1, a2) -- Line: 123; upvalues: u47 (val)
    local v1 = u47[a2.Name]

    if not v1 then
        return nil
    end

    local Parent = a1

    while Parent do
        if Parent.Parent == a2 then
            break
        end

        Parent = Parent.Parent
    end

    return Parent and v1[Parent.Name]
end

local function full(a1, a2) -- Line: 135
    local AbsoluteSize = a1.AbsoluteSize
    local AbsoluteSize_2 = a2.AbsoluteSize
    local v1 = false

    if 0 < AbsoluteSize_2.X then
        v1 = false

        if 0 < AbsoluteSize_2.Y then
            v1 = false
            local X = AbsoluteSize.X

            if AbsoluteSize_2.X * 0.9 <= X then
                local Y = AbsoluteSize.Y
                v1 = AbsoluteSize_2.Y * 0.9 <= Y
            end
        end
    end

    return v1
end

local function background(a1, a2, a3, a4) -- Line: 140; upvalues: Skin (val), u33 (ref), u47 (val), Theme (val)
    if not Skin.owned(a2, "BackgroundTransparency", a1) then
        local success, err = pcall(a2.GetStyled, a2, "BackgroundTransparency")

        if not success or Skin.same(err, a2.BackgroundTransparency) then
            local u26 = a4 or a2
            a1:map(
                a2,
                "BackgroundTransparency",
                function(a1_2)
                    -- Line: 145
                    -- upvalues: a4 (val), a1 (val), Skin (upval), a2 (val), u26 (val), u33 (upval), a3 (val)
                    -- upvalues: u47 (upval), Theme (upval)
                    local v1 = a1_2

                    if a4 then
                        v1 = a1:legacyOf(a4, "BackgroundTransparency")
                    end

                    if type(v1) == "number"
                        and not (v1 >= 1)
                        and not Skin.owned(a2, "BackgroundTransparency", a1) then
                        if u26.Parent then
                            local v2
                            local BackgroundColor3 = u26.BackgroundColor3

                            if not u33 then
                                v2 = BackgroundColor3
                            else
                                local success, err = pcall(u33.source, BackgroundColor3)
                                v2 = if not success then
                                    BackgroundColor3
                                else
                                    if typeof(err) ~= "Color3" then BackgroundColor3 else err
                            end

                            local v3 = Skin.neutral(v2) and (Skin.brightness(v2)) < 0.3

                            if v3 then
                                local AbsoluteSize = a2.AbsoluteSize
                                local AbsoluteSize_2 = a3.AbsoluteSize
                                v3 = false

                                if 0 < AbsoluteSize_2.X then
                                    v3 = false

                                    if 0 < AbsoluteSize_2.Y then
                                        v3 = false
                                        local X = AbsoluteSize.X

                                        if AbsoluteSize_2.X * 0.9 <= X then
                                            local Y = AbsoluteSize.Y
                                            v3 = AbsoluteSize_2.Y * 0.9 <= Y
                                        end
                                    end
                                end

                                if not v3 then
                                    local v4

                                    if not u33 or not u33.alpha then
                                        v4 = v1
                                    else
                                        local success_2, err_2 = pcall(u33.alpha, u26, "BackgroundTransparency", v1)
                                        v4 = if not success_2 then
                                            v1
                                        else
                                            if type(err_2) ~= "number" then v1 else err_2
                                    end

                                    local v5 = a3
                                    local v6 = u47[v5.Name]

                                    if v6 then
                                        local Parent = a2

                                        while Parent do
                                            if Parent.Parent == v5 then
                                                break
                                            end

                                            Parent = Parent.Parent
                                        end

                                        v2 = Parent and v6[Parent.Name]
                                    else
                                        v2 = nil
                                    end

                                    local Attribute = u26:GetAttribute("baseopacity")

                                    if type(v4) == "number" and not (v4 >= 1) then
                                        if type(Attribute) ~= "number" or Attribute <= 0 then
                                            Attribute = 1
                                        end

                                        local v7 = 1 - v4
                                        local _shared = shared
                                        local v8 = _shared[v2 or Theme.opacityKey]

                                        return (math.clamp(1 - v7 * (if type(v8) == "number" then math.clamp(v8, Theme.minOpacity, 1) else Theme.opacity) / Attribute, 0, 1))
                                    end

                                    return v4
                                end
                            end
                        end

                        return a4 and v1 or a1_2
                    end

                    return a1_2
                end
            )

            a1:track(a2, "BackgroundTransparency")

            local hooked = a1.hooked or setmetatable(
                {},
                {__mode = "k"}
            )
            a1.hooked = hooked

            if a1.hooked[a2] then
                return
            end

            a1.hooked[a2] = true
            a1:connect(
                a2:GetPropertyChangedSignal("BackgroundColor3"),
                function() -- Line: 164; upvalues: a1 (val), a2 (val)
                    a1:refresh(a2, "BackgroundTransparency")
                end
            )

            if a4 then
                a1:connect(
                    a4:GetPropertyChangedSignal("BackgroundTransparency"),
                    function() -- Line: 168; upvalues: a1 (val), a2 (val)
                        a1:refresh(a2, "BackgroundTransparency")
                    end
                )
            end
        end
    end
end

local function shadow(a1, a2, a3) -- Line: 174; upvalues: Skin (val), u33 (ref), u47 (val), Theme (val)
    if a2.Parent
        and a2.Parent:IsA("GuiObject")
        and not Skin.owned(a2, "Transparency", a1) then
        a1:map(
            a2,
            "Transparency",
            function(a1)
                -- Line: 178
                -- upvalues: a2 (val), u33 (upval), Skin (upval), a3 (val), u47 (upval), Theme (upval)
                local Parent = a2.Parent

                if Parent and Parent:IsA("GuiObject") then
                    local v1
                    local BackgroundColor3 = Parent.BackgroundColor3

                    if not u33 then
                        v1 = BackgroundColor3
                    else
                        local success, err = pcall(u33.source, BackgroundColor3)
                        v1 = if not success then
                            BackgroundColor3
                        else
                            if typeof(err) ~= "Color3" then BackgroundColor3 else err
                    end

                    local v2 = Skin.neutral(v1) and (Skin.brightness(v1)) < 0.3

                    if v2 then
                        local AbsoluteSize = Parent.AbsoluteSize
                        local AbsoluteSize_2 = a3.AbsoluteSize
                        v2 = false

                        if 0 < AbsoluteSize_2.X then
                            v2 = false

                            if 0 < AbsoluteSize_2.Y then
                                v2 = false
                                local X = AbsoluteSize.X

                                if AbsoluteSize_2.X * 0.9 <= X then
                                    local Y = AbsoluteSize.Y
                                    v2 = AbsoluteSize_2.Y * 0.9 <= Y
                                end
                            end
                        end

                        if not v2 then
                            local v3 = a3
                            local v4 = u47[v3.Name]

                            if v4 then
                                local Parent_2 = a2

                                while Parent_2 do
                                    if Parent_2.Parent == v3 then
                                        break
                                    end

                                    Parent_2 = Parent_2.Parent
                                end

                                v1 = Parent_2 and v4[Parent_2.Name]
                            else
                                v1 = nil
                            end

                            local v5 = nil

                            if type(a1) == "number" and not (a1 >= 1) then
                                if type(v5) ~= "number" or v5 <= 0 then
                                    v5 = 1
                                end

                                local v6 = 1 - a1
                                local _shared = shared
                                local v7 = _shared[v1 or Theme.opacityKey]

                                return (math.clamp(1 - v6 * (if type(v7) == "number" then math.clamp(v7, Theme.minOpacity, 1) else Theme.opacity) / v5, 0, 1))
                            end

                            return a1
                        end
                    end
                end

                return a1
            end
        )

        a1:track(a2, "Transparency")
    end
end

local function dots(a1, a2, a3) -- Line: 188; upvalues: Skin (val), u47 (val), Theme (val)
    if Skin.owned(a2, "ImageTransparency", a1) then
        return
    end

    a1:map(
        a2,
        "ImageTransparency",
        function(a1) -- Line: 192; upvalues: a2 (val), a3 (val), u47 (upval), Theme (upval)
            local v1
            local v2 = a3
            local v3 = u47[v2.Name]

            if v3 then
                local Parent = a2

                while Parent do
                    if Parent.Parent == v2 then
                        break
                    end

                    Parent = Parent.Parent
                end

                v1 = Parent and v3[Parent.Name]
            else
                v1 = nil
            end

            local v4 = nil

            if type(a1) == "number" and not (a1 >= 1) then
                if type(v4) ~= "number" or v4 <= 0 then
                    v4 = 1
                end

                local v5 = 1 - a1
                local _shared = shared
                local v6 = _shared[v1 or Theme.opacityKey]

                return (math.clamp(1 - v5 * (if type(v6) == "number" then math.clamp(v6, Theme.minOpacity, 1) else Theme.opacity) / v4, 0, 1))
            end

            return a1
        end
    )

    a1:track(a2, "ImageTransparency")
end

local function consider(a1, a2, a3, a4, a5)
    -- Line: 198
    -- upvalues: blocked (val), shadow (val), dots (val), u33 (ref), Skin (val), background (val)
    if not a2.Parent then
        return
    end

    if not a5 and blocked(a2, a3, a4) then
        return
    end

    if a2.ClassName == "UIShadow" then
        shadow(a1, a2, a3)
        return
    end

    if a2:IsA("GuiObject") and a2:GetAttribute("tone") ~= "keep" then
        if a2:IsA("ImageLabel") then
            if a1:isDots(a2) then
                dots(a1, a2, a3)
            end
        elseif a2:IsA("ImageButton") and a1:isDots(a2) then
            dots(a1, a2, a3)
        end

        if 1 <= a2.BackgroundTransparency then
            local v1
            local BackgroundColor3 = a2.BackgroundColor3

            if not u33 then
                v1 = BackgroundColor3
            else
                local success, err = pcall(u33.source, BackgroundColor3)
                v1 = if not success then
                    BackgroundColor3
                else
                    if typeof(err) ~= "Color3" then BackgroundColor3 else err
            end

            if not (Skin.neutral(v1) and (Skin.brightness(v1)) < 0.3) then
                return
            end
        end

        background(a1, a2, a3)
    end
end

local function cover(a1, a2) -- Line: 218; upvalues: u34 (val), pruned (val), consider (val)
    local walk
    local u4 = u34[a2.Name]

    function walk(a1_2)
        -- Line: 220
        -- upvalues: pruned (upval), a2 (val), u4 (val), consider (upval), a1 (val), walk (val)
        local err, success

        for i, j in a1_2:GetChildren() do
            if not pruned(j, a2, u4) then
                success, err = pcall(consider, a1, j, a2, u4, true)

                if not success then
                    warn("[BattleSkin] Fade: " .. tostring(err))
                end

                walk(j)
            end
        end
    end

    walk(a2)

    a1:connect(
        a2.DescendantAdded,
        function(a1_2) -- Line: 232; upvalues: a1 (val), consider (upval), a2 (val), u4 (val)
            if a1_2:IsA("GuiObject") or a1_2.ClassName == "UIShadow" then
                task.defer(function()
                    -- Line: 234
                    -- upvalues: a1 (upval), a1_2 (val), consider (upval), a2 (upval), u4 (upval)
                    if a1.on and a1_2.Parent then
                        local success, err = pcall(consider, a1, a1_2, a2, u4, false)

                        if not success then
                            warn("[BattleSkin] Fade: " .. tostring(err))
                        end
                    end
                end)
            end
        end
    )
end

function v1.roots(a1) -- Line: 246
    return {a1}
end

function v1.apply(a1, a2) -- Line: 250; upvalues: Skin (val), u34 (val), cover (val), u33 (ref)
    local u2 = nil

    local function start() -- Line: 253; upvalues: Skin (upval), u2 (ref), a2 (val), u34 (upval), cover (upval)
        local u2_2 = Skin.new()
        local u6 = setmetatable(
            {},
            {__mode = "k"}
        )
        u2 = u2_2

        local function try(a1) -- Line: 257; upvalues: u6 (val), u2_2 (val), a2 (upval), u34 (upval), cover (upval)
            if not u6[a1] and u2_2.on and a1.Parent == a2 and u34[a1.Name] then
                u6[a1] = true
                cover(u2_2, a1)
            end
        end

        for i, j in a2:GetChildren() do
            if j:IsA("ScreenGui")
                and not u6[j]
                and u2_2.on
                and j.Parent == a2
                and u34[j.Name] then
                u6[j] = true
                cover(u2_2, j)
            end
        end

        u2_2:connect(
            a2.ChildAdded,
            function(a1)
                -- Line: 269
                -- upvalues: try (val), u2_2 (val), u6 (val), a2 (upval), u34 (upval), cover (upval)
                if a1:IsA("ScreenGui") then
                    task.defer(try, a1)

                    u2_2:connect(
                        a1:GetPropertyChangedSignal("Name"),
                        function()
                            -- Line: 272
                            -- upvalues: a1 (val), u6 (upval), u2_2 (upval), a2 (upval), u34 (upval), cover (upval)
                            if not u6[a1] and u2_2.on and a1.Parent == a2 then
                                if not u34[a1.Name] then
                                    return
                                end

                                u6[a1] = true
                                cover(u2_2, a1)
                            end
                        end
                    )
                end
            end
        )
    end

    a1:connect(
        Skin.settingsChanged,
        function() -- Line: 287; upvalues: u2 (ref), start (val)
            if not u2 then
                start()
            end
        end
    )

    a1:onRevert(function() -- Line: 279; upvalues: u2 (ref)
        local v1 = u2
        u2 = nil

        if v1 then
            v1:revert()
        end
    end)

    if u33 and u33.changed then
        a1:connect(
            u33.changed,
            function() -- Line: 296; upvalues: u2 (ref)
                if u2 then
                    u2:reapply()
                end
            end
        )
    end

    task.spawn(function() -- Line: 302; upvalues: a1 (val), u2 (ref)
        while a1.on do
            task.wait(15)

            if u2 then
                u2:sweep()
            end
        end
    end)

    if not u2 then
        start()
    end
end

return v1