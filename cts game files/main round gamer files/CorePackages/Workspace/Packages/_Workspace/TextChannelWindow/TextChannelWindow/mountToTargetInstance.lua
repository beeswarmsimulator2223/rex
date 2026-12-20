-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.mountToTargetInstance
-- Decompile time: 17.42 ms

local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local Parent = script.Parent.Parent

require(Parent.React)

local ReactRoblox = require(Parent.ReactRoblox)
local FFlagExpChatTextChannelWindowFixLayerCollectorGeometry = require(script.Parent.Flags.FFlagExpChatTextChannelWindowFixLayerCollectorGeometry)
local createLayerCollectorOverlay = require(script.Parent.createLayerCollectorOverlay)
local u35 = game:DefineFastInt("ExpChatTextChannelWindowMinWidth", 200)
local u41 = game:DefineFastInt("ExpChatTextChannelWindowMinHeight", 200)
local u42 = {}

local function getEffectiveAdornee(a1) -- Line: 21; types: a1: userdata
    if a1.Adornee ~= nil then
        return a1.Adornee
    end

    local Parent = a1.Parent

    if Parent and Parent:IsA("BasePart") then
        return Parent
    end

    return nil
end

local function createOverlay(a1, a2) -- Line: 32; upvalues: CoreGui (val); types: a1: userdata, a2: userdata?
    if a2 and a2:IsA("SurfaceGui") then
        local Adornee
        local SurfaceGui = Instance.new("SurfaceGui")
        SurfaceGui.Name = "TextChannelWindowOverlay_" .. a1.Name
        SurfaceGui.ResetOnSpawn = false

        if a2.Adornee == nil then
            local Parent = a2.Parent
            Adornee = if not Parent then nil else if not Parent:IsA("BasePart") then nil else Parent
        else
            Adornee = a2.Adornee
        end

        SurfaceGui.Adornee = Adornee
        SurfaceGui.Face = a2.Face
        SurfaceGui.SizingMode = a2.SizingMode
        SurfaceGui.CanvasSize = a2.CanvasSize
        SurfaceGui.Parent = CoreGui

        return SurfaceGui
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TextChannelWindowOverlay_" .. a1.Name
    ScreenGui.ResetOnSpawn = false

    if not a2 or not a2:IsA("ScreenGui") then
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.DisplayOrder = -1
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    else
        ScreenGui.IgnoreGuiInset = a2.IgnoreGuiInset
        ScreenGui.DisplayOrder = -1
        ScreenGui.ZIndexBehavior = a2.ZIndexBehavior
    end

    ScreenGui.Parent = CoreGui

    return ScreenGui
end

local function connectGuiObjectSync(a1, a2, a3, a4)
    -- Line: 63
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: table
    local function syncTransform() -- Line: 69; upvalues: a2 (val), a1 (val)
        a2.Position = UDim2.fromOffset(a1.AbsolutePosition.X, a1.AbsolutePosition.Y)
        a2.Size = UDim2.fromOffset(a1.AbsoluteSize.X, a1.AbsoluteSize.Y)
        a2.Rotation = a1.Rotation
    end

    table.insert(a4, ((a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(syncTransform)))
    table.insert(a4, ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(syncTransform)))
    table.insert(a4, ((a1:GetPropertyChangedSignal("Rotation")):Connect(syncTransform)))
end

local function connectSurfaceGuiSync(a1, a2, a3) -- Line: 80; types: a1: userdata, a2: userdata, a3: table
    local function syncAdornee() -- Line: 81; upvalues: a2 (val), a1 (val)
        local Adornee

        if a1.Adornee == nil then
            local Parent = a1.Parent
            Adornee = if not Parent then nil else if not Parent:IsA("BasePart") then nil else Parent
        else
            Adornee = a1.Adornee
        end

        a2.Adornee = Adornee
    end

    table.insert(a3, ((a1:GetPropertyChangedSignal("Adornee")):Connect(syncAdornee)))
    table.insert(a3, ((a1:GetPropertyChangedSignal("Parent")):Connect(syncAdornee)))

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("Face")):Connect(function() -- Line: 89; upvalues: a2 (val), a1 (val)
            a2.Face = a1.Face
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("SizingMode")):Connect(function() -- Line: 95; upvalues: a2 (val), a1 (val)
            a2.SizingMode = a1.SizingMode
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("CanvasSize")):Connect(function() -- Line: 101; upvalues: a2 (val), a1 (val)
            a2.CanvasSize = a1.CanvasSize
        end))
    )
end

local function connectScreenGuiSync(a1, a2, a3) -- Line: 107; types: a1: userdata, a2: userdata, a3: table
    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("IgnoreGuiInset")):Connect(function() -- Line: 110; upvalues: a2 (val), a1 (val)
            a2.IgnoreGuiInset = a1.IgnoreGuiInset
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("ZIndexBehavior")):Connect(function() -- Line: 116; upvalues: a2 (val), a1 (val)
            a2.ZIndexBehavior = a1.ZIndexBehavior
        end))
    )
end

local function connectLayerCollectorSync(a1, a2, a3)
    -- Line: 122
    -- upvalues: connectSurfaceGuiSync (val), connectScreenGuiSync (val)
    -- types: a1: userdata?, a2: userdata, a3: table
    if a1 == nil then
        return
    end

    if a1:IsA("SurfaceGui") then
        connectSurfaceGuiSync(a1, a2, a3)
        return
    end

    if a1:IsA("ScreenGui") then
        connectScreenGuiSync(a1, a2, a3)
    end
end

local function doMount(a1, a2)
    -- Line: 137
    -- upvalues: u42 (val), FFlagExpChatTextChannelWindowFixLayerCollectorGeometry (val)
    -- upvalues: createLayerCollectorOverlay (val), createOverlay (val), ReactRoblox (val), connectGuiObjectSync (val)
    -- upvalues: connectSurfaceGuiSync (val), connectScreenGuiSync (val), u35 (val), u41 (val)
    -- types: a1: userdata
    if not a1:IsA("TextChannelWindow") or u42[a1] then
        return nil
    end

    local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")

    if v1 and not v1:IsA("ScreenGui") and not v1:IsA("SurfaceGui") then
        return nil
    end

    local u34 = if not FFlagExpChatTextChannelWindowFixLayerCollectorGeometry then
        createOverlay(a1, v1)
    else
        createLayerCollectorOverlay.create(a1, v1)
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Position = UDim2.fromOffset(a1.AbsolutePosition.X, a1.AbsolutePosition.Y)
    Frame.Size = UDim2.fromOffset(a1.AbsoluteSize.X, a1.AbsoluteSize.Y)
    Frame.Rotation = a1.Rotation
    Frame.Parent = u34
    local u57 = ReactRoblox.createRoot(Frame)

    u57:render(a2)

    local u64 = {}
    connectGuiObjectSync(a1, Frame, u34, u64)

    if FFlagExpChatTextChannelWindowFixLayerCollectorGeometry then
        createLayerCollectorOverlay.connect(v1, u34, u64)
    elseif v1 ~= nil then
        if v1:IsA("SurfaceGui") then
            connectSurfaceGuiSync(v1, u34, u64)
        elseif v1:IsA("ScreenGui") then
            connectScreenGuiSync(v1, u34, u64)
        end
    end

    local function updateEnabled() -- Line: 175; upvalues: u34 (val), a1 (val), a1 (val), u35 (upval), u41 (upval)
        local IsRendering = a1.IsRendering

        if IsRendering then
            IsRendering = false
            local X = a1.AbsoluteSize.X

            if u35 <= X then
                local Y = a1.AbsoluteSize.Y
                IsRendering = u41 <= Y
            end
        end

        u34.Enabled = IsRendering
    end

    local IsRendering = a1.IsRendering

    if IsRendering then
        IsRendering = false
        local X = a1.AbsoluteSize.X

        if u35 <= X then
            local Y = a1.AbsoluteSize.Y
            IsRendering = u41 <= Y
        end
    end

    u34.Enabled = IsRendering
    table.insert(u64, ((a1:GetPropertyChangedSignal("IsRendering")):Connect(updateEnabled)))
    table.insert(u64, ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateEnabled)))

    local function unmount() -- Line: 184; upvalues: u64 (val), u57 (val), u34 (val), u42 (upval), a1 (val)
        for i, j in u64 do
            j:Disconnect()
        end

        u57:unmount()
        u34:Destroy()

        u42[a1] = nil
    end

    table.insert(u64, (a1.Destroying:Connect(unmount)))

    u42[a1] = true

    return unmount
end

return function(a1, a2) -- Line: 199; upvalues: StarterGui (val), doMount (val); types: a1: userdata
    if a1:IsDescendantOf(StarterGui) then
        return nil
    end

    return (doMount(a1, a2))
end