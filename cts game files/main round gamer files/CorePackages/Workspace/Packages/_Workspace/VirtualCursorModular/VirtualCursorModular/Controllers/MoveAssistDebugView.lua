-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Controllers.MoveAssistDebugView
-- Decompile time: 33.12 ms

local VirtualCursorModular = script:FindFirstAncestor("VirtualCursorModular")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

require(VirtualCursorModular.Controllers.MoveAssistController)

local M = Enum.KeyCode.M
local u24 = Color3.fromRGB(0, 200, 255)
local u29 = Color3.fromRGB(40, 230, 100)
local u34 = Color3.fromRGB(255, 255, 255)
local u39 = Color3.fromRGB(0, 200, 255)
local u44 = Color3.fromRGB(40, 230, 100)
local u49 = Color3.fromRGB(110, 110, 110)
local u54 = Color3.fromRGB(120, 90, 0)
local u59 = Color3.fromRGB(255, 220, 0)
local u60 = {}
u60.__index = u60

local function makeOutline(a1, a2, a3) -- Line: 49; types: a1: string, a2: userdata, a3: userdata
    local Frame = Instance.new("Frame")
    Frame.Name = a1
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = a2
    UIStroke.Thickness = 2
    UIStroke.Parent = Frame
    Frame.Parent = a3

    return {rect = Frame, stroke = UIStroke}
end

local function makeRay(a1, a2, a3) -- Line: 63; types: a1: string, a2: userdata, a3: userdata
    local Frame = Instance.new("Frame")
    Frame.Name = a1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(80, 2)
    Frame.BackgroundColor3 = a2
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    Frame.Parent = a3

    return Frame
end

local function makeCandidateVisual(a1) -- Line: 78; upvalues: makeOutline (val), u49 (val); types: a1: userdata
    local v1 = makeOutline("CandidateRect", u49, a1)
    local Frame = Instance.new("Frame")
    Frame.Name = "AimDot"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(8, 8)
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    Frame.Parent = a1

    return {rect = v1.rect, stroke = v1.stroke, aimDot = Frame}
end

function u60.new()
    -- Line: 95
    -- upvalues: makeOutline (val), u24 (val), u34 (val), u39 (val), CoreGui (val), u60 (val), UserInputService (val)
    -- upvalues: M (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MoveAssistDebug"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 100000
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Enabled = false
    local rect = makeOutline("AssistRadius", u24, ScreenGui).rect
    rect.AnchorPoint = Vector2.new(0.5, 0.5)
    rect.Visible = true
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = rect
    local v1 = Instance.new("Frame")
    v1.Name = "InputRay"
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Size = UDim2.fromOffset(80, 2)
    v1.BackgroundColor3 = u34
    v1.BorderSizePixel = 0
    v1.Visible = false
    v1.Parent = ScreenGui
    local v2 = Instance.new("Frame")
    v2.Name = "FinalRay"
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Size = UDim2.fromOffset(80, 2)
    v2.BackgroundColor3 = u39
    v2.BorderSizePixel = 0
    v2.Visible = false
    v2.Parent = ScreenGui
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "StatsPanel"
    TextLabel.Position = UDim2.fromOffset(12, 12)
    TextLabel.Size = UDim2.fromOffset(260, 228)
    TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.BackgroundTransparency = 0.4
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel.Font = Enum.Font.Code
    TextLabel.TextSize = 14
    TextLabel.Text = ""
    TextLabel.Parent = ScreenGui
    ScreenGui.Parent = CoreGui
    local v3 = {
        _mode = 0,
        _container = ScreenGui,
        _radius = rect,
        _inputRay = v1,
        _finalRay = v2,
        _label = TextLabel,
        _candidateVisuals = {},
    }
    local u91 = setmetatable(v3, u60)
    u91._toggleConnection = UserInputService.InputBegan:Connect(function(a1)
        -- Line: 141
        -- upvalues: M (upval), u91 (val)
        -- types: a1: userdata
        if a1.KeyCode == M then
            u91:cycleMode()
        end
    end)

    return u91
end

function u60:cycleMode() -- Line: 151
    self._mode = (self._mode + 1) % 3
end

function u60:_getCandidateVisual(a2)
    -- Line: 155
    -- upvalues: makeCandidateVisual (val)
    -- types: self: table, a2: number
    local v1 = self._candidateVisuals[a2]

    if v1 then
        return v1
    end

    local v2 = makeCandidateVisual(self._container)
    self._candidateVisuals[a2] = v2

    return v2
end

local function positionRay(a1, a2, a3) -- Line: 165; types: a1: userdata, a2: userdata, a3: userdata
    if a3.Magnitude < 0.001 then
        a1.Visible = false
        return
    end

    local Unit = a3.Unit
    local v1 = a2 + Unit * 40
    a1.Position = UDim2.fromOffset(v1.X, v1.Y)
    a1.Rotation = math.deg((math.atan2(Unit.Y, Unit.X)))
    a1.Visible = true
end

local function candidateColor(a1, a2)
    -- Line: 178
    -- upvalues: u29 (val), u54 (val), u59 (val), u49 (val)
    -- types: a2: number
    if a1.state == "committed" then
        return u29
    end

    if a1.state ~= "scored" then
        return u49
    end

    return u54:Lerp(u59, if not (a2 > 0) then 0 else math.clamp(a1.influence / a2, 0, 1))
end

local function fmt(a1) -- Line: 188; types: a1: number
    return string.format("%.2f", a1)
end

function u60.update(a1, a2, a3)
    -- Line: 195
    -- upvalues: u29 (val), u54 (val), u59 (val), u49 (val), u44 (val), u39 (val)
    -- types: a1: table, a3: userdata
    if a1._mode ~= 0 and a2 then
        local aimPoint, v1, v2, v3, v4, v5
        a1._container.Enabled = true
        a1._label.Visible = a1._mode == 1
        local v6 = a2.cursorPosition - a3
        local v7 = a2.radius * 2
        a1._radius.Size = UDim2.fromOffset(v7, v7)
        a1._radius.Position = UDim2.fromOffset(v6.X, v6.Y)
        local influence = 0

        for i, j in a2.candidates do
            if influence < j.influence then
                influence = j.influence
            end
        end

        local v8 = 0
        local candidates_2 = a2.candidates
        local v9 = nil
        local v10 = nil
        local v11, v12, v13 = a1, a2, a3

        for k, n in candidates_2, v9, v10 do
            v8 = v8 + 1
            v2 = v11:_getCandidateVisual(v8)

            if n.state == "committed" then
                v3 = u29
            elseif n.state ~= "scored" then
                v3 = u49
            else
                v3 = u54:Lerp(u59, if not (influence > 0) then 0 else math.clamp(n.influence / influence, 0, 1))
            end

            v4 = n.position - v13
            v2.rect.Position = UDim2.fromOffset(v4.X, v4.Y)
            v2.rect.Size = UDim2.fromOffset(n.size.X, n.size.Y)
            v2.rect.Visible = true
            v2.stroke.Color = v3
            aimPoint = n.aimPoint

            if not aimPoint or n.state == "skipped" then
                v2.aimDot.Visible = false
            else
                v5 = aimPoint - v13
                v2.aimDot.Position = UDim2.fromOffset(v5.X, v5.Y)
                v2.aimDot.BackgroundColor3 = v3
                v2.aimDot.Visible = true
            end
        end

        v10 = v8 + 1
        local v14 = #v11._candidateVisuals

        for m = v10, v14 do
            v11._candidateVisuals[m].rect.Visible = false
            v11._candidateVisuals[m].aimDot.Visible = false
        end

        local _inputRay = v11._inputRay
        local inputDir = v12.inputDir

        if not (inputDir.Magnitude < 0.001) then
            local Unit = inputDir.Unit
            v1 = v6 + Unit * 40
            _inputRay.Position = UDim2.fromOffset(v1.X, v1.Y)
            _inputRay.Rotation = math.deg((math.atan2(Unit.Y, Unit.X)))
            _inputRay.Visible = true
        else
            _inputRay.Visible = false
        end

        local _finalRay = v11._finalRay
        local finalDir = v12.finalDir

        if not (finalDir.Magnitude < 0.001) then
            local Unit_2 = finalDir.Unit
            v1 = v6 + Unit_2 * 40
            _finalRay.Position = UDim2.fromOffset(v1.X, v1.Y)
            _finalRay.Rotation = math.deg((math.atan2(Unit_2.Y, Unit_2.X)))
            _finalRay.Visible = true
        else
            _finalRay.Visible = false
        end

        v11._finalRay.BackgroundColor3 = if not v12.active then u39 else u44
        local committed = v12.committed
        v9 = (v12.finalDir - v12.inputDir) * v12.inputMagnitude
        v10 = math.deg((math.acos((math.clamp(v12.inputDir:Dot(v12.finalDir), -1, 1)))))
        v11._label.Text = string.format("MoveAssist: %s\nmoveDir: (%s, %s)  mag %s\nbend: (%s, %s)  %s deg\ncommitted: %s\ninfluence: %s\nconfidence: %s (str %s)\ninputFollow: %s\narrival: %s\nintent: %s\nmasterGain: %s\nassistStrength: %s\ncandidates: %d", if not v12.active then "idle" else "ACTIVE", string.format("%.2f", v12.finalDir.X), string.format("%.2f", v12.finalDir.Y), string.format("%.2f", v12.inputMagnitude), string.format("%.2f", v9.X), string.format("%.2f", v9.Y), string.format("%.2f", v10), if not committed then "-" else committed.Name, string.format("%.2f", v12.bestInfluence), string.format("%.2f", v12.confidence), string.format("%.2f", v12.confidenceStrength), string.format("%.2f", v12.inputFollowStrength), string.format("%.2f", v12.arrivalFactor), string.format("%.2f", v12.intentFactor), string.format("%.2f", v12.masterGain), string.format("%.2f", v12.assistStrength), v8)

        return
    end

    a1._container.Enabled = false
end

function u60:Destroy() -- Line: 278
    local _toggleConnection = self._toggleConnection

    if _toggleConnection then
        _toggleConnection:Disconnect()

        self._toggleConnection = nil
    end

    self._container:Destroy()
end

return u60