-- Script path: game:GetService("StarterGui").Other.play.play_handler
-- Decompile time: 213.17 ms

local TextBox
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer.PlayerGui
local Other = v1:WaitForChild("Other")
local modifiers = Other:WaitForChild("modifiers")
local Parent = script.Parent
local v2 = Parent:WaitForChild("options")
local v3 = v2:WaitForChild("overview")
local friends = v2:WaitForChild("friends")
v2 = Parent:WaitForChild("display")
local search = v2:WaitForChild("search")
local v4 = v2:WaitForChild("pages")
local u61 = v4:WaitForChild("overview")
local friends_2 = v4:WaitForChild("friends")
v4 = u61:WaitForChild("rewards")
local crates = v4:WaitForChild("crates")
local yen = v4:WaitForChild("yen")
local xp = v4:WaitForChild("xp")
local u87 = u61:WaitForChild("toggle")
local tier = u61:WaitForChild("tier")
local list2 = u61:WaitForChild("list2")
local template = list2:WaitForChild("template")
local start = u61:FindFirstChild("start")
local back = u61:WaitForChild("back")
local ready = u61:WaitForChild("ready")
local u112 = false
local set_ready = ReplicatedStorage:WaitForChild("set_ready")
local modifier_data = require(ReplicatedStorage:WaitForChild("modifier_data"))
local challenge_crate_rewards = require(ReplicatedStorage:WaitForChild("challenge_crate_rewards"))
local challenge_intel = require(ReplicatedStorage:WaitForChild("challenge_intel"))
local list = u61:WaitForChild("list")
local template_2 = list:WaitForChild("template")
local template_3 = friends_2:WaitForChild("template")
local get_challenge_rewards = ReplicatedStorage:WaitForChild("get_challenge_rewards")

ReplicatedStorage:WaitForChild("getchallengeswon")

local get_modifiers = ReplicatedStorage:WaitForChild("get_modifiers")
local InviteFriend = ReplicatedStorage:FindFirstChild("InviteFriend")
local KickFromServer = ReplicatedStorage:FindFirstChild("KickFromServer")

if not KickFromServer then
    KickFromServer = ReplicatedStorage:FindFirstChild("KickPlayer")
end

local search_friends = ReplicatedStorage:FindFirstChild("search_friends")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (v1:WaitForChild("Notifications")):WaitForChild("Notifications")
local u193 = {[9888455725] = true, [6608498361] = true}
local u202 = Color3.fromRGB(28, 31, 40)
local u207 = Color3.fromRGB(54, 131, 143)
local u212 = Color3.fromRGB(52, 81, 95)
local u217 = Color3.fromRGB(25, 25, 25)
template_3.Visible = false
template_2.Visible = false
template.Visible = false
local u224 = false

local function comma_value(a1) -- Line: 77
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

local function v5(a1) -- Line: 88
    return "rbxthumb://type=AvatarHeadShot&id=" .. (tostring(a1)) .. "&w=420&h=420"
end

local function trySetText(a1, a2, a3) -- Line: 92
    local v1 = a1:FindFirstChild(a2, true)

    if v1 then
        if v1:IsA("TextLabel") or v1:IsA("TextButton") or v1:IsA("TextBox") then
            v1.Text = tostring(a3)
        end
    end
end

local function trySetImage(a1, a2, a3) -- Line: 99
    local v1 = a1:FindFirstChild(a2, true)

    if v1 and v1:IsA("ImageLabel") then
        v1.Image = tostring(a3)
    end
end

local function clearChildrenExceptTemplate(a1, a2) -- Line: 106
    for i, v in ipairs(a1:GetChildren()) do
        if v.Name ~= a2
            and not v:IsA("UIListLayout")
            and not v:IsA("UIGridLayout")
            and not v:IsA("UIPadding")
            and not v:IsA("UICorner")
            and not v:IsA("UIStroke") then
            v:Destroy()
        end
    end
end

local function setRewardAmount(a1, a2, a3) -- Line: 121; upvalues: comma_value (val), trySetText (val)
    trySetText(a1, "amt", "+" .. (comma_value((tostring(a2 or 0)))) .. " " .. a3)
end

local u231 = nil

local function setCrateIcon(a1) -- Line: 128; upvalues: u231 (ref), crates (val), challenge_crate_rewards (val)
    if a1 == u231 then
        return
    end

    local img = crates:FindFirstChild("img")
    local v1 = challenge_crate_rewards.make_icon(a1, img)

    if not v1 then
        return
    end

    u231 = a1
    local crateicon = crates:FindFirstChild("crateicon")

    if crateicon then
        crateicon:Destroy()
    end

    if img then
        img.Visible = false
    end

    v1.Parent = crates
end

local function refreshRewards()
    -- Line: 154
    -- upvalues: get_challenge_rewards (val), modifier_data (val), challenge_crate_rewards (val), crates (val)
    -- upvalues: comma_value (val), trySetText (val), yen (val), xp (val), setCrateIcon (val)
    local success, err = pcall(function() -- Line: 155; upvalues: get_challenge_rewards (upval)
        return get_challenge_rewards:InvokeServer()
    end)

    if success and type(err) == "table" then
        local v1 = 0
        local v2 = 0

        for k2, v in pairs(workspace.modifiers:GetChildren()) do
            v1 = v1 + modifier_data[v.Name].yen
            v2 = v2 + modifier_data[v.Name].xp
        end

        trySetText(crates, "amt", "+" .. (comma_value((tostring(challenge_crate_rewards.amounts[workspace:GetAttribute("challenge")] or 0 or 0)))) .. " CRATES")
        trySetText(yen, "amt", "+" .. (comma_value((tostring(err[1] + v1 or 0)))) .. " YEN")
        trySetText(xp, "amt", "+" .. (comma_value((tostring(err[2] + v2 or 0)))) .. " XP")
        setCrateIcon(challenge_crate_rewards.crate_for_tier(workspace:GetAttribute("highest_tier")))
    end
end

local function getModifierRewards() -- Line: 178; upvalues: modifier_data (val)
    return modifier_data
end

local function modifierYen(a1) -- Line: 182; upvalues: modifier_data (val), comma_value (val)
    local v1 = modifier_data[a1]

    if type(v1) == "table" and v1.yen then
        return (comma_value((tostring(v1.yen))))
    end

    return ""
end

local function modifierGet(a1, a2) -- Line: 190; upvalues: modifier_data (val), comma_value (val)
    local v1 = modifier_data[a1]

    if type(v1) == "table" and v1[a2] then
        return (comma_value((tostring(v1[a2]))))
    end

    return ""
end

local function refreshModifiers()
    -- Line: 198
    -- upvalues: get_modifiers (val), list2 (val), template (val), trySetText (val), modifier_data (val)
    -- upvalues: comma_value (val)
    local success, err = pcall(function() -- Line: 199; upvalues: get_modifiers (upval)
        return get_modifiers:InvokeServer()
    end)

    if success and type(err) == "table" then
        local v1, v2

        for k2, v in pairs(list2:GetChildren()) do
            if v:IsA("GuiObject") and v.Name ~= "template" then
                v:Destroy()
            end
        end

        for i, i2 in ipairs(err) do
            v1 = template:Clone()
            v1.Visible = true
            v1.Name = tostring(i2)

            trySetText(v1, "txt", tostring(i2):upper())

            v2 = modifier_data[i2]
            trySetText(v1, "yen", (("+%* YEN"):format(if type(v2) ~= "table" or not v2.yen then "" else comma_value((tostring(v2.yen))))))

            v2 = modifier_data[i2]
            trySetText(v1, "xp", (("+%* XP"):format(if type(v2) ~= "table" or not v2.xp then "" else comma_value((tostring(v2.xp))))))
            trySetText(v1, "coal", "")

            v1.img.Image = modifier_data[i2].img
            v1.Parent = list2
        end
    end
end

local TextService = game:GetService("TextService")
local list3 = u61:WaitForChild("list3")
local enemytemplate = list3:WaitForChild("enemytemplate")
local challengeinfotemplate = list3:WaitForChild("challengeinfotemplate")
local extratemplate = list3:WaitForChild("extratemplate")
enemytemplate.Visible = false
challengeinfotemplate.Visible = false
extratemplate.Visible = false
local u271 = {}
local u272 = {}
local u273 = {}
local u274 = {}
local u275 = 0
local u276 = nil
local u277 = nil
local u278 = false
local u279 = false
local u280 = false
local u281 = true
local u282 = 0
local u283 = nil

local function isShowing() -- Line: 258; upvalues: u280 (ref), Parent (val), u61 (val)
    return not u280 and Parent.Visible and u61.Visible
end

local u288 = utf8.char(9608)

local function v6(a1) -- Line: 264; upvalues: challenge_intel (val), u288 (val)
    return ((" <font color=\"%*\">%*</font>"):format(challenge_intel.hex((a1:Lerp(Color3.new(0, 0, 0), 0.4))), u288))
end

local function tint(a1) -- Line: 269
    return (Color3.new(0, 0, 0)):Lerp(a1, 0.1)
end

local function metrics() -- Line: 273; upvalues: list3 (val), enemytemplate (val)
    local AbsoluteWindowSize = list3.AbsoluteWindowSize
    local Y = 0 < AbsoluteWindowSize.Y and AbsoluteWindowSize.Y or 500
    local X = 0 < AbsoluteWindowSize.X and AbsoluteWindowSize.X or 380
    local v1 = math.floor(Y * 0.2 + 0.5)
    local Offset = 10
    local UIPadding = enemytemplate:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        Offset = UIPadding.PaddingTop.Offset
    end

    local v2 = v1 - Offset * 2
    local v3 = math.floor(v2 * 1.5 + 0.5)

    return {
        gap = 3,
        base = v1,
        max = math.floor(Y * 0.55 + 0.5),
        pad = Offset,
        iconH = v2,
        holoH = v3,
        txtH = math.max(12, (math.floor(v2 * 0.225 + 0.5))),
        textW = math.max(60, X - 10 - Offset * 2 - 5 - v2 - 8),
        holoTextW = math.max(60, X - 10 - Offset * 2 - 5 - v3 - 8),
    }
end

local function measureDesc(a1, a2) -- Line: 301; upvalues: challenge_intel (val), TextService (val)
    local v1
    local desc = a1.desc
    local v2 = challenge_intel.plaintext(a1.segs)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = v2
    GetTextBoundsParams.Font = desc.FontFace
    GetTextBoundsParams.Size = desc.TextSize
    local holoTextW = a1.hologram and not a1.compact and a2.holoTextW or a2.textW
    GetTextBoundsParams.Width = holoTextW
    local success, err = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

    if success and err then
        return err.Y
    end

    _, v1 = v2:gsub("\n", "")

    return (math.ceil(#v2 * desc.TextSize * 0.55 / GetTextBoundsParams.Width) + v1)
        * desc.TextSize
        * desc.LineHeight
end

local function layoutEntry(a1) -- Line: 321; upvalues: metrics (val), measureDesc (val)
    local UIAspectRatioConstraint

    if a1.dead then
        return
    end

    local v1 = metrics()
    local holoH = a1.hologram and not a1.compact and v1.holoH or v1.iconH

    for i, v in ipairs(a1.icons) do
        UIAspectRatioConstraint = v:FindFirstChildOfClass("UIAspectRatioConstraint")

        if UIAspectRatioConstraint then
            UIAspectRatioConstraint:Destroy()
        end

        v.Size = UDim2.new(0, holoH, 0, holoH)
    end

    a1.txt.Size = UDim2.new(1, 0, 0, v1.txtH)
    a1.scroll.Size = UDim2.new(1, 0, 1, -(v1.txtH + v1.gap))
    local v2 = measureDesc(a1, v1)

    if a1.dead then
        return
    end

    local v3 = v1.pad * 2 + v1.txtH + v1.gap + v2 + 2
    v2 = math.clamp(v3, v1.base, v1.max)
    v1 = v2 + 1 < v3
    a1.frame.Size = UDim2.new(1, 0, 0, v2)
    a1.scroll.ScrollingEnabled = v1
    local scroll = a1.scroll

    if v1 then
        scroll.VerticalScrollBarInset = Enum.ScrollBarInset.Always
        a1.desc.Size = UDim2.new(1, -(scroll.ScrollBarThickness + 4), 0, 0)

        return
    end

    scroll.VerticalScrollBarInset = Enum.ScrollBarInset.None
    a1.desc.Size = UDim2.new(1, 0, 0, 0)
end

local function typeEntry(a1) -- Line: 362; upvalues: challenge_intel (val)
    if a1.dead then
        return
    end

    local v1 = (a1.run or 0) + 1
    a1.run = v1
    a1.titleDone = false
    a1.typed = false
    local titleSegs = a1.titleSegs
    local segs = a1.segs
    local v2 = challenge_intel.length(titleSegs)
    local v3 = challenge_intel.length(segs)
    local caret = a1.caret
    a1.desc.Text = ""
    local v4 = 0
    local v5 = os.clock()

    while v4 < v2 do
        if not a1.dead and a1.run == v1 then
            v4 = math.min(v2, (math.floor(((os.clock()) - v5) * 30)))
            a1.txt.Text = challenge_intel.markup(titleSegs, v4, caret)

            task.wait()
            continue
        end

        return
    end

    a1.txt.Text = a1.titleFull .. caret
    a1.titleDone = true
    v4 = 0
    v5 = os.clock()

    while v4 < v3 do
        if not a1.dead and a1.run == v1 then
            v4 = math.min(v3, (math.floor(((os.clock()) - v5) * 140)))
            a1.desc.Text = challenge_intel.markup(segs, v4)

            task.wait()
            continue
        end

        return
    end

    a1.desc.Text = a1.descFull
    a1.typed = true
end

local function flushIntelPending()
    -- Line: 407
    -- upvalues: u280 (ref), Parent (val), u61 (val), u272 (ref), typeEntry (val)
    if not u280 and Parent.Visible and u61.Visible and #u272 ~= 0 then
        local v1 = u272
        u272 = {}

        for i, v in ipairs(v1) do
            if not v.dead then
                task.spawn(typeEntry, v)
            end
        end
    end
end

local function replayIntel() -- Line: 422; upvalues: u271 (val), u272 (ref), flushIntelPending (val)
    for k2, v in pairs(u271) do
        v.run = (v.run or 0) + 1
        v.titleDone = false
        v.typed = false
        v.txt.Text = ""
        v.desc.Text = ""

        table.insert(u272, v)
    end

    flushIntelPending()
end

local function destroyEntry(a1) -- Line: 435; upvalues: u271 (val), u273 (val)
    local v1 = u271[a1]

    if not v1 then
        return
    end

    v1.dead = true
    u271[a1] = nil
    u273[v1] = nil

    v1.frame:Destroy()
end

local function newEntry(a1)
    -- Line: 447
    -- upvalues: u271 (val), u273 (val), enemytemplate (val), extratemplate (val), challengeinfotemplate (val)
    -- upvalues: challenge_intel (val), u288 (val)
    local v1
    local key = a1.key
    local v2 = u271[key]

    if v2 then
        v2.dead = true
        u271[key] = nil
        u273[v2] = nil

        v2.frame:Destroy()
    end

    v2 = (not (a1.template ~= "enemy") and enemytemplate or not (a1.template ~= "extra") and extratemplate or challengeinfotemplate):Clone()
    v2.Name = a1.key
    v2.LayoutOrder = a1.order
    v2.BackgroundColor3 = (Color3.new(0, 0, 0)):Lerp(a1.color, 0.1)
    local contents = v2.contents
    local txt = contents.txt
    local descscroll = contents.descscroll
    local desc = descscroll.desc
    txt.Text = ""
    desc.Text = ""
    txt.TextColor3 = a1.color
    local v3 = {{text = a1.title}}
    local v4 = {
        key = a1.key,
        sig = a1.title .. "\n" .. challenge_intel.plaintext(a1.segs),
        frame = v2,
        txt = txt,
        desc = desc,
        scroll = descscroll,
        color = a1.color,
        titleSegs = v3,
        titleFull = challenge_intel.markup(v3),
        segs = a1.segs,
        descFull = challenge_intel.markup(a1.segs),
    }
    v4.caret = (" <font color=\"%*\">%*</font>"):format(challenge_intel.hex((a1.color:Lerp(Color3.new(0, 0, 0), 0.4))), u288)
    v4.icons = {}
    v4.hologram = a1.template == "enemy"
    v4.compact = a1.compact == true

    if a1.template == "enemy" then
        v4.icons = {v2.viewport}
        v1 = a1
    elseif a1.template ~= "extra" then
        local threatlevel = v2.threatlevel
        local eventtype = v2.eventtype
        v4.icons = {threatlevel, eventtype}
        local icon = a1.icon and eventtype:FindFirstChild(a1.icon)

        if not icon then
            eventtype.Visible = false
            threatlevel.Visible = true
            threatlevel.img.ImageColor3 = a1.color
            v1 = a1
        else
            local v5
            threatlevel.Visible = false
            eventtype.Visible = true

            for i, v in ipairs(eventtype:GetChildren()) do
                if v:IsA("ImageLabel") then
                    v5 = v == icon
                    v.Visible = v5
                end
            end

            icon.ImageColor3 = a1.color
        end
    else
        local imgholder = v2.imgholder
        v4.icons = {imgholder}
        imgholder.img.ImageColor3 = a1.color

        if a1.image then
            imgholder.img.Image = a1.image
        end

        v1 = a1
    end

    u271[v1.key] = v4

    return v4
end

local function finishEntry(a1)
    -- Line: 521
    -- upvalues: list3 (val), layoutEntry (val), u272 (ref), flushIntelPending (val)
    a1.frame.Parent = list3
    a1.frame.Visible = true

    task.spawn(layoutEntry, a1)
    table.insert(u272, a1)
    flushIntelPending()
end

local function attachHologram(a1, a2) -- Line: 531; upvalues: challenge_intel (val), u282 (ref), u273 (val)
    if not a2 then
        return
    end

    local viewport = a1.frame.viewport
    local v1 = a2:Clone()
    local Camera = Instance.new("Camera")
    Camera.FieldOfView = 35
    Camera.Parent = viewport
    viewport.CurrentCamera = Camera
    v1.Parent = viewport
    local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
    local v2 = (math.max(BoundingBox_2.X, BoundingBox_2.Z)) * 0.5
        / math.tan((math.rad(Camera.FieldOfView / 2)))
        * 0.8
    viewport.ImageColor3 = challenge_intel.HOLOGRAM
    viewport.Ambient = Color3.fromRGB(150, 150, 150)
    viewport.LightColor = Color3.fromRGB(255, 255, 255)
    viewport.LightDirection = Vector3.new(-1, -2, -1)
    v1 = {cam = Camera, center = BoundingBox.Position, dist = v2}
    Camera.CFrame = (CFrame.new(v1.center)) * CFrame.Angles(0, u282, 0)
        * CFrame.Angles(-0.3839724354387525, 0, 0)
        * CFrame.new(0, 0, v2)
    u273[a1] = v1
end

local function fetchEnemy(a1, a2)
    -- Line: 561
    -- upvalues: u283 (ref), ReplicatedStorage (val), u275 (ref), u280 (ref), u271 (val), challenge_intel (val)
    -- upvalues: newEntry (val), attachHologram (val), list3 (val), layoutEntry (val), u272 (ref)
    -- upvalues: flushIntelPending (val), u273 (val), u279 (ref)
    u283 = u283 or ReplicatedStorage:WaitForChild("get_intel", 15)

    if not u283 then
        return
    end

    local v1 = u283
    local success, err = pcall(u283.InvokeServer, v1, a1)

    if success and type(err) == "table" and a2 == u275 and not u280 then
        local v2, v3

        if a1 ~= "WAVE" then
            v1 = challenge_intel.describe(err)
            local v4 = u271[a1]

            if v4 and v4.loadoutKey == v1.key then
                return
            end

            v1.key = a1
            v4 = newEntry(v1)
            v4.loadoutKey = err.key

            attachHologram(v4, v1.model)

            v4.frame.Parent = list3
            v4.frame.Visible = true

            task.spawn(layoutEntry, v4)
            table.insert(u272, v4)
            flushIntelPending()

            return
        end

        local v5 = {}
        local _ipairs = ipairs
        local units = err.units or {}

        for i, v in _ipairs(units) do
            if v.key then
                v5[v.key] = true

                if not u271[v.key] then
                    v3 = challenge_intel.describeWave(v, i)
                    v2 = newEntry(v3)
                    v2.loadoutKey = v.key

                    attachHologram(v2, v3.model)

                    v2.frame.Parent = list3
                    v2.frame.Visible = true

                    task.spawn(layoutEntry, v2)
                    table.insert(u272, v2)
                    flushIntelPending()
                end
            end
        end

        for k2 in pairs(u271) do
            if k2:sub(1, 5) == "WAVE|" and not v5[k2] then
                v3 = u271[k2]

                if v3 then
                    v3.dead = true
                    u271[k2] = nil
                    u273[v3] = nil

                    v3.frame:Destroy()
                end
            end
        end

        u279 = true
    end
end

local refreshIntel = nil

local function fetchCap(a1)
    -- Line: 616
    -- upvalues: u278 (ref), u283 (ref), ReplicatedStorage (val), u280 (ref), u277 (ref), refreshIntel (ref)
    if u278 then
        return
    end

    u278 = true
    task.spawn(function()
        -- Line: 622
        -- upvalues: u283 (upval), ReplicatedStorage (upval), u278 (upval), a1 (val), u280 (upval), u277 (upval)
        -- upvalues: refreshIntel (upval)
        u283 = u283 or ReplicatedStorage:WaitForChild("get_intel", 15)

        if not u283 then
            u278 = false
            return
        end

        local v1 = u283
        local success, err = pcall(u283.InvokeServer, v1, "CAP")
        u278 = false

        if success and type(err) == "table" and err.key == a1 and not u280 then
            u277 = err
            refreshIntel()
        end
    end)
end

function refreshIntel()
    -- Line: 639
    -- upvalues: u280 (ref), u277 (ref), u278 (ref), u283 (ref), ReplicatedStorage (val), refreshIntel (ref)
    -- upvalues: challenge_intel (val), u271 (val), newEntry (val), list3 (val), layoutEntry (val), u272 (ref)
    -- upvalues: flushIntelPending (val), u273 (val), u276 (ref), u274 (val), u279 (ref), u275 (ref), fetchEnemy (val)
    local v1, v2

    if u280 then
        return
    end

    local v3 = {}

    for i, v in ipairs(workspace.modifiers:GetChildren()) do
        v3[v.Name] = true
    end

    local Attribute = workspace:GetAttribute("map")

    if not Attribute then
        Attribute = workspace:GetAttribute("challenge")
    end

    local v4 = u277 and not (u277.key ~= Attribute) and u277 or nil

    if not v4 and Attribute and not u278 then
        u278 = true
        task.spawn(function()
            -- Line: 622
            -- upvalues: u283 (upval), ReplicatedStorage (upval), u278 (upval), Attribute (val), u280 (upval)
            -- upvalues: u277 (upval), refreshIntel (upval)
            u283 = u283 or ReplicatedStorage:WaitForChild("get_intel", 15)

            if not u283 then
                u278 = false
                return
            end

            local v1 = u283
            local success, err = pcall(u283.InvokeServer, v1, "CAP")
            u278 = false

            if success and type(err) == "table" and err.key == Attribute and not u280 then
                u277 = err
                refreshIntel()
            end
        end)
    end

    local v5 = {}
    local v6 = challenge_intel.events(v3, v4)

    for i2, i3 in ipairs(challenge_intel.difficulties(workspace:GetAttribute("challenge"))) do
        table.insert(v6, i3)
    end

    for i4, j in ipairs(v6) do
        v5[j.key] = true
        v4 = u271[j.key]
        v2 = j.title .. "\n" .. challenge_intel.plaintext(j.segs)

        if not v4 or v4.sig ~= v2 then
            v1 = newEntry(j)
            v1.frame.Parent = list3
            v1.frame.Visible = true

            task.spawn(layoutEntry, v1)
            table.insert(u272, v1)
            flushIntelPending()
        end
    end

    v6 = challenge_intel.enemies(v3)

    for i5, k2 in ipairs(v6) do
        v5[k2] = true
    end

    for k3 in pairs(u271) do
        if not v5[k3] and k3:sub(1, 5) ~= "WAVE|" then
            v3 = u271[k3]

            if v3 then
                v3.dead = true
                u271[k3] = nil
                u273[v3] = nil

                v3.frame:Destroy()
            end
        end
    end

    v5 = workspace:GetAttribute("highest_tier")
    local v7 = v5 ~= u276
    local v8 = {}

    for i6, n in ipairs(v6) do
        if not u271[n] and not u274[n] or v7 and n ~= "TERMINATORS" then
            table.insert(v8, n)
        end
    end

    if u279 then
        if v7 then
            table.insert(v8, "WAVE")
        end
    elseif not u274.WAVE or v7 then
        table.insert(v8, "WAVE")
    end

    if #v8 == 0 then
        return
    end

    u276 = v5
    u275 = u275 + 1
    local u158 = u275

    for i7, m in ipairs(v8) do
        u274[m] = true
        task.spawn(function() -- Line: 711; upvalues: fetchEnemy (upval), m (val), u158 (val), u274 (upval)
            fetchEnemy(m, u158)

            u274[m] = nil
        end)
    end
end

task.spawn(function() -- Line: 718; upvalues: u280 (ref), u281 (ref), Parent (val), u61 (val), u271 (val)
    local titleFull, txt

    while not u280 do
        task.wait(0.5)

        u281 = not u281

        if not u280 and Parent.Visible and u61.Visible then
            for k2, v in pairs(u271) do
                if v.titleDone then
                    txt = v.txt
                    titleFull = v.titleFull
                    txt.Text = titleFull .. (u281 and v.caret or "")
                end
            end
        end
    end
end)

local u314 = RunService.RenderStepped:Connect(function(a1)
    -- Line: 735
    -- upvalues: u280 (ref), Parent (val), u61 (val), u282 (ref), u273 (val)
    if u280 or not Parent.Visible or not u61.Visible then
        return
    end

    u282 = u282 + a1 * 0.55
    local v1 = CFrame.Angles(-0.3839724354387525, 0, 0)
    local v2 = CFrame.Angles(0, u282, 0)

    for k2, v in pairs(u273) do
        v.cam.CFrame = CFrame.new(v.center) * v2 * v1
            * CFrame.new(0, 0, v.dist)
    end
end)
local Visible = not u280

if Visible then
    Visible = Parent.Visible

    if Visible then
        Visible = u61.Visible
    end
end

local function v7() -- Line: 751; upvalues: u280 (ref), Parent (val), u61 (val), Visible (ref), replayIntel (val)
    local Visible_2 = not u280 and Parent.Visible and u61.Visible

    if Visible_2 and not Visible then
        replayIntel()
    end

    Visible = Visible_2
end

;(Parent:GetPropertyChangedSignal("Visible")):Connect(v7)
;(u61:GetPropertyChangedSignal("Visible")):Connect(v7)

;(workspace:GetAttributeChangedSignal("challenge")):Connect(function() -- Line: 764; upvalues: refreshIntel (ref)
    task.defer(refreshIntel)
end)

;(workspace:GetAttributeChangedSignal("map")):Connect(function() -- Line: 768; upvalues: refreshIntel (ref)
    task.defer(refreshIntel)
end)

local u359 = false
;(list3:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
    -- Line: 773
    -- upvalues: u359 (ref), u271 (val), layoutEntry (val)
    if u359 then
        return
    end

    u359 = true
    task.delay(
        0.1,
        function() -- Line: 779; upvalues: u359 (upval), u271 (upval), layoutEntry (upval)
            u359 = false

            for k2, v in pairs(u271) do
                task.spawn(layoutEntry, v)
            end
        end
    )
end)

;(workspace:GetAttributeChangedSignal("game_ready")):Connect(function()
    -- Line: 787
    -- upvalues: u280 (ref), u314 (val), u271 (val), u273 (val)
    local v1

    if not workspace:GetAttribute("game_ready") then
        return
    end

    u280 = true
    u314:Disconnect()

    for k2 in pairs(u271) do
        v1 = u271[k2]

        if v1 then
            v1.dead = true
            u271[k2] = nil
            u273[v1] = nil

            v1.frame:Destroy()
        end
    end
end)

local u382 = {}
local u383 = {}

local function v8() -- Line: 803; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("creator") == true
end

local function updateOverviewEntry(a1, a2)
    -- Line: 807
    -- upvalues: trySetText (val), LocalPlayer (val), comma_value (val)
    local v1 = "rbxthumb://type=AvatarHeadShot&id=" .. (tostring(a2.UserId)) .. "&w=420&h=420"
    local img = a1:FindFirstChild("img", true)

    if img and img:IsA("ImageLabel") then
        img.Image = tostring(v1)
    end

    trySetText(a1, "n", (("%* (@%*)"):format(a2.Name, a2.DisplayName)))

    local kick = a1:FindFirstChild("kick")

    if kick and kick:IsA("GuiButton") then
        kick.Visible = LocalPlayer:GetAttribute("creator") == true and a2 ~= LocalPlayer
    end

    local ready = a1:FindFirstChild("ready")

    if ready then
        if not a2:GetAttribute("creator") or a2 ~= LocalPlayer then
            ready.Visible = true
        else
            ready.Visible = false
        end

        local Attribute = a2:GetAttribute("creator") or a2:GetAttribute("ready_challenge")

        if ready:IsA("TextLabel") or ready:IsA("TextButton") then
            ready.Text = if not Attribute then "NOT READY" else "READY"
            local v2 = Attribute and Color3.fromRGB(94, 255, 94) or Color3.fromRGB(255, 51, 51)
            ready.TextColor3 = v2
        end
    end

    trySetText(a1, "cw", (comma_value((tostring((a2:GetAttribute("challenge_wins")) or 0)))))

    if not a2:GetAttribute("brought_tier") then
        a1.tier.Visible = false
        return
    end

    a1.tier.Visible = true
    trySetText(a1, "tier", (("Tier %*"):format((a2:GetAttribute("brought_tier")) or 1)))
end

local function makeOverviewEntry(a1)
    -- Line: 841
    -- upvalues: u382 (val), updateOverviewEntry (val), list (val), template_2 (val), trySetText (val)
    -- upvalues: KickFromServer (val), comma_value (val)
    local v1 = u382[a1.UserId]

    if v1 and v1.Parent then
        updateOverviewEntry(v1, a1)
        return
    end

    v1 = list:FindFirstChild(a1.Name)

    if v1 and v1 ~= template_2 then
        v1:Destroy()
    end

    v1 = template_2:Clone()
    v1.Name = a1.Name
    v1.Visible = true

    trySetText(v1, "cw", "...")

    local kick = v1:FindFirstChild("kick")

    if kick and kick:IsA("GuiButton") then
        kick.MouseButton1Click:Connect(function() -- Line: 861; upvalues: KickFromServer (upval), a1 (val)
            if KickFromServer then
                KickFromServer:FireServer(a1.UserId)
            end
        end)
    end

    updateOverviewEntry(v1, a1)

    v1.Parent = list
    u382[a1.UserId] = v1

    trySetText(v1, "cw", (comma_value((tostring(a1:GetAttribute("challenge_wins") or 0)))))
end

local function removeOverviewEntry(a1) -- Line: 877; upvalues: u382 (val), u383 (val)
    local v1 = u382[a1]

    if v1 then
        v1:Destroy()

        u382[a1] = nil
    end

    u383[a1] = nil
end

local function rebuildOverview()
    -- Line: 886
    -- upvalues: Players (val), u382 (val), list (val), updateOverviewEntry (val), makeOverviewEntry (val)
    -- upvalues: CollectionService (val), LocalPlayer (val)
    local v1 = {}

    for i, v in ipairs(Players:GetPlayers()) do
        v1[v.UserId] = v
    end

    for k2, i2 in pairs(u382) do
        if not v1[k2] or not i2.Parent then
            if i2.Parent then
                i2:Destroy()
            end

            u382[k2] = nil
        end
    end

    v1 = {}

    for k3, j in pairs(u382) do
        v1[j] = true
    end

    for i3, k4 in ipairs(list:GetChildren()) do
        if k4:IsA("GuiObject") and k4.Name ~= "template" and not v1[k4] then
            k4:Destroy()
        end
    end

    for i4, n in ipairs(Players:GetPlayers()) do
        v1 = u382[n.UserId]

        if not v1 or not v1.Parent then
            makeOverviewEntry(n)
        else
            updateOverviewEntry(v1, n)
        end
    end

    for k5, m in pairs(CollectionService:GetTagged("show_normal")) do
        m.Visible = not LocalPlayer:GetAttribute("creator")
    end

    for k6, i5 in pairs(CollectionService:GetTagged("show_creator")) do
        i5.Visible = LocalPlayer:GetAttribute("creator")
    end
end

local u402 = false
local u403 = false
local u404 = false
local u405 = false

local function flushRefresh()
    -- Line: 934
    -- upvalues: u403 (ref), rebuildOverview (val), u404 (ref), refreshRewards (val), u405 (ref), refreshModifiers (val)
    -- upvalues: refreshIntel (ref), u402 (ref)
    if u403 then
        u403 = false
        rebuildOverview()
    end

    if u404 then
        u404 = false
        refreshRewards()
    end

    if u405 then
        u405 = false
        refreshModifiers()
        refreshIntel()
    end

    u402 = false
end

local function scheduleRefresh(a1, a2, a3)
    -- Line: 951
    -- upvalues: u403 (ref), u404 (ref), u405 (ref), u402 (ref), flushRefresh (val)
    if a1 then
        u403 = true
    end

    if a2 then
        u404 = true
    end

    if a3 then
        u405 = true
    end

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end

local function scheduleFullRefresh()
    -- Line: 969
    -- upvalues: u403 (ref), u404 (ref), u405 (ref), u402 (ref), flushRefresh (val)
    u403 = true
    u404 = true
    u405 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end

;(workspace:GetAttributeChangedSignal("highest_tier")):Connect(function()
    -- Line: 973
    -- upvalues: u404 (ref), u405 (ref), u402 (ref), flushRefresh (val)
    u404 = true
    u405 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

;(workspace:GetAttributeChangedSignal("challenge")):Connect(function()
    -- Line: 977
    -- upvalues: u404 (ref), u402 (ref), flushRefresh (val)
    u404 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

ready.MouseButton1Click:Connect(function()
    -- Line: 981
    -- upvalues: LocalPlayer (val), ready (val), u112 (ref), set_ready (val), u403 (ref), u404 (ref), u405 (ref)
    -- upvalues: u402 (ref), flushRefresh (val)
    if LocalPlayer:GetAttribute("creator") then
        ready.Visible = false
        return
    end

    u112 = not u112
    set_ready:InvokeServer(u112)

    local v1 = LocalPlayer:GetAttribute("ready_challenge") and Color3.fromRGB(70, 234, 81)
        or Color3.fromRGB(113, 35, 35)
    ready.BackgroundColor3 = v1
    u403 = true
    u404 = true
    u405 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

back.MouseButton1Click:Connect(function()
    -- Line: 996
    -- upvalues: LocalPlayer (val), back (val), Notification (val), Notifications (val), Parent (val), modifiers (val)
    if not LocalPlayer:GetAttribute("creator") then
        back.Visible = false
        return
    end

    if not workspace:GetAttribute("forcemodifiers") then
        Parent.Visible = false
        modifiers.Visible = true

        return
    end

    Notification.New(
        Notifications,
        "Modifiers locked!",
        true,
        {TextColor3 = Color3.fromRGB(255, 28, 28)}
    )

    Parent.Visible = true
    modifiers.Visible = false
end)

start.MouseButton1Click:Connect(function()
    -- Line: 1015
    -- upvalues: LocalPlayer (val), start (val), ReplicatedStorage (val), Parent (val), modifiers (val)
    if not LocalPlayer:GetAttribute("creator") then
        start.Visible = false
        return
    end

    if ReplicatedStorage:WaitForChild("challenge_start"):InvokeServer() then
        Parent.Visible = false
        modifiers.Visible = false
    end
end)

local function hookPlayer(a1) -- Line: 1029; upvalues: u403 (ref), u402 (ref), flushRefresh (val)
    (a1:GetAttributeChangedSignal("ready_challenge")):Connect(function()
        -- Line: 1030
        -- upvalues: u403 (upval), u402 (upval), flushRefresh (upval)
        u403 = true

        if u402 then
            return
        end

        u402 = true
        task.defer(flushRefresh)
    end)

    ;(a1:GetAttributeChangedSignal("challenge_wins")):Connect(function()
        -- Line: 1033
        -- upvalues: u403 (upval), u402 (upval), flushRefresh (upval)
        u403 = true

        if u402 then
            return
        end

        u402 = true
        task.defer(flushRefresh)
    end)
end

Players.PlayerAdded:Connect(function(a1) -- Line: 1038; upvalues: makeOverviewEntry (val), hookPlayer (val)
    makeOverviewEntry(a1)
    hookPlayer(a1)
end)

for i, v in ipairs(Players:GetPlayers()) do
    hookPlayer(v)
end

workspace.modifiers.ChildAdded:Connect(function()
    -- Line: 1047
    -- upvalues: u404 (ref), u405 (ref), u402 (ref), flushRefresh (val)
    u404 = true
    u405 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

workspace.modifiers.ChildRemoved:Connect(function()
    -- Line: 1051
    -- upvalues: u404 (ref), u405 (ref), u402 (ref), flushRefresh (val)
    u404 = true
    u405 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

Players.PlayerRemoving:Connect(function(a1) -- Line: 1055; upvalues: u382 (val), u383 (val)
    local UserId = a1.UserId
    local v1 = u382[UserId]

    if v1 then
        v1:Destroy()

        u382[UserId] = nil
    end

    u383[UserId] = nil
end)

;(LocalPlayer:GetAttributeChangedSignal("creator")):Connect(function()
    -- Line: 1059
    -- upvalues: u403 (ref), u402 (ref), flushRefresh (val)
    u403 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

;(LocalPlayer:GetAttributeChangedSignal("ready_challenge")):Connect(function()
    -- Line: 1063
    -- upvalues: u403 (ref), u402 (ref), flushRefresh (val)
    u403 = true

    if u402 then
        return
    end

    u402 = true
    task.defer(flushRefresh)
end)

local function addFriendEntry(a1, a2, a3, a4, a5, a6)
    -- Line: 1067
    -- upvalues: template_3 (val), trySetText (val), InviteFriend (val)
    if a6 then
        if a6[a2] then
            return
        end

        a6[a2] = true
    end

    local v1 = template_3:Clone()
    v1.Name = tostring(a3 or a2)
    v1.Visible = true
    local v2 = "rbxthumb://type=AvatarHeadShot&id=" .. (tostring(a2)) .. "&w=420&h=420"
    local img = v1:FindFirstChild("img", true)

    if img and img:IsA("ImageLabel") then
        img.Image = tostring(v2)
    end

    trySetText(v1, "user", (tostring(a3 or "?")) .. " (@" .. (tostring(a4 or a3 or "?")) .. ")")
    trySetText(v1, "displayname", (tostring(a4 or a3 or "?")))

    local status = v1:FindFirstChild("status", true)

    if status then
        if status:IsA("TextLabel") or status:IsA("TextButton") then
            if not a5 then
                status.Text = "Online"
                status.TextColor3 = Color3.fromRGB(180, 180, 180)
            else
                status.Text = "In Game"
                status.TextColor3 = Color3.fromRGB(120, 220, 130)
            end
        end
    end

    local inv = v1:FindFirstChild("inv")

    if inv and inv:IsA("GuiButton") then
        inv.MouseButton1Click:Connect(function() -- Line: 1096; upvalues: InviteFriend (upval), a2 (val), inv (val)
            if InviteFriend then
                InviteFriend:FireServer(a2)
            end

            inv.AutoButtonColor = false

            if inv:IsA("TextButton") then
                inv.Text = "Invited"
            end
        end)
    end

    v1.Parent = a1
end

local u527 = {
    {
        VisitorId = 1,
        UserId = 1,
        UserName = "friend_one",
        DisplayName = "FriendOne",
        IsOnline = true,
        PlaceId = 9888455725,
    },
    {
        VisitorId = 2,
        UserId = 2,
        UserName = "friend_two",
        DisplayName = "FriendTwo",
        IsOnline = true,
        PlaceId = 6608498361,
    },
    {
        VisitorId = 3,
        UserId = 3,
        UserName = "friend_three",
        DisplayName = "FriendThree",
        IsOnline = true,
        GameId = 9888455725,
    },
    {
        VisitorId = 4,
        UserId = 4,
        UserName = "friend_four",
        DisplayName = "FriendFour",
        IsOnline = true,
        PlaceId = 6608498361,
    },
    {
        VisitorId = 5,
        UserId = 5,
        UserName = "friend_five",
        DisplayName = "FriendFive",
        IsOnline = true,
        PlaceId = 9888455725,
    },
    {
        VisitorId = 6,
        UserId = 6,
        UserName = "other_game",
        DisplayName = "OtherGame",
        IsOnline = true,
        PlaceId = 1234567890,
    },
    {
        VisitorId = 7,
        UserId = 7,
        UserName = "offline_friend",
        DisplayName = "OfflineFriend",
        IsOnline = false,
        PlaceId = 9888455725,
    },
}
local u535 = 0

local function v9()
    -- Line: 1171
    -- upvalues: u535 (ref), RunService (val), u527 (val), LocalPlayer (val), friends (val), u193 (val), friends_2 (val)
    -- upvalues: clearChildrenExceptTemplate (val), addFriendEntry (val)
    u535 = u535 + 1
    local u2 = u535

    task.spawn(function()
        -- Line: 1175
        -- upvalues: RunService (upval), u527 (upval), LocalPlayer (upval), u2 (val), u535 (upval), friends (upval)
        -- upvalues: u193 (upval), friends_2 (upval), clearChildrenExceptTemplate (upval), addFriendEntry (upval)
        local DisplayName, UserName, VisitorId, VisitorId_2, err, success, v1, v2, v3, v4, v5
        local v6 = nil

        if RunService:IsStudio() then
            if u2 ~= u535 then
                return
            end

            v1 = {}
            v3 = {}

            for i6, n in ipairs(u527) do
                VisitorId_2 = n.VisitorId or n.UserId

                if n.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                    v5 = tonumber(n.PlaceId)
                    v2 = tonumber(n.GameId)

                    if not v5 then
                        if v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, n)
                        end
                    elseif u193[v5] or v2 and u193[v2] then
                        v3[VisitorId_2] = true
                        table.insert(v1, n)
                    end
                end
            end

            friends.Text = ("Invite (%d)"):format(#v1)

            if friends_2.Visible then
                clearChildrenExceptTemplate(friends_2, "template")

                v3 = {}

                for i7, m in ipairs(v1) do
                    v4 = addFriendEntry
                    VisitorId = m.VisitorId or m.UserId
                    UserName = m.UserName
                    DisplayName = m.DisplayName or m.UserName

                    v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                end
            end

            return
        end

        v1 = 0

        while true do
            v1 = v1 + 1
            success, err = pcall(function() -- Line: 1184; upvalues: LocalPlayer (upval)
                return LocalPlayer:GetFriendsOnline(200)
            end)

            if not success then
                if not success then
                    warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                end

                if v1 < 3 then
                    task.wait(v1 * 0.5)
                end

                if not (v1 >= 3) then
                    continue
                end

                if type(v6) ~= "table" then
                    if u2 == u535 then
                        friends.Text = "Invite (0)"
                    end

                    return
                end

                if u2 ~= u535 then
                    return
                end

                v1 = {}
                v3 = {}

                for i, v in ipairs(v6) do
                    VisitorId_2 = v.VisitorId or v.UserId

                    if v.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                        v5 = tonumber(v.PlaceId)
                        v2 = tonumber(v.GameId)

                        if not v5 then
                            if v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, v)
                            end
                        elseif u193[v5] or v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, v)
                        end
                    end
                end

                friends.Text = ("Invite (%d)"):format(#v1)

                if friends_2.Visible then
                    clearChildrenExceptTemplate(friends_2, "template")

                    v3 = {}

                    for i2, i3 in ipairs(v1) do
                        v4 = addFriendEntry
                        VisitorId = i3.VisitorId or i3.UserId
                        UserName = i3.UserName
                        DisplayName = i3.DisplayName or i3.UserName

                        v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                    end
                end

                return
            end

            if type(err) ~= "table" then
                if not success then
                    warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                end

                if v1 < 3 then
                    task.wait(v1 * 0.5)
                end

                if not (v1 >= 3) then
                    continue
                end
            else
                v6 = err
            end

            if type(v6) ~= "table" then
                if u2 == u535 then
                    friends.Text = "Invite (0)"
                end

                return
            end

            if u2 ~= u535 then
                return
            end

            v1 = {}
            v3 = {}

            for i4, j in ipairs(v6) do
                VisitorId_2 = j.VisitorId or j.UserId

                if j.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                    v5 = tonumber(j.PlaceId)
                    v2 = tonumber(j.GameId)

                    if not v5 then
                        if v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, j)
                        end
                    elseif u193[v5] or v2 and u193[v2] then
                        v3[VisitorId_2] = true
                        table.insert(v1, j)
                    end
                end
            end

            friends.Text = ("Invite (%d)"):format(#v1)

            if friends_2.Visible then
                clearChildrenExceptTemplate(friends_2, "template")

                v3 = {}

                for i5, k2 in ipairs(v1) do
                    v4 = addFriendEntry
                    VisitorId = k2.VisitorId or k2.UserId
                    UserName = k2.UserName
                    DisplayName = k2.DisplayName or k2.UserName

                    v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                end
            end

            return
        end
    end)
end

if not search:IsA("TextBox") then
    TextBox = search:FindFirstChildWhichIsA("TextBox", true)
else
    TextBox = search

    if not TextBox then
        TextBox = search:FindFirstChildWhichIsA("TextBox", true)
    end
end

local function renderSearchResults(a1)
    -- Line: 1239
    -- upvalues: u535 (ref), clearChildrenExceptTemplate (val), friends_2 (val), friends (val), u193 (val)
    -- upvalues: addFriendEntry (val)
    local VisitorId, v1, v2
    u535 = u535 + 1

    clearChildrenExceptTemplate(friends_2, "template")

    if type(a1) ~= "table" then
        friends.Text = "Invite (0)"
        return
    end

    local v3 = 0
    local v4 = {}

    for i, v in ipairs(a1) do
        v1 = tonumber(v.PlaceId)
        v2 = tonumber(v.GameId)

        if not v1 then
            if v2 and u193[v2] then
                VisitorId = v.VisitorId or v.UserId

                if VisitorId and not v4[VisitorId] then
                    addFriendEntry(friends_2, VisitorId, v.UserName, v.DisplayName or v.UserName, true, v4)

                    v3 = v3 + 1
                end
            end
        elseif u193[v1] or v2 and u193[v2] then
            VisitorId = v.VisitorId or v.UserId

            if VisitorId and not v4[VisitorId] then
                addFriendEntry(friends_2, VisitorId, v.UserName, v.DisplayName or v.UserName, true, v4)

                v3 = v3 + 1
            end
        end
    end

    friends.Text = ("Invite (%d)"):format(v3)
end

if TextBox and TextBox:IsA("TextBox") then
    TextBox.FocusLost:Connect(function(a1)
        -- Line: 1263
        -- upvalues: TextBox (val), u535 (ref), RunService (val), u527 (val), LocalPlayer (val), friends (val)
        -- upvalues: u193 (val), friends_2 (val), clearChildrenExceptTemplate (val), addFriendEntry (val)
        -- upvalues: search_friends (val), Notification (val), Notifications (val), renderSearchResults (val)
        local u15

        if not a1 then
            return
        end

        if not TextBox.Text then
            u15 = ""
        else
            u15 = (TextBox.Text:gsub("^%s+", "")):gsub("%s+$", "")

            if not u15 then
                u15 = ""
            end
        end

        if u15 == "" then
            u535 = u535 + 1
            local u19 = u535

            task.spawn(function()
                -- Line: 1175
                -- upvalues: RunService (upval), u527 (upval), LocalPlayer (upval), u19 (val), u535 (upval)
                -- upvalues: friends (upval), u193 (upval), friends_2 (upval), clearChildrenExceptTemplate (upval)
                -- upvalues: addFriendEntry (upval)
                local DisplayName, UserName, VisitorId, VisitorId_2, err, success, v1, v2, v3, v4, v5
                local v6 = nil

                if RunService:IsStudio() then
                    if u19 ~= u535 then
                        return
                    end

                    v1 = {}
                    v3 = {}

                    for i6, n in ipairs(u527) do
                        VisitorId_2 = n.VisitorId or n.UserId

                        if n.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                            v5 = tonumber(n.PlaceId)
                            v2 = tonumber(n.GameId)

                            if not v5 then
                                if v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, n)
                                end
                            elseif u193[v5] or v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, n)
                            end
                        end
                    end

                    friends.Text = ("Invite (%d)"):format(#v1)

                    if friends_2.Visible then
                        clearChildrenExceptTemplate(friends_2, "template")

                        v3 = {}

                        for i7, m in ipairs(v1) do
                            v4 = addFriendEntry
                            VisitorId = m.VisitorId or m.UserId
                            UserName = m.UserName
                            DisplayName = m.DisplayName or m.UserName

                            v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                        end
                    end

                    return
                end

                v1 = 0

                while true do
                    v1 = v1 + 1
                    success, err = pcall(function() -- Line: 1184; upvalues: LocalPlayer (upval)
                        return LocalPlayer:GetFriendsOnline(200)
                    end)

                    if not success then
                        if not success then
                            warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                        end

                        if v1 < 3 then
                            task.wait(v1 * 0.5)
                        end

                        if not (v1 >= 3) then
                            continue
                        end

                        if type(v6) ~= "table" then
                            if u19 == u535 then
                                friends.Text = "Invite (0)"
                            end

                            return
                        end

                        if u19 ~= u535 then
                            return
                        end

                        v1 = {}
                        v3 = {}

                        for i, v in ipairs(v6) do
                            VisitorId_2 = v.VisitorId or v.UserId

                            if v.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                                v5 = tonumber(v.PlaceId)
                                v2 = tonumber(v.GameId)

                                if not v5 then
                                    if v2 and u193[v2] then
                                        v3[VisitorId_2] = true
                                        table.insert(v1, v)
                                    end
                                elseif u193[v5] or v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, v)
                                end
                            end
                        end

                        friends.Text = ("Invite (%d)"):format(#v1)

                        if friends_2.Visible then
                            clearChildrenExceptTemplate(friends_2, "template")

                            v3 = {}

                            for i2, i3 in ipairs(v1) do
                                v4 = addFriendEntry
                                VisitorId = i3.VisitorId or i3.UserId
                                UserName = i3.UserName
                                DisplayName = i3.DisplayName or i3.UserName

                                v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                            end
                        end

                        return
                    end

                    if type(err) ~= "table" then
                        if not success then
                            warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                        end

                        if v1 < 3 then
                            task.wait(v1 * 0.5)
                        end

                        if not (v1 >= 3) then
                            continue
                        end
                    else
                        v6 = err
                    end

                    if type(v6) ~= "table" then
                        if u19 == u535 then
                            friends.Text = "Invite (0)"
                        end

                        return
                    end

                    if u19 ~= u535 then
                        return
                    end

                    v1 = {}
                    v3 = {}

                    for i4, j in ipairs(v6) do
                        VisitorId_2 = j.VisitorId or j.UserId

                        if j.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                            v5 = tonumber(j.PlaceId)
                            v2 = tonumber(j.GameId)

                            if not v5 then
                                if v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, j)
                                end
                            elseif u193[v5] or v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, j)
                            end
                        end
                    end

                    friends.Text = ("Invite (%d)"):format(#v1)

                    if friends_2.Visible then
                        clearChildrenExceptTemplate(friends_2, "template")

                        v3 = {}

                        for i5, k2 in ipairs(v1) do
                            v4 = addFriendEntry
                            VisitorId = k2.VisitorId or k2.UserId
                            UserName = k2.UserName
                            DisplayName = k2.DisplayName or k2.UserName

                            v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                        end
                    end

                    return
                end
            end)

            return
        end

        if not search_friends then
            Notification.New(
                Notifications,
                "Search unavailable",
                true,
                {TextColor3 = Color3.fromRGB(255, 28, 28)}
            )
            return
        end

        u535 = u535 + 1
        clearChildrenExceptTemplate(friends_2, "template")

        friends.Text = "Searching..."
        task.spawn(function()
            -- Line: 1287
            -- upvalues: search_friends (upval), u15 (val), friends (upval), renderSearchResults (upval)
            local v1, v2

            if not search_friends:IsA("RemoteFunction") then
                search_friends:FireServer(u15)

                v1 = true
                v2 = nil
            else
                local success, err = pcall(function() -- Line: 1290; upvalues: search_friends (upval), u15 (upval)
                    return search_friends:InvokeServer(u15)
                end)
                v1 = success
                v2 = err
            end

            if v1 then
                renderSearchResults(v2)
                return
            end

            warn("[friends] search_friends failed:", v2)

            friends.Text = "Invite (0)"
        end)
    end)
end

local u592 = {{name = "overview", btn = v3, page = u61}, {name = "friends", btn = friends, page = friends_2}}

local function setPage(a1)
    -- Line: 1312
    -- upvalues: u592 (val), u207 (val), u202 (val), u212 (val), u217 (val), u403 (ref), u404 (ref), u405 (ref)
    -- upvalues: u402 (ref), flushRefresh (val), search (val), u535 (ref), RunService (val), u527 (val)
    -- upvalues: LocalPlayer (val), friends (val), u193 (val), friends_2 (val), clearChildrenExceptTemplate (val)
    -- upvalues: addFriendEntry (val)
    local v1
    local v2 = a1

    for i, v in ipairs(u592) do
        v1 = v.name == v2
        v.page.Visible = v1

        if v.btn:IsA("GuiObject") then
            v.btn.BackgroundColor3 = if not v1 then
                not (v.btn.Name ~= "friends") and u212 or u217
            else
                not (v.btn.Name ~= "friends") and u207
                    or u202 or not (v.btn.Name ~= "friends") and u212 or u217
        end
    end

    if v2 ~= "overview" then
        if v2 == "friends" then
            u535 = u535 + 1
            local u26 = u535

            task.spawn(function()
                -- Line: 1175
                -- upvalues: RunService (upval), u527 (upval), LocalPlayer (upval), u26 (val), u535 (upval)
                -- upvalues: friends (upval), u193 (upval), friends_2 (upval), clearChildrenExceptTemplate (upval)
                -- upvalues: addFriendEntry (upval)
                local DisplayName, UserName, VisitorId, VisitorId_2, err, success, v1, v2, v3, v4, v5
                local v6 = nil

                if RunService:IsStudio() then
                    if u26 ~= u535 then
                        return
                    end

                    v1 = {}
                    v3 = {}

                    for i6, n in ipairs(u527) do
                        VisitorId_2 = n.VisitorId or n.UserId

                        if n.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                            v5 = tonumber(n.PlaceId)
                            v2 = tonumber(n.GameId)

                            if not v5 then
                                if v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, n)
                                end
                            elseif u193[v5] or v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, n)
                            end
                        end
                    end

                    friends.Text = ("Invite (%d)"):format(#v1)

                    if friends_2.Visible then
                        clearChildrenExceptTemplate(friends_2, "template")

                        v3 = {}

                        for i7, m in ipairs(v1) do
                            v4 = addFriendEntry
                            VisitorId = m.VisitorId or m.UserId
                            UserName = m.UserName
                            DisplayName = m.DisplayName or m.UserName

                            v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                        end
                    end

                    return
                end

                v1 = 0

                while true do
                    v1 = v1 + 1
                    success, err = pcall(function() -- Line: 1184; upvalues: LocalPlayer (upval)
                        return LocalPlayer:GetFriendsOnline(200)
                    end)

                    if not success then
                        if not success then
                            warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                        end

                        if v1 < 3 then
                            task.wait(v1 * 0.5)
                        end

                        if not (v1 >= 3) then
                            continue
                        end

                        if type(v6) ~= "table" then
                            if u26 == u535 then
                                friends.Text = "Invite (0)"
                            end

                            return
                        end

                        if u26 ~= u535 then
                            return
                        end

                        v1 = {}
                        v3 = {}

                        for i, v in ipairs(v6) do
                            VisitorId_2 = v.VisitorId or v.UserId

                            if v.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                                v5 = tonumber(v.PlaceId)
                                v2 = tonumber(v.GameId)

                                if not v5 then
                                    if v2 and u193[v2] then
                                        v3[VisitorId_2] = true
                                        table.insert(v1, v)
                                    end
                                elseif u193[v5] or v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, v)
                                end
                            end
                        end

                        friends.Text = ("Invite (%d)"):format(#v1)

                        if friends_2.Visible then
                            clearChildrenExceptTemplate(friends_2, "template")

                            v3 = {}

                            for i2, i3 in ipairs(v1) do
                                v4 = addFriendEntry
                                VisitorId = i3.VisitorId or i3.UserId
                                UserName = i3.UserName
                                DisplayName = i3.DisplayName or i3.UserName

                                v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                            end
                        end

                        return
                    end

                    if type(err) ~= "table" then
                        if not success then
                            warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                        end

                        if v1 < 3 then
                            task.wait(v1 * 0.5)
                        end

                        if not (v1 >= 3) then
                            continue
                        end
                    else
                        v6 = err
                    end

                    if type(v6) ~= "table" then
                        if u26 == u535 then
                            friends.Text = "Invite (0)"
                        end

                        return
                    end

                    if u26 ~= u535 then
                        return
                    end

                    v1 = {}
                    v3 = {}

                    for i4, j in ipairs(v6) do
                        VisitorId_2 = j.VisitorId or j.UserId

                        if j.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                            v5 = tonumber(j.PlaceId)
                            v2 = tonumber(j.GameId)

                            if not v5 then
                                if v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, j)
                                end
                            elseif u193[v5] or v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, j)
                            end
                        end
                    end

                    friends.Text = ("Invite (%d)"):format(#v1)

                    if friends_2.Visible then
                        clearChildrenExceptTemplate(friends_2, "template")

                        v3 = {}

                        for i5, k2 in ipairs(v1) do
                            v4 = addFriendEntry
                            VisitorId = k2.VisitorId or k2.UserId
                            UserName = k2.UserName
                            DisplayName = k2.DisplayName or k2.UserName

                            v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                        end
                    end

                    return
                end
            end)

            search.Visible = true
        end

        return
    end

    u403 = true
    u404 = true
    u405 = true

    if not u402 then
        u402 = true
        task.defer(flushRefresh)
    end

    search.Visible = false
end

for i2, i3 in ipairs(u592) do
    if i3.btn:IsA("GuiButton") then
        i3.btn.MouseButton1Click:Connect(function() -- Line: 1334; upvalues: setPage (val), i3 (val)
            setPage(i3.name)
        end)
    end
end

local v10 = _G

function v10.changepage(a1) -- Line: 1340; upvalues: setPage (val)
    setPage(a1)
end

local u665 = Color3.fromRGB(69, 113, 85)
local u670 = Color3.fromRGB(113, 66, 66)
local header4 = u61:WaitForChild("header4")
local challenge_maps = require(ReplicatedStorage:WaitForChild("challenge_maps"))
local changemap = u61:WaitForChild("changemap")
local u687 = nil

local function applyStartState(a1)
    -- Line: 1354
    -- upvalues: u87 (val), LocalPlayer (val), tier (val), header4 (val), challenge_maps (val), changemap (val)
    -- upvalues: start (val), u687 (ref), u665 (val), u670 (val)
    u87.Visible = LocalPlayer:GetAttribute("creator")
    tier.Visible = u87.Visible

    if workspace:GetAttribute("challenge_mode") then
        local t = header4.t
        local Attribute = workspace:GetAttribute("set_map")
        t.Text = ("%* Challenge // %*"):format(workspace:GetAttribute("challenge_mode") or "...", Attribute or "Default")
    else
        task.spawn(function() -- Line: 1359; upvalues: header4 (upval)
            repeat
                task.wait()
            until workspace:GetAttribute("challenge_mode")

            header4.t.Text = ("%* Challenge // "):format((workspace:GetAttribute("challenge_mode")) or "...")
        end)
    end

    if workspace:GetAttribute("challenge") and challenge_maps[workspace:GetAttribute("challenge")] then
        local Attribute_2 = LocalPlayer:GetAttribute("creator")
            and #challenge_maps[workspace:GetAttribute("challenge")] > 1
        changemap.Visible = Attribute_2
    end

    header4.t.Text = header4.t.Text:upper()

    if not start or u687 == a1 then
        return
    end

    u687 = a1

    if start:IsA("GuiObject") then
        start.BackgroundColor3 = a1 and u665 or u670
    end

    if start:IsA("GuiButton") then
        start.AutoButtonColor = a1
        start.Active = a1
        start.Selectable = a1
    end

    local bg = start:FindFirstChild("bg")

    if bg then
        local good = bg:FindFirstChild("good")
        local bad = bg:FindFirstChild("bad")

        if good and good:IsA("GuiObject") then
            good.Visible = a1
        end

        if bad and bad:IsA("GuiObject") then
            bad.Visible = not a1
        end
    end
end

applyStartState(false)

changemap.MouseButton1Click:Connect(function()
    -- Line: 1405
    -- upvalues: LocalPlayer (val), changemap (val), Other (val)
    if not LocalPlayer:GetAttribute("creator") then
        changemap.Visible = false
        return
    end

    Other.map.Visible = true
end)

u87.MouseButton1Click:Connect(function()
    -- Line: 1410
    -- upvalues: LocalPlayer (val), u87 (val), u224 (ref), ReplicatedStorage (val)
    if workspace:GetAttribute("game_ready") then
        return
    end

    if not LocalPlayer:GetAttribute("creator") then
        u87.Visible = false
        return
    end

    u224 = not u224
    u87.bg.on.Enabled = not u224
    u87.bg.off.Enabled = u224

    if not u224 then
        u87.BackgroundColor3 = Color3.fromRGB(113, 40, 40)
        u87.Text = "PRIVATE LOBBY"
    else
        u87.BackgroundColor3 = Color3.fromRGB(56, 113, 49)
        u87.Text = "PUBLIC LOBBY"
    end

    ReplicatedStorage.updserver:FireServer(u224)
end)

tier.FocusLost:Connect(function() -- Line: 1430; upvalues: LocalPlayer (val), tier (val), ReplicatedStorage (val)
    if workspace:GetAttribute("game_ready") then
        return
    end

    if not LocalPlayer:GetAttribute("creator") then
        tier.Visible = false
        return
    end

    local Text = tier.Text
    local v1 = tonumber(Text)

    if #Text ~= 0 and Text ~= "0" then
        if v1 and v1 >= 1 and v1 <= 12 and v1 % 1 == 0 then
            tier.Text = tostring(v1)
            ReplicatedStorage.updtier:FireServer(v1)

            return
        end

        tier.Text = ""
        ReplicatedStorage.updtier:FireServer(nil)

        return
    end

    tier.Text = ""
    ReplicatedStorage.updtier:FireServer(nil)
end)

task.spawn(function() -- Line: 1449; upvalues: applyStartState (val)
    while task.wait(0.2) do
        if workspace:GetAttribute("game_ready") then
            break
        end

        applyStartState(#workspace.modifiers:GetChildren() >= 3)
    end
end)

setPage("overview")

u535 = u535 + 1
local u721 = u535

task.spawn(function()
    -- Line: 1175
    -- upvalues: RunService (val), u527 (val), LocalPlayer (val), u721 (val), u535 (ref), friends (val), u193 (val)
    -- upvalues: friends_2 (val), clearChildrenExceptTemplate (val), addFriendEntry (val)
    local VisitorId_2, err, success, v1, v2, v3, v4
    local v5 = nil

    if RunService:IsStudio() then
        if u721 ~= u535 then
            return
        end

        v1 = {}
        v3 = {}

        for i6, n in ipairs(u527) do
            VisitorId_2 = n.VisitorId or n.UserId

            if n.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                v4 = tonumber(n.PlaceId)
                v2 = tonumber(n.GameId)

                if not v4 then
                    if v2 and u193[v2] then
                        v3[VisitorId_2] = true
                        table.insert(v1, n)
                    end
                elseif u193[v4] or v2 and u193[v2] then
                    v3[VisitorId_2] = true
                    table.insert(v1, n)
                end
            end
        end

        friends.Text = ("Invite (%d)"):format(#v1)

        if friends_2.Visible then
            clearChildrenExceptTemplate(friends_2, "template")

            v3 = {}

            for i7, m in ipairs(v1) do
                addFriendEntry(friends_2, m.VisitorId or m.UserId, m.UserName, m.DisplayName or m.UserName, true, v3)
            end
        end

        return
    end

    v1 = 0

    while true do
        v1 = v1 + 1
        success, err = pcall(function() -- Line: 1184; upvalues: LocalPlayer (upval)
            return LocalPlayer:GetFriendsOnline(200)
        end)

        if not success then
            if not success then
                warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
            end

            if v1 < 3 then
                task.wait(v1 * 0.5)
            end

            if not (v1 >= 3) then
                continue
            end

            if type(v5) ~= "table" then
                if u721 == u535 then
                    friends.Text = "Invite (0)"
                end

                return
            end

            if u721 ~= u535 then
                return
            end

            v1 = {}
            v3 = {}

            for i, v in ipairs(v5) do
                VisitorId_2 = v.VisitorId or v.UserId

                if v.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                    v4 = tonumber(v.PlaceId)
                    v2 = tonumber(v.GameId)

                    if not v4 then
                        if v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, v)
                        end
                    elseif u193[v4] or v2 and u193[v2] then
                        v3[VisitorId_2] = true
                        table.insert(v1, v)
                    end
                end
            end

            friends.Text = ("Invite (%d)"):format(#v1)

            if friends_2.Visible then
                clearChildrenExceptTemplate(friends_2, "template")

                v3 = {}

                for i2, i3 in ipairs(v1) do
                    addFriendEntry(friends_2, i3.VisitorId or i3.UserId, i3.UserName, i3.DisplayName or i3.UserName, true, v3)
                end
            end

            return
        end

        if type(err) ~= "table" then
            if not success then
                warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
            end

            if v1 < 3 then
                task.wait(v1 * 0.5)
            end

            if not (v1 >= 3) then
                continue
            end
        else
            v5 = err
        end

        if type(v5) ~= "table" then
            if u721 == u535 then
                friends.Text = "Invite (0)"
            end

            return
        end

        if u721 ~= u535 then
            return
        end

        v1 = {}
        v3 = {}

        for i4, j in ipairs(v5) do
            VisitorId_2 = j.VisitorId or j.UserId

            if j.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                v4 = tonumber(j.PlaceId)
                v2 = tonumber(j.GameId)

                if not v4 then
                    if v2 and u193[v2] then
                        v3[VisitorId_2] = true
                        table.insert(v1, j)
                    end
                elseif u193[v4] or v2 and u193[v2] then
                    v3[VisitorId_2] = true
                    table.insert(v1, j)
                end
            end
        end

        friends.Text = ("Invite (%d)"):format(#v1)

        if friends_2.Visible then
            clearChildrenExceptTemplate(friends_2, "template")

            v3 = {}

            for i5, k2 in ipairs(v1) do
                addFriendEntry(friends_2, k2.VisitorId or k2.UserId, k2.UserName, k2.DisplayName or k2.UserName, true, v3)
            end
        end

        return
    end
end)

task.spawn(function()
    -- Line: 1460
    -- upvalues: u535 (ref), RunService (val), u527 (val), LocalPlayer (val), friends (val), u193 (val), friends_2 (val)
    -- upvalues: clearChildrenExceptTemplate (val), addFriendEntry (val)
    while task.wait(5) do
        if workspace:GetAttribute("game_ready") then
            break
        end

        u535 = u535 + 1
        local u10 = u535

        task.spawn(function()
            -- Line: 1175
            -- upvalues: RunService (upval), u527 (upval), LocalPlayer (upval), u10 (val), u535 (upval), friends (upval)
            -- upvalues: u193 (upval), friends_2 (upval), clearChildrenExceptTemplate (upval), addFriendEntry (upval)
            local DisplayName, UserName, VisitorId, VisitorId_2, err, success, v1, v2, v3, v4, v5
            local v6 = nil

            if RunService:IsStudio() then
                if u10 ~= u535 then
                    return
                end

                v1 = {}
                v3 = {}

                for i6, n in ipairs(u527) do
                    VisitorId_2 = n.VisitorId or n.UserId

                    if n.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                        v5 = tonumber(n.PlaceId)
                        v2 = tonumber(n.GameId)

                        if not v5 then
                            if v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, n)
                            end
                        elseif u193[v5] or v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, n)
                        end
                    end
                end

                friends.Text = ("Invite (%d)"):format(#v1)

                if friends_2.Visible then
                    clearChildrenExceptTemplate(friends_2, "template")

                    v3 = {}

                    for i7, m in ipairs(v1) do
                        v4 = addFriendEntry
                        VisitorId = m.VisitorId or m.UserId
                        UserName = m.UserName
                        DisplayName = m.DisplayName or m.UserName

                        v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                    end
                end

                return
            end

            v1 = 0

            while true do
                v1 = v1 + 1
                success, err = pcall(function() -- Line: 1184; upvalues: LocalPlayer (upval)
                    return LocalPlayer:GetFriendsOnline(200)
                end)

                if not success then
                    if not success then
                        warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                    end

                    if v1 < 3 then
                        task.wait(v1 * 0.5)
                    end

                    if not (v1 >= 3) then
                        continue
                    end

                    if type(v6) ~= "table" then
                        if u10 == u535 then
                            friends.Text = "Invite (0)"
                        end

                        return
                    end

                    if u10 ~= u535 then
                        return
                    end

                    v1 = {}
                    v3 = {}

                    for i, v in ipairs(v6) do
                        VisitorId_2 = v.VisitorId or v.UserId

                        if v.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                            v5 = tonumber(v.PlaceId)
                            v2 = tonumber(v.GameId)

                            if not v5 then
                                if v2 and u193[v2] then
                                    v3[VisitorId_2] = true
                                    table.insert(v1, v)
                                end
                            elseif u193[v5] or v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, v)
                            end
                        end
                    end

                    friends.Text = ("Invite (%d)"):format(#v1)

                    if friends_2.Visible then
                        clearChildrenExceptTemplate(friends_2, "template")

                        v3 = {}

                        for i2, i3 in ipairs(v1) do
                            v4 = addFriendEntry
                            VisitorId = i3.VisitorId or i3.UserId
                            UserName = i3.UserName
                            DisplayName = i3.DisplayName or i3.UserName

                            v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                        end
                    end

                    return
                end

                if type(err) ~= "table" then
                    if not success then
                        warn("[friends] GetFriendsOnline attempt " .. v1 .. " failed:", err)
                    end

                    if v1 < 3 then
                        task.wait(v1 * 0.5)
                    end

                    if not (v1 >= 3) then
                        continue
                    end
                else
                    v6 = err
                end

                if type(v6) ~= "table" then
                    if u10 == u535 then
                        friends.Text = "Invite (0)"
                    end

                    return
                end

                if u10 ~= u535 then
                    return
                end

                v1 = {}
                v3 = {}

                for i4, j in ipairs(v6) do
                    VisitorId_2 = j.VisitorId or j.UserId

                    if j.IsOnline and VisitorId_2 and not v3[VisitorId_2] then
                        v5 = tonumber(j.PlaceId)
                        v2 = tonumber(j.GameId)

                        if not v5 then
                            if v2 and u193[v2] then
                                v3[VisitorId_2] = true
                                table.insert(v1, j)
                            end
                        elseif u193[v5] or v2 and u193[v2] then
                            v3[VisitorId_2] = true
                            table.insert(v1, j)
                        end
                    end
                end

                friends.Text = ("Invite (%d)"):format(#v1)

                if friends_2.Visible then
                    clearChildrenExceptTemplate(friends_2, "template")

                    v3 = {}

                    for i5, k2 in ipairs(v1) do
                        v4 = addFriendEntry
                        VisitorId = k2.VisitorId or k2.UserId
                        UserName = k2.UserName
                        DisplayName = k2.DisplayName or k2.UserName

                        v4(friends_2, VisitorId, UserName, DisplayName, true, v3)
                    end
                end

                return
            end
        end)
    end
end)