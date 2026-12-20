-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.WavePanel
-- Decompile time: 13.60 ms

local err, placeNotes, success
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u15 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local NotesDock = require(ReplicatedStorage:WaitForChild("NotesDock"))
local u28 = {"progress", "extra", "modifiers", "skip"}
local u33 = {{"Warnings", "spawn"}}
local u37 = {"wiped", "award"}
local u40 = {}
local u41 = {}
local u42 = {}
local u43 = nil
local u44 = nil

local function panelBottom() -- Line: 24; upvalues: u15 (val), u28 (val)
    local GameGui = u15:FindFirstChild("GameGui")

    if GameGui and GameGui:IsA("LayerCollector") and GameGui.Enabled then
        local v1, v2
        local u49 = nil

        local function take(a1) -- Line: 30; upvalues: u49 (ref)
            if a1 and a1:IsA("GuiObject") and a1.Visible and 0 < a1.AbsoluteSize.Y then
                local v1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
                u49 = math.max(u49 or 0, v1)
            end
        end

        for i, j in u28 do
            v2 = GameGui:FindFirstChild(j)

            if v2 and v2:IsA("GuiObject") and v2.Visible and 0 < v2.AbsoluteSize.Y then
                v1 = v2.AbsolutePosition.Y + v2.AbsoluteSize.Y
                u49 = math.max(u49 or 0, v1)
            end
        end

        local extra = GameGui:FindFirstChild("extra")

        if extra and extra.Visible then
            local timer = extra:FindFirstChild("timer")

            if timer
                and timer:IsA("GuiObject")
                and timer.Visible
                and 0 < timer.AbsoluteSize.Y then
                local v3 = timer.AbsolutePosition.Y + timer.AbsoluteSize.Y
                u49 = math.max(u49 or 0, v3)
            end
        end

        return u49
    end

    return nil
end

local function dockAward(a1, a2) -- Line: 45
    local Parent = a1.Parent

    if Parent and Parent:IsA("LayerCollector") then
        local Y = a1.AbsoluteSize.Y

        for i, j in a1:GetChildren() do
            if j:IsA("TextLabel") and j.Visible and j.Text ~= "" then
                Y = math.max(Y, j.AbsolutePosition.Y + j.AbsoluteSize.Y - a1.AbsolutePosition.Y)
            end
        end

        local v1 = UDim2.new(a1.Position.X.Scale, a1.Position.X.Offset, 0, (math.round(a2 - Parent.AbsolutePosition.Y + a1.AnchorPoint.Y * a1.AbsoluteSize.Y)))

        if a1.Position ~= v1 then
            a1.Position = v1
        end

        return a2 + Y
    end

    return nil
end

local function contentOffset(a1) -- Line: 68
    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")

    if not UIListLayout then
        return 0
    end

    local v1 = a1.AbsoluteSize.Y - UIListLayout.AbsoluteContentSize.Y

    if UIListLayout.VerticalAlignment == Enum.VerticalAlignment.Bottom then
        return v1
    end

    if UIListLayout.VerticalAlignment == Enum.VerticalAlignment.Center then
        return v1 / 2
    end

    return 0
end

function placeNotes()
    -- Line: 82
    -- upvalues: panelBottom (val), u37 (val), u40 (val), dockAward (val), NotesDock (val), u33 (val), u15 (val)
    -- upvalues: u41 (val), u42 (val), placeNotes (ref)
    local Position, UIListLayout, UIListLayout_2, v1, v2, v3, v4, v5, v6, v7
    local v8 = panelBottom()
    local v9 = nil

    if v8 then
        local Parent
        v8 = v8 + 6
        v4 = nil
        local v10 = nil

        for i, j in u37, v4, v10 do
            v6 = u40[j]
            Parent = v6 and v6.Parent and dockAward(v6, v8)

            if Parent then
                v9 = Parent + 6
            end
        end
    end

    NotesDock.place(v9 or v8)

    local v11 = nil
    v4 = nil

    for k, n in u33, v11, v4 do
        v5 = u15:FindFirstChild(n[1])
        v6 = v5 and v5:FindFirstChild(n[2])

        if v6 and v6:IsA("GuiObject") then
            Position = u41[v6]

            if not Position then
                u41[v6] = v6.Position
            end

            if not u42[v6] then
                UIListLayout = v6:FindFirstChildOfClass("UIListLayout")

                if UIListLayout then
                    u42[v6] = ((UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                        -- Line: 110
                        -- upvalues: u40 (upval), placeNotes (upval)
                        if u40.award or u40.wiped then
                            placeNotes()
                        end
                    end))
                end
            end

            v7 = 0

            if v8 then
                v1 = v6.AbsolutePosition.Y
                    - (v6.Position.Y.Offset - Position.Y.Offset)
                v7 = math.max(0, (math.ceil(v8 - v1)))

                if v9 then
                    UIListLayout_2 = v6:FindFirstChildOfClass("UIListLayout")

                    if UIListLayout_2 then
                        v3 = v6.AbsoluteSize.Y - UIListLayout_2.AbsoluteContentSize.Y
                        v2 = if UIListLayout_2.VerticalAlignment
                            ~= Enum.VerticalAlignment.Bottom then
                            if UIListLayout_2.VerticalAlignment
                                ~= Enum.VerticalAlignment.Center then
                                0
                            else
                                v3 / 2
                        else
                            v3
                    else
                        v2 = 0
                    end

                    v7 = math.max(v7, (math.ceil(v9 - v1 - v2)))
                end
            end

            v1 = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale, Position.Y.Offset + v7)

            if v6.Position ~= v1 then
                v6.Position = v1
            end
        end
    end

    for m in u41 do
        if not m.Parent then
            u41[m] = nil
        end
    end

    for i5, i6 in u42 do
        if not i5.Parent then
            i6:Disconnect()

            u42[i5] = nil
        end
    end
end

local function track(a1, a2) -- Line: 144; upvalues: u40 (val), Prompt (val), placeNotes (ref)
    u40[a1] = a2
    Prompt.Avoid(a2)

    local u7 = nil
    u7 = (a2.AncestryChanged:Connect(function()
        -- Line: 148
        -- upvalues: a2 (val), u7 (ref), u40 (upval), a1 (val), placeNotes (upval)
        if a2.Parent then
            return
        end

        u7:Disconnect()

        if u40[a1] == a2 then
            u40[a1] = nil
        end

        placeNotes()
    end))

    placeNotes()
end

local _shared = shared

function _shared.placeAward(a1) -- Line: 161; upvalues: u40 (val), Prompt (val), placeNotes (ref)
    u40.award = a1
    Prompt.Avoid(a1)

    local u6 = nil
    local AncestryChanged = a1.AncestryChanged
    local u8 = "award"
    u6 = (AncestryChanged:Connect(function()
        -- Line: 148
        -- upvalues: a1 (val), u6 (ref), u40 (upval), u8 (val), placeNotes (upval)
        if a1.Parent then
            return
        end

        u6:Disconnect()

        if u40[u8] == a1 then
            u40[u8] = nil
        end

        placeNotes()
    end))

    placeNotes()
end

local function watchOverlays() -- Line: 165; upvalues: u15 (val), u43 (ref), u44 (ref), track (val)
    local ScreenGui = u15:FindFirstChild("ScreenGui")

    if ScreenGui == u43 then
        return
    end

    if u44 then
        u44:Disconnect()

        u44 = nil
    end

    u43 = ScreenGui

    if ScreenGui then
        u44 = ScreenGui.ChildAdded:Connect(function(a1) -- Line: 176; upvalues: track (upval)
            if a1.Name == "WOFrame" and a1:IsA("GuiObject") then
                task.defer(track, "wiped", a1)
            end
        end)
    end
end

local v1 = false

while true do
    success, err = pcall(function() -- Line: 186; upvalues: watchOverlays (val), placeNotes (ref)
        watchOverlays()
        placeNotes()
    end)

    if not success and not v1 then
        v1 = true
        warn("[WavePanel] " .. tostring(err))
    end

    task.wait(0.5)
end