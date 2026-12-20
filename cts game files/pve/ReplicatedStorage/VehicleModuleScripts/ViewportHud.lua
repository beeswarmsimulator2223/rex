-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.ViewportHud
-- Decompile time: 58.78 ms

local v1, v2
local u0 = {}
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RingHud = require(script.Parent:WaitForChild("RingHud"))
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = {}
local u24 = {}
local u25 = {}
local u26 = {}
local u27 = {}
local u28 = {}
local u29 = nil
local u30 = nil
local u31 = 0
local u32 = 0
local u33 = nil
local u34 = nil
local u35 = false
local u39 = setmetatable(
    {},
    {__mode = "k"}
)

local function defaultScale() -- Line: 44; upvalues: UserInputService (val), RunService (val)
    if shared.isMobile then
        return 1
    end

    if not UserInputService.TouchEnabled then
        return 1.25
    end

    if UserInputService.MouseEnabled and not RunService:IsStudio() then
        return 1.25
    end

    return 1
end

local function readScale() -- Line: 51; upvalues: UserInputService (val), RunService (val)
    local v1 = tonumber(shared.ViewportScale)

    if v1 then
        return (math.clamp(v1, 0.5, 2))
    end

    if shared.isMobile then
        return 1
    end

    if not UserInputService.TouchEnabled then
        return 1.25
    end

    if UserInputService.MouseEnabled and not RunService:IsStudio() then
        return 1.25
    end

    return 1
end

local function readTextScale() -- Line: 59
    local v1 = tonumber(shared.ViewportTextScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

local function readEnabled() -- Line: 67
    local v1
    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        v1 = false

        if VehicleViewport.Value ~= false then
            v1 = VehicleViewport.Value ~= 0
        end

        return v1
    end

    if VehicleViewport == nil then
        return true
    end

    v1 = false

    if VehicleViewport ~= false then
        v1 = VehicleViewport ~= 0
    end

    return v1
end

local function rowHeight() -- Line: 78
    local v1 = tonumber(shared.ViewportTextScale)
    return 0.052 * (if v1 then math.clamp(v1, 0.5, 2) else 1)
end

local function makeMirror(a1) -- Line: 82; upvalues: u22 (ref), u24 (val), u25 (val), u26 (val)
    local v1 = math.floor(a1.Position.Y.Scale * 1000)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = string.format("~%04d", v1)
    TextLabel.LayoutOrder = v1 + 1000
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    local new = UDim2.new
    v1 = tonumber(shared.ViewportTextScale)
    TextLabel.Size = new(0, 0, 0.052 * (if v1 then math.clamp(v1, 0.5, 2) else 1), 0)
    TextLabel.Position = UDim2.new(0, 0, 0.5, 0)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextStrokeTransparency = a1.TextStrokeTransparency
    TextLabel.TextStrokeColor3 = a1.TextStrokeColor3
    TextLabel.TextColor3 = a1.TextColor3
    TextLabel.Text = a1.Text
    TextLabel.Parent = u22
    u24[a1] = TextLabel
    u25[TextLabel] = true
    u26[a1] = {
        (a1:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 103; upvalues: TextLabel (val), a1 (val)
            TextLabel.Text = a1.Text
        end),
        ((a1:GetPropertyChangedSignal("TextColor3")):Connect(function()
            -- Line: 106
            -- upvalues: TextLabel (val), a1 (val)
            TextLabel.TextColor3 = a1.TextColor3
        end)),
    }
end

local function clearMirrors() -- Line: 112; upvalues: u26 (val), u24 (val), u25 (val)
    for k, v in pairs(u26) do
        for i, i2 in ipairs(v) do
            i2:Disconnect()
        end

        u26[k] = nil
    end

    for k2, j in pairs(u24) do
        u25[j] = nil
        j:Destroy()

        u24[k2] = nil
    end
end

local function mirrorCount() -- Line: 126; upvalues: u24 (val)
    local v1 = 0

    for k in pairs(u24) do
        v1 = v1 + 1
    end

    return v1
end

local function sizeMirrors() -- Line: 134; upvalues: u24 (val)
    local v1 = tonumber(shared.ViewportTextScale)
    local v2 = 0.052 * (if v1 then math.clamp(v1, 0.5, 2) else 1)

    for k, v in pairs(u24) do
        if v.Size.Y.Scale ~= v2 then
            v.Size = UDim2.new(0, 0, v2, 0)
        end
    end
end

local function styleRows(a1) -- Line: 143; upvalues: u22 (ref), u25 (val), u27 (val)
    if u22 and u22.Parent then
        local Scale, v1
        local v2 = tonumber(shared.ViewportTextScale)
        local v3 = if v2 then math.clamp(v2, 0.5, 2) else 1

        for i, v in ipairs(u22:GetChildren()) do
            if v:IsA("TextLabel") and not u25[v] then
                Scale = u27[v]

                if not Scale then
                    u27[v] = v.Size.Y.Scale
                end

                v1 = a1 and Scale or Scale * v3

                if v.Size.Y.Scale ~= v1 then
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, v1, v.Size.Y.Offset)
                end
            end
        end
    end
end

local function pruneAPS() -- Line: 163; upvalues: u28 (val)
    for i = #u28, 1, -1 do
        if not u28[i].inst.Parent then
            table.remove(u28, i)
        end
    end
end

local function apsSmallSize() -- Line: 171; upvalues: u22 (ref), u24 (val)
    local v1
    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        v1 = false

        if VehicleViewport.Value ~= false then
            v1 = VehicleViewport.Value ~= 0
        end
    elseif VehicleViewport ~= nil then
        v1 = false

        if VehicleViewport ~= false then
            v1 = VehicleViewport ~= 0
        end
    else
        v1 = true
    end

    if v1 then
        return nil
    end

    if u22 and u22.Parent then
        v1 = 0

        for k in pairs(u24) do
            v1 = v1 + 1
        end

        if v1 == 0 then
            return nil
        end

        local v2 = tonumber(shared.ViewportTextScale)
        local v3 = v1 * (0.052 * (if v2 then math.clamp(v2, 0.5, 2) else 1))
            * u22.AbsoluteSize.Y
            * 1.3

        if v3 < 1 then
            return nil
        end

        return v3
    end

    return nil
end

local function apsLeftOffset() -- Line: 189; upvalues: u22 (ref)
    if u22 and u22.Parent then
        local X = u22.AbsoluteSize.X

        for i, v in ipairs(u22:GetChildren()) do
            if v:IsA("TextLabel") and X < v.AbsoluteSize.X then
                X = v.AbsoluteSize.X
            end
        end

        return X + 10
    end

    return 10
end

local function contentEdges(a1) -- Line: 202
    if a1 and a1:IsA("GuiBase2d") then
        local AbsolutePosition = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize
        local UIPadding = a1:FindFirstChildOfClass("UIPadding")
        local v1 = UIPadding
            and UIPadding.PaddingLeft.Scale * AbsoluteSize.X
                + UIPadding.PaddingLeft.Offset
            or 0
        local v2 = UIPadding
            and UIPadding.PaddingBottom.Scale * AbsoluteSize.Y
                + UIPadding.PaddingBottom.Offset
            or 0

        return AbsolutePosition.X + v1, AbsolutePosition.Y + AbsoluteSize.Y - v2
    end

    return nil
end

local function layoutAPS()
    -- Line: 213
    -- upvalues: pruneAPS (val), u28 (val), RingHud (val), u22 (ref), u24 (val), UserInputService (val)
    -- upvalues: RunService (val), apsLeftOffset (val), contentEdges (val), u33 (ref), u30 (ref), u34 (ref), u32 (ref)
    local inst, inst_2, v1, v2, v3, v4, v5, v6
    pruneAPS()

    if #u28 == 0 then
        return
    end

    if RingHud.mounted() then
        RingHud.layoutAPS(u28)
        return
    end

    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        v2 = false

        if VehicleViewport.Value ~= false then
            v2 = VehicleViewport.Value ~= 0
        end
    elseif VehicleViewport ~= nil then
        v2 = false

        if VehicleViewport ~= false then
            v2 = VehicleViewport ~= 0
        end
    else
        v2 = true
    end

    if v2 or not u22 then
        v1 = nil
    elseif u22.Parent then
        v2 = 0

        for k in pairs(u24) do
            v2 = v2 + 1
        end

        if v2 ~= 0 then
            local v7 = tonumber(shared.ViewportTextScale)
            v6 = v2 * (0.052 * (if v7 then math.clamp(v7, 0.5, 2) else 1))
                * u22.AbsoluteSize.Y
                * 1.3
            v1 = if not (v6 < 1) then v6 else nil
        else
            v1 = nil
        end
    else
        v1 = nil
    end

    local v8 = tonumber(shared.ViewportScale)
    v2 = 0.35
        * (if v8 then
            math.clamp(v8, 0.5, 2)
        else
            if shared.isMobile then
                1
            else
                if not UserInputService.TouchEnabled then
                    1.25
                else
                    if not UserInputService.MouseEnabled then
                        1
                    else
                        if not RunService:IsStudio() then 1.25 else 1)
    local v9 = tonumber(shared.ViewportTextScale)
    v6 = 15 * (if v9 then math.clamp(v9, 0.5, 2) else 1)
    local v10 = v1 and apsLeftOffset()

    for i, v in ipairs(u28) do
        inst = v.inst

        if not v1 then
            inst.Size = UDim2.new(v2, 0, v2, 0)
            inst.Position = UDim2.new(0, 0, 1, 0)
        else
            inst.Size = UDim2.new(0, v1, 0, v1)
            v3, v4 = contentEdges(inst.Parent)

            if not u33 or not v3 or u30 ~= u22 then
                inst.Position = UDim2.new(0, v10, 1, 5 - u32)
            else
                inst.Position = UDim2.new(0, math.round(u33 + v10 - v3), 1, (math.round(u34 - v4)))
            end
        end

        for i2, i3 in ipairs(v.labels) do
            inst_2 = i3.inst

            if inst_2.Parent then
                if not v1 then
                    inst_2.Size = i3.size
                    inst_2.Position = i3.pos
                    inst_2.Font = i3.font
                    inst_2.ZIndex = i3.zindex
                else
                    inst_2.Size = UDim2.new(0, v6 * i3.wide, 0, v6)
                    v5 = 0

                    if i3.drop then
                        v5 = 0.6 < i3.pos.Y.Scale and -v6 * 2 or v6
                    end

                    inst_2.Position = i3.pos + UDim2.new(0, 0, 0, v5)
                    inst_2.Font = Enum.Font.GothamBold
                    inst_2.ZIndex = 1001
                end
            end
        end
    end
end

local function stowInfo() -- Line: 263; upvalues: u21 (ref), u22 (ref), u24 (val), makeMirror (val)
    if u21 and u22 and u22.Parent then
        for i, v in ipairs(u21) do
            if v.Parent then
                for i2, i3 in ipairs(v:GetChildren()) do
                    if i3:IsA("TextLabel") and not u24[i3] then
                        makeMirror(i3)
                    end
                end
            end
        end
    end
end

local function dropInfoBinding()
    -- Line: 278
    -- upvalues: u23 (val), clearMirrors (val), u27 (val), u21 (ref), u22 (ref)
    for i, v in ipairs(u23) do
        v:Disconnect()
    end

    table.clear(u23)
    clearMirrors()
    table.clear(u27)

    u21 = nil
    u22 = nil
end

function u0.enabled() -- Line: 289
    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        if VehicleViewport.Value ~= false then
            return VehicleViewport.Value ~= 0
        end

        return false
    end

    if VehicleViewport == nil then
        return true
    end

    local v1 = false

    if VehicleViewport ~= false then
        v1 = VehicleViewport ~= 0
    end

    return v1
end

function u0.scale() -- Line: 293; upvalues: UserInputService (val), RunService (val)
    local v1 = tonumber(shared.ViewportScale)

    if v1 then
        return (math.clamp(v1, 0.5, 2))
    end

    if shared.isMobile then
        return 1
    end

    if not UserInputService.TouchEnabled then
        return 1.25
    end

    if UserInputService.MouseEnabled and not RunService:IsStudio() then
        return 1.25
    end

    return 1
end

function u0.textScale() -- Line: 297
    local v1 = tonumber(shared.ViewportTextScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

function u0.refresh() -- Line: 301; upvalues: RingHud (val), styleRows (val), layoutAPS (val)
    if not RingHud.mounted() then
        local v1
        local VehicleViewport = shared.VehicleViewport

        if typeof(VehicleViewport) == "Instance" then
            v1 = false

            if VehicleViewport.Value ~= false then
                v1 = VehicleViewport.Value ~= 0
            end
        elseif VehicleViewport ~= nil then
            v1 = false

            if VehicleViewport ~= false then
                v1 = VehicleViewport ~= 0
            end
        else
            v1 = true
        end

        styleRows(v1)
    end

    layoutAPS()
end

function u0.listOffset(a1, a2) -- Line: 308
    local v1
    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        v1 = false

        if VehicleViewport.Value ~= false then
            v1 = VehicleViewport.Value ~= 0
        end
    elseif VehicleViewport ~= nil then
        v1 = false

        if VehicleViewport ~= false then
            v1 = VehicleViewport ~= 0
        end
    else
        v1 = true
    end

    if not v1 then
        return 10
    end

    if typeof(a1) ~= "Instance" then
        return 20
    end

    local X = 0
    local Parent = false

    if typeof(a2) == "Instance" then
        Parent = a2.Parent
    end

    if Parent and Parent:IsA("GuiBase2d") then
        X = Parent.AbsolutePosition.X
    end

    return (math.max(a1.AbsolutePosition.X + a1.AbsoluteSize.X + 20 - X, 10))
end

function u0.listSize(a1) -- Line: 323; upvalues: UserInputService (val), RunService (val)
    if typeof(a1) ~= "Instance" then
        return UDim2.new(0, 0, 0, 0)
    end

    local v1 = tonumber(shared.ViewportScale)
    local v2 = if v1 then
        math.clamp(v1, 0.5, 2)
    else
        if shared.isMobile then
            1
        else
            if not UserInputService.TouchEnabled then
                1.25
            else
                if not UserInputService.MouseEnabled then
                    1
                else
                    if not RunService:IsStudio() then 1.25 else 1

    return UDim2.new(0, a1.AbsoluteSize.X / (2 * v2), 0, a1.AbsoluteSize.Y / v2)
end

local function clearBlocks(a1, a2, a3, a4) -- Line: 331; upvalues: u29 (ref)
    local v1, v2

    if not u29 then
        return a3
    end

    local v3 = u29()
    local v4 = #v3

    for i = 0, v4 do
        v2 = false

        for i2, v in ipairs(v3) do
            if v[1] < v5 + 5 then
                v1 = v[3]

                if v6 - 5 < v1 and v[2] < a3 + 5 then
                    v1 = v[4]

                    if a3 - v7 - 5 < v1 then
                        a3 = v[2] - 5
                        v2 = true
                    end
                end
            end
        end

        if not v2 then
            break
        end
    end

    return a3
end

local function queueList() -- Line: 351; upvalues: u35 (ref), u30 (ref), u0 (val), u31 (ref)
    if u35 then
        return
    end

    u35 = true
    task.defer(function() -- Line: 356; upvalues: u35 (upval), u30 (upval), u0 (upval), u31 (upval)
        u35 = false

        if u30 and u30.Parent then
            u0.placeList(u30, u31)
        end
    end)
end

function u0.placeList(a1, a2)
    -- Line: 364
    -- upvalues: RingHud (val), u30 (ref), u31 (ref), u39 (val), queueList (val), u22 (ref), u24 (val), u28 (val)
    -- upvalues: clearBlocks (val), u32 (ref), u33 (ref), u34 (ref), layoutAPS (val)
    if typeof(a1) == "Instance" and a1.Parent then
        local AbsoluteSize_4, v1, v2

        if RingHud.mounted() then
            if a1.Visible then
                a1.Visible = false
            end

            return
        end

        u30 = a1
        u31 = a2

        if not u39[a1] then
            u39[a1] = true
            local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")

            if UIListLayout then
                (UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(queueList)
            end
        end

        local Parent = a1.Parent
        local AbsolutePosition = Parent.AbsolutePosition
        local AbsoluteSize = Parent.AbsoluteSize
        local v3 = AbsolutePosition.X + a2
        local v4 = v3
        local v5 = 0
        local v6 = 0

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("TextLabel") then
                AbsoluteSize_4 = v.AbsoluteSize
                v4 = math.max(v4, v3 + AbsoluteSize_4.X)
                v6 = math.max(v6, AbsoluteSize_4.Y)

                if v.Visible then
                    v5 = v5 + AbsoluteSize_4.Y
                end
            end
        end

        local VehicleViewport = shared.VehicleViewport

        if typeof(VehicleViewport) == "Instance" then
            v2 = false

            if VehicleViewport.Value ~= false then
                v2 = VehicleViewport.Value ~= 0
            end
        elseif VehicleViewport ~= nil then
            v2 = false

            if VehicleViewport ~= false then
                v2 = VehicleViewport ~= 0
            end
        else
            v2 = true
        end

        if v2 or not u22 then
            v1 = nil
        elseif u22.Parent then
            v2 = 0

            for k in pairs(u24) do
                v2 = v2 + 1
            end

            if v2 ~= 0 then
                local v7 = tonumber(shared.ViewportTextScale)
                local v8 = v2 * (0.052 * (if v7 then math.clamp(v7, 0.5, 2) else 1))
                    * u22.AbsoluteSize.Y
                    * 1.3
                v1 = if not (v8 < 1) then v8 else nil
            else
                v1 = nil
            end
        else
            v1 = nil
        end

        if v1 then
            local inst

            for i2, i3 in ipairs(u28) do
                inst = i3.inst

                if inst.Parent then
                    v4 = math.max(v4, inst.AbsolutePosition.X + inst.AbsoluteSize.X)
                    v5 = math.max(v5, inst.AbsoluteSize.Y)
                end
            end
        end

        v1 = AbsolutePosition.Y + AbsoluteSize.Y - 5
        local v9 = math.max(0, (math.ceil(v1 - (clearBlocks(v3, v4, v1, (math.max(v5, v6)))))))
        a1.AnchorPoint = Vector2.new(0, 1)
        a1.Position = UDim2.new(0, a2, 1, -5 - v9)

        if v9 ~= u32 or v3 ~= u33 or v1 - v9 ~= u34 then
            u32 = v9
            u33 = v3
            u34 = v1 - v9

            layoutAPS()
        end
    end
end

function u0.watchBlock(a1) -- Line: 418; upvalues: queueList (val)
    if typeof(a1) ~= "Instance" then
        return
    end

    ;(a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(queueList)
    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(queueList)
    ;(a1:GetPropertyChangedSignal("Visible")):Connect(queueList)
end

function u0.setBarBlocks(a1)
    -- Line: 427
    -- upvalues: u29 (ref), RingHud (val), u35 (ref), u30 (ref), u0 (val), u31 (ref)
    u29 = a1
    RingHud.setBarBlocks(a1)

    if u35 then
        return
    end

    u35 = true
    task.defer(function() -- Line: 356; upvalues: u35 (upval), u30 (upval), u0 (upval), u31 (upval)
        u35 = false

        if u30 and u30.Parent then
            u0.placeList(u30, u31)
        end
    end)
end

function u0.apply()
    -- Line: 433
    -- upvalues: u19 (ref), RingHud (val), UserInputService (val), RunService (val), clearMirrors (val), layoutAPS (val)
    -- upvalues: u20 (ref), dropInfoBinding (val), stowInfo (val), sizeMirrors (val), styleRows (val)
    local v1, v2
    local VehicleViewport = shared.VehicleViewport

    if typeof(VehicleViewport) == "Instance" then
        v1 = false

        if VehicleViewport.Value ~= false then
            v1 = VehicleViewport.Value ~= 0
        end
    elseif VehicleViewport ~= nil then
        v1 = false

        if VehicleViewport ~= false then
            v1 = VehicleViewport ~= 0
        end
    else
        v1 = true
    end

    if u19 and RingHud.mounted() then
        local apply = RingHud.apply
        v2 = tonumber(shared.ViewportScale)
        local v3 = if v2 then
            math.clamp(v2, 0.5, 2)
        else
            if shared.isMobile then
                1
            else
                if not UserInputService.TouchEnabled then
                    1.25
                else
                    if not UserInputService.MouseEnabled then
                        1
                    else
                        if not RunService:IsStudio() then 1.25 else 1
        local v4 = tonumber(shared.ViewportTextScale)

        apply(v1, v3, if v4 then math.clamp(v4, 0.5, 2) else 1)
        clearMirrors()
        layoutAPS()

        if u20 then
            u20(v1)
        end

        return
    end

    if u19 then
        v2 = tonumber(shared.ViewportScale)
        local v5 = 0.35
            * (if v2 then
                math.clamp(v2, 0.5, 2)
            else
                if shared.isMobile then
                    1
                else
                    if not UserInputService.TouchEnabled then
                        1.25
                    else
                        if not UserInputService.MouseEnabled then
                            1
                        else
                            if not RunService:IsStudio() then 1.25 else 1)
        local v6 = UDim2.new(v5, 0, v5, 0)
        v5 = false

        for i, v in ipairs(u19) do
            if v.inst.Parent then
                v5 = true
                v.inst.Size = v6
                v.inst.Visible = v1 and v.visible
            end
        end

        if not v5 then
            u19 = nil
            u20 = nil

            dropInfoBinding()
        end
    end

    if not v1 then
        stowInfo()
        sizeMirrors()
    else
        clearMirrors()
    end

    styleRows(v1)
    layoutAPS()

    if u20 then
        u20(v1)
    end
end

function u0.attach(a1) -- Line: 474; upvalues: u19 (ref), u20 (ref), dropInfoBinding (val), RingHud (val), u0 (val)
    u19 = {}
    u20 = nil

    dropInfoBinding()

    for i, v in ipairs(a1) do
        if typeof(v) == "Instance" then
            table.insert(
                u19,
                {inst = v, visible = v.Visible}
            )
        end
    end

    local u17 = u19
    local inst = u17[1] and u17[1].inst
    local v1 = inst and inst:FindFirstAncestorWhichIsA("LayerCollector")

    if v1 then
        v1.Destroying:Once(function()
            -- Line: 487
            -- upvalues: u19 (upval), u17 (val), u20 (upval), dropInfoBinding (upval)
            if u19 == u17 then
                u19 = nil
                u20 = nil

                dropInfoBinding()
            end
        end)
    end

    RingHud.mount(a1)
    u0.apply()
end

function u0.bindVehicle(a1) -- Line: 499; upvalues: RingHud (val), u0 (val)
    RingHud.bind(a1)
    u0.apply()
end

function u0.anchor() -- Line: 504; upvalues: RingHud (val)
    return RingHud.anchor()
end

function u0.attachAPS(a1) -- Line: 508; upvalues: pruneAPS (val), u28 (val), layoutAPS (val)
    if typeof(a1) ~= "Instance" then
        return
    end

    pruneAPS()

    for i, v in ipairs(u28) do
        if v.inst == a1 then
            return
        end
    end

    local v1 = {}

    for i2, i3 in ipairs(a1:GetDescendants()) do
        if i3:IsA("TextLabel") then
            table.insert(
                v1,
                {
                    inst = i3,
                    size = i3.Size,
                    pos = i3.Position,
                    font = i3.Font,
                    zindex = i3.ZIndex,
                    wide = if i3.Name ~= "APSCooldown" then 3 else 4,
                    drop = i3.Name == "APSCooldown",
                }
            )
        end
    end

    table.insert(
        u28,
        {inst = a1, labels = v1}
    )

    layoutAPS()
end

function u0.setProcessor(a1) -- Line: 536; upvalues: u20 (ref), u0 (val)
    u20 = a1
    u0.apply()
end

function u0.bindInfoLabels(a1, a2)
    -- Line: 541
    -- upvalues: dropInfoBinding (val), RingHud (val), u0 (val), u22 (ref), u21 (ref), u23 (val), u25 (val)
    -- upvalues: layoutAPS (val)
    dropInfoBinding()

    if RingHud.mounted() then
        if typeof(a2) == "Instance" then
            a2.Visible = false
        end

        u0.apply()

        return
    end

    u22 = a2
    u21 = {}

    for i, v in ipairs(a1) do
        if typeof(v) == "Instance" then
            table.insert(u21, v)

            table.insert(
                u23,
                (v.ChildAdded:Connect(function(a1) -- Line: 557; upvalues: u0 (upval)
                    if a1:IsA("TextLabel") then
                        task.defer(u0.apply)
                    end
                end))
            )
        end
    end

    if typeof(a2) == "Instance" then
        table.insert(
            u23,
            (a2.ChildAdded:Connect(function(a1) -- Line: 568; upvalues: u25 (upval), u0 (upval)
                if a1:IsA("TextLabel") and not u25[a1] then
                    task.defer(u0.refresh)
                end
            end))
        )

        table.insert(
            u23,
            ((a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 576; upvalues: layoutAPS (upval)
                layoutAPS()
            end))
        )
    end

    u0.apply()
end

shared.refreshVehicleViewport = u0.apply

return u0