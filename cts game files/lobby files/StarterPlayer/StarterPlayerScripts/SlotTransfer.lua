-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.SlotTransfer
-- Decompile time: 90.47 ms

local openFromButton
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local Theme = require((script.Parent:WaitForChild("GarageSkin")):WaitForChild("Theme"))
local Cards = require(script:WaitForChild("Cards"))
local Overlay = require(script:WaitForChild("Overlay"))
local u66 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u67 = {"A", "B", "C", "D", "E", "F"}
local u77 = Overlay.new(u66, Theme)
local u78 = {
    mode = "copy",
    source = 1,
    current = "A",
    shown = "A",
    busy = false,
    targets = {},
}
local u80 = 0
local u81 = {}
local u82 = {}
local u83 = {}
local u84 = nil
local u85 = nil
local u86 = nil
local u87 = nil
local u88 = nil
local u92 = setmetatable(
    {},
    {__mode = "k"}
)
local u93 = {}
local u94 = nil
local u96 = nil
local u97 = nil

local function round(a1) -- Line: 61
    return (math.floor(a1 + 0.5))
end

local function scaleOf(a1) -- Line: 65
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        Parent = Parent.Parent
    end

    return (math.max(v1, 0.01))
end

local function parts() -- Line: 78; upvalues: u66 (val), u67 (val)
    local Garage = u66:FindFirstChild("Garage")
    local Frame = Garage and Garage:FindFirstChild("Frame")
    local Center = Frame and Frame:FindFirstChild("Center")

    if Garage and Garage:IsA("ScreenGui") and Garage.Enabled and Frame and Center then
        local v1
        local v2 = {}
        local v3 = false

        for i = 1, 5 do
            v1 = Center:FindFirstChild("Slot" .. i)

            if v1 and v1:IsA("GuiObject") then
                v2[i] = v1
                v3 = true
            end
        end

        if not v3 then
            return nil
        end

        local Slider = Frame:FindFirstChild("Slider")
        local ImageLabel = Slider and Slider:FindFirstChild("ImageLabel")
        v3 = {}

        if ImageLabel then
            local v4

            for j, k in u67 do
                v4 = ImageLabel:FindFirstChild(k)

                if v4 and v4:IsA("GuiObject") then
                    v3[k] = v4
                end
            end
        end

        return {
            garage = Garage,
            frame = Frame,
            center = Center,
            slots = v2,
            picker = ImageLabel,
            letters = v3,
        }
    end

    return nil
end

local function visible(a1) -- Line: 111
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    local Enabled = false

    if Parent ~= nil then
        Enabled = Parent.Enabled
    end

    return Enabled
end

local function resting(a1) -- Line: 122; upvalues: visible (val)
    local v1 = false

    for i, j in a1.slots do
        if visible(j) then
            v1 = true

            if 0.001 < (math.abs(j.Size.Y.Scale - 3)) then
                return false
            end
        end
    end

    return v1
end

local function randomizing() -- Line: 135
    local v1 = true

    if _G.randomizebusy ~= true then
        v1 = workspace:GetAttribute("randomizing") == true
    end

    return v1
end

local function blocked() -- Line: 139
    local GARAGE_TUTORIAL_ACTIVE = _G.GARAGE_TUTORIAL_ACTIVE

    if not GARAGE_TUTORIAL_ACTIVE then
        GARAGE_TUTORIAL_ACTIVE = _G.testing

        if not GARAGE_TUTORIAL_ACTIVE then
            GARAGE_TUTORIAL_ACTIVE = _G.showing

            if not GARAGE_TUTORIAL_ACTIVE then
                GARAGE_TUTORIAL_ACTIVE = _G.showing5

                if not GARAGE_TUTORIAL_ACTIVE then
                    GARAGE_TUTORIAL_ACTIVE = _G.randomizeopen

                    if not GARAGE_TUTORIAL_ACTIVE then
                        GARAGE_TUTORIAL_ACTIVE = _G.infoopen

                        if not GARAGE_TUTORIAL_ACTIVE then
                            GARAGE_TUTORIAL_ACTIVE = _G.changelogsopen

                            if not GARAGE_TUTORIAL_ACTIVE then
                                GARAGE_TUTORIAL_ACTIVE = shared.invOpened

                                if not GARAGE_TUTORIAL_ACTIVE then
                                    GARAGE_TUTORIAL_ACTIVE = shared.cusOpened

                                    if not GARAGE_TUTORIAL_ACTIVE then
                                        GARAGE_TUTORIAL_ACTIVE = shared.DRFrameOpened

                                        if not GARAGE_TUTORIAL_ACTIVE then
                                            GARAGE_TUTORIAL_ACTIVE = true

                                            if _G.randomizebusy ~= true then
                                                GARAGE_TUTORIAL_ACTIVE = workspace:GetAttribute("randomizing")
                                                    == true
                                            end

                                            if not GARAGE_TUTORIAL_ACTIVE then
                                                GARAGE_TUTORIAL_ACTIVE = not workspace:GetAttribute("canswitchvehicles")
                                                    or workspace:GetAttribute("garage_concept_ui") == true
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return GARAGE_TUTORIAL_ACTIVE
end

local function mobile() -- Line: 155; upvalues: UserInputService (val)
    if _G.PLATFORM ~= nil then
        return _G.PLATFORM == "mobile"
    end

    return UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end

local function currentLetter() -- Line: 162; upvalues: u67 (val)
    local selectedslot = _G.selectedslot

    if typeof(selectedslot) == "string" and table.find(u67, selectedslot) then
        return selectedslot
    end

    return "A"
end

local function rectOf(a1) -- Line: 170; upvalues: u77 (val)
    local v1 = a1.AbsolutePosition - u77.screen.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize

    return {x = v1.X, y = v1.Y, w = AbsoluteSize.X, h = AbsoluteSize.Y}
end

local function union(a1, a2) -- Line: 176
    local v1 = math.min(a1.x, a2.x)
    local v2 = math.min(a1.y, a2.y)

    return {
        x = v1,
        y = v2,
        w = math.max(a1.x + a1.w, a2.x + a2.w) - v1,
        h = math.max(a1.y + a1.h, a2.y + a2.h) - v2,
    }
end

local function inside(a1, a2) -- Line: 181
    local v1 = false

    if a2 ~= nil then
        v1 = false

        if a2.x <= a1.X then
            v1 = false

            if a1.X <= a2.x + a2.w then
                v1 = false

                if a2.y <= a1.Y then
                    v1 = a1.Y <= a2.y + a2.h
                end
            end
        end
    end

    return v1
end

local function topLimit() -- Line: 185; upvalues: u66 (val), visible (val), u77 (val)
    local TopBar = u66:FindFirstChild("TopBar")
    local FrameBar = TopBar and TopBar:FindFirstChild("FrameBar")
    local v1 = 0

    if FrameBar then
        local AbsoluteSize, v2, v3, v4

        for i, j in {"FrameBarBG", "ViewServerButton"} do
            v2 = FrameBar:FindFirstChild(j)

            if v2 and v2:IsA("GuiObject") and visible(v2) then
                v4 = v2.AbsolutePosition - u77.screen.AbsolutePosition
                AbsoluteSize = v2.AbsoluteSize
                v3 = {x = v4.X, y = v4.Y, w = AbsoluteSize.X, h = AbsoluteSize.Y}
                v1 = math.max(v1, v3.y + v3.h)
            end
        end
    end

    return v1
end

local function geometry(a1) -- Line: 201; upvalues: u77 (val), visible (val), union (val), topLimit (val), u66 (val)
    local AbsoluteSize_6, v1, v2
    local AbsoluteSize = u77.screen.AbsoluteSize
    local v3 = {w = AbsoluteSize.X, h = AbsoluteSize.Y}
    v3.slots = {}
    v3.letters = {}
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a1.slots, v5, v6 do
        if visible(j) and 0 < j.AbsoluteSize.X then
            v2 = j.AbsolutePosition - u77.screen.AbsolutePosition
            AbsoluteSize_6 = j.AbsoluteSize
            v1 = {x = v2.X, y = v2.Y, w = AbsoluteSize_6.X, h = AbsoluteSize_6.Y}
            v3.slots[i] = v1
            v4 = v4 and union(v4, v1) or v1
        end
    end

    if v4 and not (v3.w <= 0) then
        local AbsoluteSize_4, AbsoluteSize_5, avoid, v8, v9, v10, v11, v12, v13
        v3.row = v4
        local v14 = nil
        v5 = nil
        local v15 = nil
        local v16 = nil

        for k, n in v7.slots, v15, v16 do
            v8 = {"test", "Randomize"}
            v9 = nil
            v10 = nil

            for m, i5 in v8, v9, v10 do
                v11 = n:FindFirstChild(i5)

                if v11 and v11:IsA("GuiObject") and 0 < v11.AbsoluteSize.Y then
                    v13 = v11.AbsolutePosition - u77.screen.AbsolutePosition
                    AbsoluteSize_5 = v11.AbsoluteSize
                    v12 = {
                        x = v13.X,
                        y = v13.Y,
                        w = AbsoluteSize_5.X,
                        h = AbsoluteSize_5.Y,
                    }

                    if v12.y + v12.h <= v4.y + 1 then
                        v14 = v14 and math.min(v14, v12.y) or v12.y
                        v5 = v5 and math.max(v5, v12.y + v12.h)
                            or v12.y + v12.h
                    end
                end
            end
        end

        v6 = math.clamp(math.floor(v4.h * 0.24 + 0.5), 24, 40)
        v15 = 5

        if v5 then
            v15 = math.max(2, v4.y - v5)
        end

        v5 = v4.y - v15
        v15 = v14 or v5 - v6

        if v5 - v15 < v6 then
            v15 = v5 - v6
        end

        v3.bar = {x = v4.x, y = v15, w = v4.w, h = v5 - v15}

        if v7.picker and visible(v7.picker) then
            local AbsoluteSize_3, letters_2, v17
            local picker = v7.picker
            v15 = picker.AbsolutePosition - u77.screen.AbsolutePosition
            local AbsoluteSize_2 = picker.AbsoluteSize
            v3.picker = {
                x = v15.X,
                y = v15.Y,
                w = AbsoluteSize_2.X,
                h = AbsoluteSize_2.Y,
            }

            for i6, i7 in v7.letters do
                if visible(i7) then
                    letters_2 = v3.letters
                    v5 = i7.AbsolutePosition - u77.screen.AbsolutePosition
                    AbsoluteSize_3 = i7.AbsoluteSize
                    v17 = {
                        x = v5.X,
                        y = v5.Y,
                        w = AbsoluteSize_3.X,
                        h = AbsoluteSize_3.Y,
                    }
                    letters_2[i6] = v17
                end
            end
        end

        v3.top = topLimit()
        v3.avoid = {}
        v4 = u66:FindFirstChild("TopBar")
        local FrameBar = v4 and v4:FindFirstChild("FrameBar")

        for i8, i9 in {
            v7.frame:FindFirstChild("Left"),
            v7.garage:FindFirstChild("PenSim"),
            v4 and v4:FindFirstChild("statcard"),
            v4 and v4:FindFirstChild("statcardtoggle"),
            FrameBar and FrameBar:FindFirstChild("ServersInfo"),
            FrameBar and FrameBar:FindFirstChild("DailyQuest"),
        } do
            if i9 and i9:IsA("GuiObject") and visible(i9) and 0 < i9.AbsoluteSize.X then
                avoid = v3.avoid
                v12 = i9.AbsolutePosition - u77.screen.AbsolutePosition
                AbsoluteSize_4 = i9.AbsoluteSize

                table.insert(
                    avoid,
                    {
                        x = v12.X,
                        y = v12.Y,
                        w = AbsoluteSize_4.X,
                        h = AbsoluteSize_4.Y,
                    }
                )
            end
        end

        return v3
    end

    return nil
end

local function exists(a1) -- Line: 267; upvalues: u78 (val)
    local v1 = true

    if u78.geo ~= nil then
        v1 = u78.geo.slots[a1] ~= nil
    end

    return v1
end

local function compatible(a1, a2) -- Line: 271
    return a1 == 5 == (a2 == 5)
end

local function selectable(a1, a2) -- Line: 275; upvalues: u78 (val)
    if a1 == u78.current and a2 == u78.source then
        return false
    end

    local v1 = u78.source == 5 == (a2 == 5)

    if v1 then
        v1 = true

        if u78.geo ~= nil then
            v1 = u78.geo.slots[a2] ~= nil
        end
    end

    return v1
end

local function droppable(a1) -- Line: 282; upvalues: u78 (val)
    local v1 = false

    if a1 ~= u78.source then
        v1 = u78.source == 5 == (a1 == 5)

        if v1 then
            v1 = true

            if u78.geo ~= nil then
                v1 = u78.geo.slots[a1] ~= nil
            end
        end
    end

    return v1
end

local function findTarget(a1, a2) -- Line: 286; upvalues: u78 (val)
    for i, j in u78.targets do
        if j[1] == a1 and j[2] == a2 then
            return i
        end
    end

    return nil
end

local function phrase(a1, a2, a3, a4, a5) -- Line: 295
    local v1
    local v2 = true

    if a4 ~= nil then
        v2 = a4 == a3
    end

    for i, j in a2 do
        if j[1] ~= a3 then
            v2 = false
        end
    end

    if #a2 == 0 then
        v1 = v2 and tostring(a5) or a3 .. a5
        return a1 .. " slot " .. v1
    end

    local v3 = table.clone(a2)
    table.sort(
        v3,
        function(a1, a2) -- Line: 306
            if a1[1] ~= a2[1] then
                return a1[1] < a2[1]
            end

            return a1[2] < a2[2]
        end
    )

    local v4 = {}
    v1 = nil
    local v5 = nil
    local v6 = a1

    for k, n in v3, v1, v5 do
        table.insert(v4, v2 and tostring(n[2]) or n[1] .. n[2])
    end

    if #v4 == 1 then
        return v6 .. " to slot " .. v4[1]
    end

    if #v4 > 4 then
        return v6 .. " to " .. #v4 .. " slots"
    end

    return v6 .. " to slots " .. table.concat(v4, ", ")
end

local function title() -- Line: 325; upvalues: u78 (val), phrase (val)
    if u78.note then
        return u78.note
    end

    return (phrase(if u78.mode ~= "copy" then "Swap" else "Copy", u78.targets, u78.current, u78.shown, u78.source))
end

local function cardState(a1) -- Line: 332; upvalues: u78 (val)
    local v1
    local v2 = {}

    if u78.shown ~= u78.current or a1 ~= u78.source then
        v1 = u78.source == 5 == (a1 == 5)

        if v1 then
            v1 = true

            if u78.geo ~= nil then
                v1 = u78.geo.slots[a1] ~= nil
            end
        end
    else
        v1 = false
    end

    v2.disabled = not v1

    for i, j in u78.targets do
        if j[1] == u78.shown and j[2] == a1 then
            v2.selected = i ~= nil
            v2.hover = u78.hoverCard == a1

            return v2
        end
    end

    v2.selected = false
    v2.hover = u78.hoverCard == a1

    return v2
end

local function u120()
    -- Line: 340
    -- upvalues: u78 (val), parts (val), geometry (val), u94 (ref), u77 (val), phrase (val), droppable (val)
    -- upvalues: cardState (val)
    if not u78.phase then
        return
    end

    local v1 = parts()
    local v2 = v1 and geometry(v1)

    if not v2 then
        u94()
        return
    end

    u78.geo = v2
    u77:layout(v2)

    local v3 = {
        phase = u78.phase,
        mode = u78.mode,
        source = u78.source,
        shown = u78.shown,
        hoverSlot = u78.hoverSlot,
        hoverLetter = u78.hoverLetter,
    }
    local note = if not u78.note then
        phrase(if u78.mode ~= "copy" then "Swap" else "Copy", u78.targets, u78.current, u78.shown, u78.source)
    else
        u78.note
    v3.title = note
    v3.canConfirm = #u78.targets > 0
    v3.busy = u78.busy
    v3.droppable = droppable
    v3.card = cardState

    u77:paint(v3)
end

local function getRemote() -- Line: 367; upvalues: u87 (ref), ReplicatedStorage (val)
    if u87 and u87.Parent then
        return u87
    end

    u87 = ReplicatedStorage:WaitForChild("SlotTransfer", 5)

    return u87
end

local function fetch(a1) -- Line: 375; upvalues: u83 (ref), u87 (ref), ReplicatedStorage (val)
    local v1

    if u83[a1] then
        return u83[a1]
    end

    if not u87 or not u87.Parent then
        u87 = ReplicatedStorage:WaitForChild("SlotTransfer", 5)
    end

    if not u87 then
        return nil
    end

    local success, err, v2 = pcall(v1.InvokeServer, v1, "peek", a1)

    if success and err and typeof(v2) == "table" then
        u83[a1] = v2
        return v2
    end

    return nil
end

local function fill(a1, a2, a3)
    -- Line: 391
    -- upvalues: u83 (ref), u87 (ref), ReplicatedStorage (val), u80 (ref), Cards (val)
    local v1

    if not u83[a1] then
        if not u87 or not u87.Parent then
            u87 = ReplicatedStorage:WaitForChild("SlotTransfer", 5)
        end

        local v2 = u87

        if v2 then
            local success, err, v3 = pcall(v2.InvokeServer, v2, "peek", a1)

            if not success or not err or typeof(v3) ~= "table" then
                v1 = nil
            else
                u83[a1] = v3
                v1 = v3
            end
        else
            v1 = nil
        end
    else
        v1 = u83[a1]
    end

    if v1 and u80 == a3 then
        local function alive() -- Line: 396; upvalues: u80 (upval), a3 (val)
            return u80 == a3
        end

        for i, j in a2 do
            local u61 = v1["slot" .. i]

            if typeof(u61) == "table" then
                task.spawn(function()
                    -- Line: 402
                    -- upvalues: j (val), Cards (upval), u61 (val), alive (val), u80 (upval), a3 (val)
                    local ViewportFrame = j.card:FindFirstChildOfClass("ViewportFrame")

                    if ViewportFrame then
                        Cards.build(ViewportFrame, u61, alive)
                    end

                    local pveonly = j.card:FindFirstChild("pveonly")

                    if pveonly and u80 == a3 then
                        pveonly.Visible = Cards.pve(u61)
                    end
                end)
            end
        end
    end
end

local function toggleTarget(a1) -- Line: 416; upvalues: u78 (val), u120 (ref)
    if u78.phase == "open" and not u78.busy then
        local v1
        local shown = u78.shown

        if shown ~= u78.current or a1 ~= u78.source then
            v1 = u78.source == 5 == (a1 == 5)

            if v1 then
                v1 = true

                if u78.geo ~= nil then
                    v1 = u78.geo.slots[a1] ~= nil
                end
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end

        for i, j in u78.targets do
            if j[1] == shown and j[2] == a1 then
                v1 = i

                if v1 then
                    table.remove(u78.targets, v1)
                elseif u78.mode ~= "swap" then
                    table.insert(
                        u78.targets,
                        {shown, a1}
                    )
                else
                    u78.targets = {{shown, a1}}
                end

                u78.note = nil
                u120()

                return
            end
        end

        v1 = nil

        if v1 then
            table.remove(u78.targets, v1)
        elseif u78.mode ~= "swap" then
            table.insert(
                u78.targets,
                {shown, a1}
            )
        else
            u78.targets = {{shown, a1}}
        end

        u78.note = nil
        u120()
    end
end

local function entryFor(a1, a2) -- Line: 436; upvalues: u77 (val), toggleTarget (val), u78 (val), u120 (ref)
    local v1 = {card = a2, deco = u77:decorate(a2)}

    if a2:IsA("GuiButton") then
        a2.Activated:Connect(function() -- Line: 439; upvalues: toggleTarget (upval), a1 (val)
            toggleTarget(a1)
        end)
    end

    a2.MouseEnter:Connect(function() -- Line: 443; upvalues: u78 (upval), a1 (val), u120 (upval)
        u78.hoverCard = a1
        u120()
    end)

    a2.MouseLeave:Connect(function() -- Line: 447; upvalues: u78 (upval), a1 (val), u120 (upval)
        if u78.hoverCard == a1 then
            u78.hoverCard = nil
        end

        u120()
    end)

    return v1
end

local function showLineup(a1)
    -- Line: 456
    -- upvalues: parts (val), u81 (ref), u82 (ref), u78 (val), entryFor (val), Cards (val), fill (val), u80 (ref)
    -- upvalues: u77 (val), u120 (ref)
    local v1
    local v2 = parts()

    if not v2 then
        return
    end

    local v3 = u81
    local v4 = u82[u78.shown] == v3
    u78.shown = a1
    u78.hoverCard = nil

    if a1 ~= u78.current then
        v1 = u82[a1]

        if not v1 then
            local pveonly, v5
            v1 = {}
            local v6 = nil
            local v7 = nil
            local v8 = a1

            for i, j in v2.slots, v6, v7 do
                v5 = Cards.shell(j)
                Cards.clear(v5)

                pveonly = v5:FindFirstChild("pveonly")

                if pveonly then
                    pveonly.Visible = false
                end

                v1[i] = (entryFor(i, v5))
            end

            u82[v8] = v1
            task.spawn(fill, v8, v1, u80)
        end
    else
        v1 = {}

        for k, n in v2.slots do
            v1[k] = (entryFor(k, Cards.shell(n)))
        end
    end

    u81 = v1
    u77:setCards(v1)

    if not v4 and v3 ~= v1 then
        for m, i5 in v3 do
            i5.card:Destroy()
        end
    end

    u120()
end

local function open(a1, a2, a3) -- Line: 498; upvalues: u78 (val), u77 (val), u96 (ref), showLineup (val)
    u78.phase = "open"
    u78.source = a1
    u78.targets = a3 and {a3} or {}
    u78.note = nil
    u78.busy = false
    u78.hoverSlot = nil
    u78.hoverLetter = nil

    u77:setPhase("open")
    u96()
    showLineup(a2)
end

function u94()
    -- Line: 511
    -- upvalues: u78 (val), u84 (ref), u80 (ref), u81 (ref), u77 (val), u82 (ref), u83 (ref), u97 (ref), u93 (val)
    if not u78.phase then
        return
    end

    u78.phase = nil
    u78.busy = false
    u78.targets = {}
    u78.note = nil
    u78.hoverSlot = nil
    u78.hoverLetter = nil
    u78.hoverCard = nil
    u84 = nil
    u80 = u80 + 1
    local v1 = u81
    u81 = {}

    u77:setCards({})

    for i, j in v1 do
        j.card:Destroy()
    end

    local v2 = nil
    local v3 = nil

    for k, n in u82, v2, v3 do
        for m, i5 in n do
            i5.card:Destroy()
        end
    end

    u82 = {}
    u83 = {}

    u77:setPhase(nil)
    u97()

    for i6, i7 in u93 do
        i7.sync()
    end
end

local function respawnVehicle() -- Line: 572; upvalues: TweenService (val), ReplicatedStorage (val)
    _G.canswitchslots = false
    _G.cantest = false

    task.delay(
        2,
        function() -- Line: 575
            _G.canswitchslots = true
            _G.cantest = true
        end
    )

    pcall(function() -- Line: 579; upvalues: TweenService (upval)
        workspace.VehiclesSim:ClearAllChildren()

        for i, j in workspace.VehiclesGarage:GetChildren() do
            if j:HasTag("fake") then
                j:Destroy()
            end
        end

        local ViewportF = workspace:FindFirstChild("ViewportF")
        local Shrapnel = ViewportF and ViewportF:FindFirstChild("Shrapnel")

        if Shrapnel then
            for k, n in Shrapnel:GetChildren() do
                if not n:IsA("Highlight") then
                    n:Destroy()
                end
            end
        end

        _G.pensim = false

        if _G.pensimstart then
            local v1 = TweenService
            local pensimstart = _G.pensimstart
            local i1 = _G.i1
            local v2 = {}
            local c1 = _G.canstartsim and _G.c1 or _G.c2
            v2.BackgroundColor3 = c1

            v1:Create(pensimstart, i1, v2):Play()

            _G.pensimstart.Text = "Start"
        end

        _G.clearpensim()
    end)

    local VehiclesGarage = workspace:FindFirstChild("VehiclesGarage")

    if VehiclesGarage and typeof(_G.xrayTank) == "function" then
        VehiclesGarage.ChildAdded:Once(function(a1) -- Line: 604
            pcall(_G.xrayTank, false, false, a1)
        end)
    end

    local selectedslot = shared.selectedslot
    local previousslot = shared.previousslot

    if selectedslot and previousslot then
        ReplicatedStorage.ChooseSlot:FireServer(selectedslot.Value, previousslot.Value, true)
    end
end

local function announce(a1, a2, a3)
    -- Line: 614
    -- upvalues: ReplicatedStorage (val), u66 (val), phrase (val), Theme (val)
    local v1 = false

    for i, j in a2 do
        if j[1] ~= a3 then
            v1 = true
        end
    end

    if not v1 then
        return
    end

    local Notification = ReplicatedStorage:FindFirstChild("Notification")
    local Notifications = u66:FindFirstChild("Notifications")
    local Notifications_2 = Notifications and Notifications:FindFirstChild("Notifications")

    if Notification and Notifications_2 then
        local success, err = pcall(require, Notification)

        if success and type(err) == "table" and err.New then
            pcall(
                err.New,
                Notifications_2,
                phrase(if a1 ~= "copy" then "Swapped" else "Copied", a2, a3),
                false,
                {TextColor3 = Theme.text}
            )
        end
    end
end

local function step()
    -- Line: 688
    -- upvalues: u78 (val), parts (val), resting (val), u94 (ref), CollectionService (val), UserInputService (val)
    -- upvalues: u84 (ref), u77 (val), u120 (ref)
    if not u78.phase then
        return
    end

    local v1 = parts()

    if v1 and resting(v1) then
        v1 = CollectionService:GetTagged("hoverinfo")[1]

        if v1 and v1:IsA("GuiObject") and v1.Visible then
            v1.Visible = false
        end

        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end

        if u78.phase == "drag" and u84 then
            local MouseLocation = UserInputService:GetMouseLocation()
            local geo = u78.geo
            u78.hoverSlot = nil
            u78.hoverLetter = nil

            if geo then
                local X, X_2, Y, Y_2, v2
                local v3 = nil
                local v4 = nil

                for i, j in geo.slots, v3, v4 do
                    v2 = false

                    if j ~= nil then
                        v2 = false
                        X_2 = MouseLocation.X

                        if j.x <= X_2 then
                            v2 = false

                            if MouseLocation.X <= j.x + j.w then
                                v2 = false
                                Y_2 = MouseLocation.Y

                                if j.y <= Y_2 then
                                    v2 = MouseLocation.Y <= j.y + j.h
                                end
                            end
                        end
                    end

                    if v2 then
                        u78.hoverSlot = i
                    end
                end

                v3 = nil
                v4 = nil

                for k, n in geo.letters, v3, v4 do
                    v2 = false

                    if n ~= nil then
                        v2 = false
                        X = MouseLocation.X

                        if n.x <= X then
                            v2 = false

                            if MouseLocation.X <= n.x + n.w then
                                v2 = false
                                Y = MouseLocation.Y

                                if n.y <= Y then
                                    v2 = MouseLocation.Y <= n.y + n.h
                                end
                            end
                        end
                    end

                    if v2 then
                        u78.hoverLetter = k
                    end
                end
            end

            u77:moveGhost(MouseLocation)
        end

        u120()

        return
    end

    u94()
end

local function sink(a1, a2, a3) -- Line: 726; upvalues: u78 (val), u94 (ref)
    if a3.KeyCode == Enum.KeyCode.ButtonB
        and a2 == Enum.UserInputState.Begin
        and u78.phase == "open"
        and not u78.busy then
        u94()
    end

    return Enum.ContextActionResult.Sink
end

function u96()
    -- Line: 733
    -- upvalues: u88 (ref), RunService (val), step (val), ContextActionService (val), sink (val), u93 (val)
    _G.slotTransferShowing = true

    if u88 then
        return
    end

    u88 = RunService.RenderStepped:Connect(step)
    ContextActionService:BindActionAtPriority("SlotTransferSink", sink, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.F1, Enum.KeyCode.ButtonB)

    for i, j in u93 do
        j.sync()
    end
end

function u97() -- Line: 745; upvalues: u88 (ref), ContextActionService (val)
    _G.slotTransferShowing = false

    if u88 then
        u88:Disconnect()

        u88 = nil
    end

    ContextActionService:UnbindAction("SlotTransferSink")
end

local function beginDrag(a1)
    -- Line: 754
    -- upvalues: parts (val), u78 (val), blocked (val), resting (val), visible (val), u67 (val), u84 (ref), u77 (val)
    -- upvalues: Cards (val), UserInputService (val), u96 (ref), u120 (ref)
    local v1 = parts()

    if not u78.phase and v1 and not blocked() and resting(v1) then
        local v2 = v1.slots[a1]

        if v2 and visible(v2) then
            u78.phase = "drag"
            u78.mode = "copy"
            local selectedslot = _G.selectedslot
            u78.current = if typeof(selectedslot) ~= "string" then
                "A"
            else
                if not table.find(u67, selectedslot) then "A" else selectedslot
            u78.shown = u78.current
            u78.source = a1
            u78.targets = {}
            u78.note = nil
            u84 = {index = a1}

            u77:setPhase("drag")

            local v3 = Cards.shell(v2)
            v3.Interactable = false

            u77:setGhost(v3, v2.AbsoluteSize)
            u77:moveGhost((UserInputService:GetMouseLocation()))
            u96()
            u120()
        end
    end
end

local function drop()
    -- Line: 780
    -- upvalues: u78 (val), UserInputService (val), u84 (ref), u77 (val), open (val), u96 (ref), showLineup (val)
    -- upvalues: u94 (ref)
    if u78.phase ~= "drag" then
        return
    end

    local MouseLocation = UserInputService:GetMouseLocation()
    local geo = u78.geo
    local index = u84 and u84.index or u78.source
    u84 = nil

    u77:setGhost(nil)

    u78.hoverSlot = nil
    u78.hoverLetter = nil
    local v1 = nil
    local v2 = nil

    if geo then
        local X, X_2, Y, Y_2, v3
        local v4 = nil
        local v5 = nil

        for i, j in geo.slots, v4, v5 do
            v3 = false

            if j ~= nil then
                v3 = false
                X_2 = MouseLocation.X

                if j.x <= X_2 then
                    v3 = false

                    if MouseLocation.X <= j.x + j.w then
                        v3 = false
                        Y_2 = MouseLocation.Y

                        if j.y <= Y_2 then
                            v3 = MouseLocation.Y <= j.y + j.h
                        end
                    end
                end
            end

            if v3 then
                v1 = i
            end
        end

        v4 = nil
        v5 = nil

        for k, n in geo.letters, v4, v5 do
            v3 = false

            if n ~= nil then
                v3 = false
                X = MouseLocation.X

                if n.x <= X then
                    v3 = false

                    if MouseLocation.X <= n.x + n.w then
                        v3 = false
                        Y = MouseLocation.Y

                        if n.y <= Y then
                            v3 = MouseLocation.Y <= n.y + n.h
                        end
                    end
                end
            end

            if v3 then
                v2 = k
            end
        end
    end

    if v1 then
        local v6 = false

        if v1 ~= u78.source then
            v6 = u78.source == 5 == (v1 == 5)

            if v6 then
                v6 = true

                if u78.geo ~= nil then
                    v6 = u78.geo.slots[v1] ~= nil
                end
            end
        end

        if v6 then
            open(
                index,
                u78.current,
                {u78.current, v1}
            )
            return
        end
    end

    if not v2 then
        u94()
        return
    end

    u78.phase = "open"
    u78.source = index
    u78.targets = {}
    u78.note = nil
    u78.busy = false
    u78.hoverSlot = nil
    u78.hoverLetter = nil

    u77:setPhase("open")
    u96()
    showLineup(v2)
end

local function selectedValue() -- Line: 813
    local selectedslot = shared.selectedslot
    return not (typeof(selectedslot) ~= "Instance")
        and selectedslot:IsA("ValueBase") and selectedslot.Value
        or nil
end

function openFromButton(a1)
    -- Line: 818
    -- upvalues: u86 (ref), openFromButton (val), parts (val), u78 (val), blocked (val), resting (val), u67 (val)
    -- upvalues: u77 (val), u96 (ref), showLineup (val)
    local v1 = true

    if _G.randomizebusy ~= true then
        v1 = workspace:GetAttribute("randomizing") == true
    end

    if v1 then
        v1 = u86 == nil
        local v2 = {index = a1}
        local selectedslot = shared.selectedslot
        v2.slot = not (typeof(selectedslot) ~= "Instance")
            and selectedslot:IsA("ValueBase") and selectedslot.Value
            or nil
        u86 = v2

        if v1 then
            task.spawn(function() -- Line: 823; upvalues: u86 (upval), openFromButton (upval)
                local v1
                local v2 = os.clock() + 15

                while true do
                    v1 = true

                    if _G.randomizebusy ~= true then
                        v1 = workspace:GetAttribute("randomizing") == true
                    end

                    if not v1 or not (os.clock() < v2) then
                        break
                    end

                    task.wait()
                end

                v2 = u86
                u86 = nil

                if v2 then
                    v1 = true

                    if _G.randomizebusy ~= true then
                        v1 = workspace:GetAttribute("randomizing") == true
                    end

                    if not v1 then
                        local slot = v2.slot
                        local selectedslot = shared.selectedslot

                        if slot
                            == (not (typeof(selectedslot) ~= "Instance")
                                and selectedslot:IsA("ValueBase") and selectedslot.Value
                                or nil) then
                            openFromButton(v2.index)
                        end
                    end
                end
            end)
        end

        return
    end

    v1 = parts()

    if not u78.phase and v1 and not blocked() and resting(v1) then
        u78.mode = "copy"
        local selectedslot_2 = _G.selectedslot
        u78.current = if typeof(selectedslot_2) ~= "string" then
            "A"
        else
            if not table.find(u67, selectedslot_2) then "A" else selectedslot_2
        u78.shown = u78.current
        local current = u78.current
        u78.phase = "open"
        u78.source = a1
        u78.targets = {}
        u78.note = nil
        u78.busy = false
        u78.hoverSlot = nil
        u78.hoverLetter = nil

        u77:setPhase("open")
        u96()
        showLineup(current)
    end
end

local function dropButton(a1) -- Line: 847; upvalues: u93 (val)
    local v1 = u93[a1]

    if not v1 then
        return
    end

    u93[a1] = nil

    for i, j in v1.conns do
        j:Disconnect()
    end

    v1.button:Destroy()
end

local function glyph(a1) -- Line: 859; upvalues: Theme (val)
    local Frame_2
    local u1 = {}

    for i, j in {true, false} do
        Frame_2 = Instance.new("Frame")
        Frame_2.Name = "Glyph"
        Frame_2.BorderSizePixel = 0
        Frame_2.BackgroundColor3 = Theme.text
        Frame_2.Position = UDim2.fromScale(0.24, 0.24)
        Frame_2.ZIndex = a1.ZIndex + 1

        Frame_2:SetAttribute("tone", "keep")

        Frame_2.Parent = a1
        table.insert(
            u1,
            {frame = Frame_2, horizontal = j}
        )
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "Glyph"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.fromScale(0.36, 0.36)
    Frame.Size = UDim2.fromScale(0.4, 0.4)
    Frame.ZIndex = a1.ZIndex + 1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = Theme.text

    UIStroke:SetAttribute("tone", "keep")

    pcall(function() -- Line: 883; upvalues: UIStroke (val)
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    UIStroke.Parent = Frame
    Frame.Parent = a1

    return function(a1) -- Line: 889; upvalues: u1 (val), UIStroke (val)
        local frame, v1
        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in u1, v2, v3 do
            frame = j.frame
            v1 = j.horizontal and UDim2.new(0.4, 0, 0, v4) or UDim2.new(0, v4, 0.4, 0)
            frame.Size = v1
        end

        UIStroke.Thickness = v4
    end,
        function(a1) -- Line: 895; upvalues: u1 (val), UIStroke (val)
            for i, j in u1 do
                if j.frame.BackgroundColor3 ~= a1 then
                    j.frame.BackgroundColor3 = a1
                end
            end

            if UIStroke.Color ~= a1 then
                UIStroke.Color = a1
            end
        end
end

local function inkOf(a1) -- Line: 908; upvalues: Theme (val)
    local txt = a1:FindFirstChild("txt")

    if txt and txt:IsA("TextLabel") then
        return txt.TextColor3, txt
    end

    return Theme.text, nil
end

local function mirror(a1, a2) -- Line: 916
    a1.BackgroundColor3 = a2.BackgroundColor3
    a1.BackgroundTransparency = a2.BackgroundTransparency
    local UICorner = a2:FindFirstChildOfClass("UICorner")
    local UICorner_2 = a1:FindFirstChildOfClass("UICorner")

    if not UICorner then
        if UICorner and UICorner_2.CornerRadius ~= UICorner.CornerRadius then
            UICorner_2.CornerRadius = UICorner.CornerRadius
        end
    elseif not UICorner_2 then
        UICorner:Clone().Parent = a1
    elseif UICorner and UICorner_2.CornerRadius ~= UICorner.CornerRadius then
        UICorner_2.CornerRadius = UICorner.CornerRadius
    end

    local UIGradient = a2:FindFirstChildOfClass("UIGradient")
    local v1 = a1:FindFirstChildOfClass("UIGradient")

    if UIGradient and not v1 then
        v1 = Instance.new("UIGradient")
        v1.Parent = a1
    end

    if v1 then
        local Enabled = false

        if UIGradient ~= nil then
            Enabled = UIGradient.Enabled
        end

        v1.Enabled = Enabled

        if UIGradient then
            v1.Color = UIGradient.Color
            v1.Transparency = UIGradient.Transparency
            v1.Rotation = UIGradient.Rotation
            v1.Offset = UIGradient.Offset
        end
    end
end

local function makeButton(a1, a2, a3)
    -- Line: 943
    -- upvalues: Cards (val), glyph (val), scaleOf (val), mirror (val), Theme (val), u78 (val), openFromButton (val)
    -- upvalues: u93 (val)
    local v1
    local TextButton = Instance.new("TextButton")
    TextButton.Name = Cards.buttonName
    TextButton.Text = ""
    TextButton.AutoButtonColor = false
    TextButton.BorderSizePixel = 0
    TextButton.AnchorPoint = Vector2.new(1, 1)
    TextButton.Size = UDim2.fromScale(0.24, 0.24)
    TextButton.ZIndex = 5
    TextButton.Selectable = false
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = TextButton
    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.Parent = TextButton
    local u31, u32 = glyph(TextButton)
    local v2 = {button = TextButton}
    v2.conns = {}

    function v2.sync()
        -- Line: 961
        -- upvalues: TextButton (val), a3 (val), a2 (val), scaleOf (upval), UISizeConstraint (val), u31 (val)
        -- upvalues: mirror (upval), u32 (val), Theme (upval), u78 (upval)
        if TextButton.Parent and a3.Parent and a2.Parent then
            local v1 = a2.AbsoluteSize.Y / scaleOf(a2)
            local v2 = math.max(5, (math.floor(v1 * 0.04 + 0.5)))
            local v3 = math.min(math.floor(v1 * 0.3 + 0.5), 18)
            TextButton.Position = UDim2.new(1, -v2, 1, -v2)
            UISizeConstraint.MinSize = Vector2.new(v3, v3)

            u31((math.max(1, (math.floor((math.max(v1 * 0.24, v3)) * 0.06 + 0.5)))))
            mirror(TextButton, a3)

            v3 = a3:FindFirstChild("txt")
            u32(if not v3 then Theme.text else if not v3:IsA("TextLabel") then Theme.text else v3.TextColor3)

            local Visible = a3.Visible

            if Visible then
                Visible = false

                if u78.phase == nil then
                    local GARAGE_TUTORIAL_ACTIVE = _G.GARAGE_TUTORIAL_ACTIVE or _G.testing
                    Visible = not GARAGE_TUTORIAL_ACTIVE
                end
            end

            TextButton.Visible = Visible
        end
    end

    table.insert(
        v2.conns,
        (TextButton.Activated:Connect(function() -- Line: 975; upvalues: openFromButton (upval), a1 (val)
            openFromButton(a1)
        end))
    )

    local txt = a3:FindFirstChild("txt")

    if not txt or not txt:IsA("TextLabel") then
        local text = Theme.text
        v1 = nil
    else
        local TextColor3 = txt.TextColor3
        v1 = txt
    end

    if v1 then
        table.insert(v2.conns, ((v1:GetPropertyChangedSignal("TextColor3")):Connect(v2.sync)))
    end

    for i, j in {"Visible", "BackgroundColor3", "BackgroundTransparency"} do
        table.insert(v2.conns, ((a3:GetPropertyChangedSignal(j)):Connect(v2.sync)))
    end

    table.insert(v2.conns, ((a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(v2.sync)))

    TextButton.Parent = a2
    u93[a2] = v2

    return v2
end

local function syncButtons(a1) -- Line: 991; upvalues: u93 (val), makeButton (val)
    local v1
    local v2 = false

    if a1 ~= nil then
        v2 = workspace:GetAttribute("garage_concept_ui") ~= true
    end

    local v3 = nil
    local v4 = nil

    for i, j in u93, v3, v4 do
        if not v2 then
            v1 = u93[i]

            if v1 then
                u93[i] = nil

                for k, n in v1.conns do
                    n:Disconnect()
                end

                v1.button:Destroy()
            end
        elseif not i.Parent then
            v1 = u93[i]

            if v1 then
                u93[i] = nil

                for m, i5 in v1.conns do
                    i5:Disconnect()
                end

                v1.button:Destroy()
            end
        elseif not j.button.Parent then
            v1 = u93[i]

            if v1 then
                u93[i] = nil

                for i6, i7 in v1.conns do
                    i7:Disconnect()
                end

                v1.button:Destroy()
            end
        elseif not i:FindFirstChild("test") then
            v1 = u93[i]

            if v1 then
                u93[i] = nil

                for i8, i9 in v1.conns do
                    i9:Disconnect()
                end

                v1.button:Destroy()
            end
        end
    end

    if not v2 then
        return
    end

    v3 = nil
    v4 = nil

    for i10, i11 in a1.slots, v3, v4 do
        v2 = i11:FindFirstChild("test")

        if v2 and v2:IsA("GuiObject") then
            v1 = u93[i11] or makeButton(i10, i11, v2)
            v1.sync()
        end
    end
end

local function hookSlots(a1) -- Line: 1010; upvalues: u92 (val), u78 (val), UserInputService (val), u85 (ref)
    for i, j in a1.slots do
        if not u92[j] then
            u92[j] = (j.InputBegan:Connect(function(a1)
                -- Line: 1013
                -- upvalues: u78 (upval), UserInputService (upval), u85 (upval), i (val)
                if a1.UserInputType == Enum.UserInputType.MouseButton1
                    and not u78.phase
                    and not (if _G.PLATFORM == nil then
                        UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                    else
                        _G.PLATFORM == "mobile") then
                    u85 = {index = i, start = UserInputService:GetMouseLocation()}
                end
            end))
        end
    end
end

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 1022
    -- upvalues: u85 (ref), u78 (val), UserInputService (val), beginDrag (val)
    if a1.UserInputType == Enum.UserInputType.MouseMovement and u85 and not u78.phase then
        if 8 <= ((UserInputService:GetMouseLocation()) - u85.start).Magnitude then
            local index = u85.index
            u85 = nil

            beginDrag(index)
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 1033; upvalues: u85 (ref), u78 (val), drop (val)
    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end

    u85 = nil

    if u78.phase == "drag" then
        drop()
    end
end)

u77:on(
    "slot",
    function(a1) -- Line: 544; upvalues: u78 (val), u120 (ref)
        if u78.phase == "open" and not u78.busy and a1 ~= u78.source then
            local v1 = true

            if u78.geo ~= nil then
                v1 = u78.geo.slots[a1] ~= nil
            end

            if v1 then
                local v2, v3, v4
                u78.source = a1
                v1 = {}
                local v5 = nil
                local v6 = nil

                for i, j in u78.targets, v5, v6 do
                    v3 = j[1]
                    v4 = j[2]

                    if v3 ~= u78.current or v4 ~= u78.source then
                        v2 = u78.source == 5 == (v4 == 5)

                        if v2 then
                            v2 = true

                            if u78.geo ~= nil then
                                v2 = u78.geo.slots[v4] ~= nil
                            end
                        end
                    else
                        v2 = false
                    end

                    if v2 then
                        table.insert(v1, j)
                    end
                end

                u78.targets = v1
                u78.note = nil

                u120()
            end
        end
    end
)

u77:on(
    "hoverSlot",
    function(a1) -- Line: 1044; upvalues: u78 (val), u120 (ref)
        if u78.phase == "open" then
            u78.hoverSlot = a1
            u120()
        end
    end
)

u77:on(
    "leaveSlot",
    function(a1) -- Line: 1050; upvalues: u78 (val), u120 (ref)
        if u78.phase == "open" and u78.hoverSlot == a1 then
            u78.hoverSlot = nil
            u120()
        end
    end
)

u77:on(
    "letter",
    function(a1) -- Line: 1056; upvalues: u78 (val), showLineup (val)
        if u78.phase == "open" and not u78.busy and a1 ~= u78.shown then
            showLineup(a1)
        end
    end
)

u77:on(
    "mode",
    function(a1) -- Line: 560; upvalues: u78 (val), u120 (ref)
        if u78.phase ~= nil and not u78.busy and u78.mode ~= a1 then
            u78.mode = a1

            if a1 == "swap" and #u78.targets > 1 then
                u78.targets = {u78.targets[#u78.targets]}
            end

            u78.note = nil
            u120()
        end
    end
)

u77:on(
    "confirm",
    function()
        -- Line: 636
        -- upvalues: u78 (val), u120 (ref), u80 (ref), u87 (ref), ReplicatedStorage (val), u94 (ref)
        -- upvalues: respawnVehicle (val), announce (val)
        if u78.phase == "open" and not u78.busy and #u78.targets ~= 0 then
            u78.busy = true
            u78.note = nil

            u120()

            local mode = u78.mode
            local source = u78.source
            local current = u78.current
            local u19 = {}

            for i, j in u78.targets do
                table.insert(
                    u19,
                    {j[1], j[2]}
                )
            end

            local u31 = u80
            task.spawn(function()
                -- Line: 649
                -- upvalues: u87 (upval), ReplicatedStorage (upval), mode (val), source (val), u19 (val), u80 (upval)
                -- upvalues: u31 (val), u94 (upval), respawnVehicle (upval), announce (upval), current (val)
                -- upvalues: u78 (upval), u120 (upval)
                local v1 = os.clock() + 3

                while _G.canswitchslots == false do
                    if not (os.clock() < v1) then
                        break
                    end

                    task.wait(0.1)
                end

                if not u87 or not u87.Parent then
                    u87 = ReplicatedStorage:WaitForChild("SlotTransfer", 5)
                end

                v1 = u87
                local v2 = false
                local v3 = false
                local v4 = false

                if v1 then
                    _G.changedletter = true
                    local success, err, v5 = pcall(v1.InvokeServer, v1, mode, source, u19)
                    v2 = success
                    v3 = err
                    v4 = v5

                    task.delay(
                        2,
                        function() -- Line: 659
                            _G.changedletter = false
                        end
                    )
                end

                if v2 and v3 then
                    if u80 == u31 then
                        u94()
                    end

                    if v4 then
                        respawnVehicle()
                    end

                    announce(mode, u19, current)

                    return
                end

                if u80 ~= u31 then
                    return
                end

                u78.busy = false
                u78.note = if mode ~= "copy" then "Could not swap" else "Could not copy"

                u120()

                task.delay(
                    2,
                    function() -- Line: 679; upvalues: u80 (upval), u31 (upval), u78 (upval), u120 (upval)
                        if u80 == u31 and u78.note then
                            u78.note = nil
                            u120()
                        end
                    end
                )
            end)
        end
    end
)

u77:on(
    "cancel",
    function() -- Line: 1063; upvalues: u78 (val), u94 (ref)
        if not u78.busy then
            u94()
        end
    end
)

u77:on(
    "repaint",
    function() -- Line: 1068; upvalues: u120 (ref)
        u120()
    end
)

local _shared = shared
local equipListWheelZones = shared.equipListWheelZones or {}
_shared.equipListWheelZones = equipListWheelZones

table.insert(
    shared.equipListWheelZones,
    function() -- Line: 1073; upvalues: u78 (val)
        return u78.phase ~= nil
    end
)

local _shared_3 = shared
_shared_3.slotTransfer = {
    open = function(a1, a2)
        -- Line: 1078
        -- upvalues: parts (val), u78 (val), u67 (val), u77 (val), u96 (ref), showLineup (val)
        local v1 = parts()

        if not u78.phase and v1 and v1.slots[a1] then
            u78.mode = "copy"
            local selectedslot = _G.selectedslot
            u78.current = if typeof(selectedslot) ~= "string" then
                "A"
            else
                if not table.find(u67, selectedslot) then "A" else selectedslot
            local current = a2 or u78.current
            u78.phase = "open"
            u78.source = a1
            u78.targets = {}
            u78.note = nil
            u78.busy = false
            u78.hoverSlot = nil
            u78.hoverLetter = nil

            u77:setPhase("open")
            u96()
            showLineup(current)

            return true
        end

        return false
    end,
    close = function() -- Line: 1088; upvalues: u94 (ref)
        u94()
    end,
    isOpen = function() -- Line: 1091; upvalues: u78 (val)
        return u78.phase ~= nil
    end,
}

task.spawn(function() -- Line: 1096; upvalues: parts (val), hookSlots (val), syncButtons (val)
    local v1

    while true do
        v1 = parts()

        if v1 then
            hookSlots(v1)
        end

        syncButtons(v1)
        task.wait(0.5)
    end
end)