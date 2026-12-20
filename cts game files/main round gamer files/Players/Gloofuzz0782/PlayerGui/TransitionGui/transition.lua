-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.TransitionGui.transition
-- Decompile time: 12.62 ms

local ContentProvider = game:GetService("ContentProvider")
local TweenService = game:GetService("TweenService")
local Frame = script.Parent:WaitForChild("Frame")
local map = Frame:WaitForChild("map")
local bar = Frame:WaitForChild("bar")
local mapname = bar:WaitForChild("mapname")
local mode = bar:WaitForChild("mode")
local progress = bar:WaitForChild("progress")
local Map = workspace:WaitForChild("Map")
local u45 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u46 = nil
local u47 = 0
local closetransition = nil
local u49 = 0

function setprog(a1) -- Line: 29; upvalues: u49 (ref), TweenService (val), progress (val), u45 (val)
    local v1 = math.clamp(a1, 0, 1)

    if v1 < u49 then
        return
    end

    u49 = v1
    TweenService:Create(
        progress,
        u45,
        {
            Size = UDim2.new(v1, 0, progress.Size.Y.Scale, progress.Size.Y.Offset),
        }
    ):Play()
end

function resetprog() -- Line: 39; upvalues: u49 (ref), progress (val)
    u49 = 0
    progress.Size = UDim2.new(0, 0, progress.Size.Y.Scale, progress.Size.Y.Offset)
end

function setinfo(a1) -- Line: 44; upvalues: map (val), bar (val)
    map.Visible = a1
    bar.Visible = a1
end

function mapfolder() -- Line: 49; upvalues: Map (val)
    return Map:FindFirstChildWhichIsA("Folder")
end

function imgfor(a1, a2) -- Line: 53
    local mapimgs = shared.mapimgs
    return mapimgs and mapimgs[a1] or a2 and a2:GetAttribute("MapImage") or ""
end

function extracount() -- Line: 59
    local v1 = 0
    local Boundary = workspace:FindFirstChild("Boundary")
    local DestructibleObjects = workspace:FindFirstChild("DestructibleObjects")

    if Boundary then
        v1 = v1 + #Boundary:GetDescendants()
    end

    if DestructibleObjects then
        v1 = v1 + (#DestructibleObjects:GetDescendants() + 1)
    end

    return v1
end

function replicated(a1) -- Line: 70
    local Attribute = workspace:GetAttribute("mapparts")
    local Attribute_2 = workspace:GetAttribute("mapextra")
    local Attribute_3 = workspace:GetAttribute("mapcells")

    if typeof(Attribute) ~= "number" or #a1:GetDescendants() < Attribute then
        return false
    end

    if typeof(Attribute_2) == "number" and extracount() < Attribute_2 then
        return false
    end

    if typeof(Attribute_3) == "number" and workspace.Terrain:CountCells() < Attribute_3 then
        return false
    end

    return true
end

function loadfrac(a1) -- Line: 83
    local Attribute = workspace:GetAttribute("mapparts")
    local Attribute_2 = workspace:GetAttribute("mapextra")
    local Attribute_3 = workspace:GetAttribute("mapcells")
    local v1 = 0
    local v2 = 0

    if typeof(Attribute) == "number" and Attribute > 0 then
        local v3 = a1 and math.min(#a1:GetDescendants(), Attribute) or 0
        v1 = v1 + v3
        v2 = v2 + Attribute
    end

    if typeof(Attribute_2) == "number" and Attribute_2 > 0 then
        v1 = v1 + math.min(extracount(), Attribute_2)
        v2 = v2 + Attribute_2
    end

    if typeof(Attribute_3) == "number" and Attribute_3 > 0 then
        v1 = v1 + math.min(workspace.Terrain:CountCells(), Attribute_3)
        v2 = v2 + Attribute_3
    end

    if v2 <= 0 then
        return nil
    end

    return v1 / v2
end

function preload(a1) -- Line: 109; upvalues: ContentProvider (val)
    local u1 = false
    local v1 = os.clock()

    setprog(0.9)

    task.spawn(function() -- Line: 115; upvalues: ContentProvider (upval), a1 (val), u1 (ref)
        pcall(
            ContentProvider.PreloadAsync,
            ContentProvider,
            {a1, workspace.Terrain}
        )

        u1 = true
    end)

    while not u1 do
        if not (os.clock() - v1 < 20) then
            break
        end

        setprog(math.min((os.clock() - v1) / 20, 1) * 0.09999999999999998 + 0.9)
        task.wait(0.25)
    end
end

function cover() -- Line: 128; upvalues: closetransition (ref), u47 (ref)
    if not closetransition then
        return
    end

    u47 = os.clock()
    setinfo(true)
    task.spawn(closetransition)
end

function uncover() -- Line: 138
    if shared.opentransition then
        shared.opentransition()
    end
end

function watch(a1) -- Line: 144; upvalues: u46 (ref), map (val), Frame (val), u47 (ref)
    local v1, v2
    local v3 = os.clock()
    local v4 = a1

    while u46 == v4 do
        if not (os.clock() - v3 < 90) then
            break
        end

        v1 = mapfolder()

        if map.Image == "" then
            map.Image = imgfor(v4, v1)
        end

        v2 = loadfrac(v1)

        if not v2 then
            setprog(math.min((os.clock() - v3) / 8, 1) * 0.15)
        else
            setprog(0.15 + v2 * 0.75)
        end

        if v1
            and v1.Name == v4
            and workspace:GetAttribute("loadingmap") == nil
            and replicated(v1) then
            preload(v1)
            break
        end

        if 0.5 < Frame.BackgroundTransparency and 1.5 < os.clock() - u47 then
            cover()
        end

        task.wait(0.25)
    end

    if u46 ~= v4 then
        return
    end

    u46 = nil
    setprog(1)
    task.wait(0.75)

    if u46 ~= nil then
        return
    end

    uncover()
end

function readyimg() -- Line: 188; upvalues: map (val), ContentProvider (val)
    if map.Image == "" then
        return
    end

    local u2 = false
    local v1 = os.clock()

    task.spawn(function() -- Line: 194; upvalues: ContentProvider (upval), map (upval), u2 (ref)
        pcall(
            ContentProvider.PreloadAsync,
            ContentProvider,
            {map}
        )

        u2 = true
    end)

    while not u2 do
        if not (os.clock() - v1 < 1) then
            break
        end

        task.wait()
    end
end

function current() -- Line: 205
    local Attribute = workspace:GetAttribute("loadingmap")
    local Attribute_2 = workspace:GetAttribute("loadingmode")
    local v1 = mapfolder()

    if typeof(Attribute) ~= "string" then
        Attribute = v1 and v1.Name or nil
        Attribute_2 = workspace:GetAttribute("gamemode")
    end

    return Attribute, Attribute_2, v1
end

function refresh() -- Line: 218; upvalues: mapname (val), mode (val), map (val)
    local v1, v2, v3 = current()
    local v4 = typeof(v1) == "string" and ("%* //"):format((v1:upper())) or ""
    mapname.Text = v4
    mode.Text = not (typeof(v2) ~= "string") and v2:upper() or ""
    map.Image = v1 and imgfor(v1, v3) or ""
end

function begin(a1) -- Line: 226; upvalues: u46 (ref)
    if typeof(a1) == "string" and u46 ~= a1 then
        resetprog()
        refresh()
        readyimg()

        if a1 ~= a1 then
            return
        end

        cover()
        task.spawn(watch, a1)
    end
end

;(workspace:GetAttributeChangedSignal("loadingmap")):Connect(function() -- Line: 242
    refresh()
    begin(workspace:GetAttribute("loadingmap"))
end)

;(workspace:GetAttributeChangedSignal("loadingmode")):Connect(refresh)
;(workspace:GetAttributeChangedSignal("gamemode")):Connect(refresh)
Map.ChildAdded:Connect(refresh)
Map.ChildRemoved:Connect(refresh)

task.spawn(function() -- Line: 252; upvalues: ContentProvider (val)
    repeat
        task.wait()
    until shared.mapimgs

    refresh()

    local v1 = {}

    for k, v in pairs(shared.mapimgs) do
        table.insert(v1, v)
    end

    pcall(ContentProvider.PreloadAsync, ContentProvider, v1)
end)

;(game:GetService("ReplicatedStorage")):WaitForChild("SpawnClick").OnClientEvent:Connect(function() -- Line: 266
    setinfo(false)
end)

setinfo(false)
resetprog()
refresh()

repeat
    task.wait()
until shared.closetransition

closetransition = shared.closetransition
local _shared = shared

function _shared.closetransition(...) -- Line: 278; upvalues: closetransition (ref)
    setinfo(false)
    return closetransition(...)
end

local _shared_2 = shared

function _shared_2.transitioncard(a1, a2) -- Line: 284; upvalues: mapname (val), mode (val), map (val), bar (val)
    mapname.Text = a1 or ""
    mode.Text = a2 or ""
    map.Image = ""

    resetprog()

    bar.Visible = true
end

shared.transitionprogress = setprog

begin(workspace:GetAttribute("loadingmap"))