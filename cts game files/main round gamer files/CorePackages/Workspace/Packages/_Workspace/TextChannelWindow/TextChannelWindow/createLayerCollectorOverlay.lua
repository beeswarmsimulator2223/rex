-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.createLayerCollectorOverlay
-- Decompile time: 4.98 ms

local CoreGui = game:GetService("CoreGui")

local function getEffectiveAdornee(a1) -- Line: 5; types: a1: userdata
    if a1.Adornee ~= nil then
        return a1.Adornee
    end

    local Parent = a1.Parent

    if Parent and Parent:IsA("BasePart") then
        return Parent
    end

    return nil
end

local function connectSurfaceGuiSync(a1, a2, a3) -- Line: 52; types: a1: userdata, a2: userdata, a3: table
    local function syncAdornee() -- Line: 53; upvalues: a2 (val), a1 (val)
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
        ((a1:GetPropertyChangedSignal("Face")):Connect(function() -- Line: 61; upvalues: a2 (val), a1 (val)
            a2.Face = a1.Face
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("SizingMode")):Connect(function() -- Line: 67; upvalues: a2 (val), a1 (val)
            a2.SizingMode = a1.SizingMode
            a2.CanvasSize = a1.CanvasSize
            a2.PixelsPerStud = a1.PixelsPerStud
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("CanvasSize")):Connect(function() -- Line: 76; upvalues: a2 (val), a1 (val)
            a2.CanvasSize = a1.CanvasSize
        end))
    )

    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("PixelsPerStud")):Connect(function() -- Line: 82; upvalues: a2 (val), a1 (val)
            a2.PixelsPerStud = a1.PixelsPerStud
        end))
    )
end

local function connectScreenGuiSync(a1, a2, a3) -- Line: 88; types: a1: userdata, a2: userdata, a3: table
    table.insert(
        a3,
        ((a1:GetPropertyChangedSignal("ZIndexBehavior")):Connect(function() -- Line: 91; upvalues: a2 (val), a1 (val)
            a2.ZIndexBehavior = a1.ZIndexBehavior
        end))
    )
end

return {
    create = function(a1, a2) -- Line: 16; upvalues: CoreGui (val); types: a1: userdata, a2: userdata?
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
            SurfaceGui.PixelsPerStud = a2.PixelsPerStud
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
            ScreenGui.IgnoreGuiInset = false
            ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
            ScreenGui.DisplayOrder = -1
            ScreenGui.ZIndexBehavior = a2.ZIndexBehavior
        end

        ScreenGui.Parent = CoreGui

        return ScreenGui
    end,
    connect = function(a1, a2, a3)
        -- Line: 97
        -- upvalues: connectSurfaceGuiSync (val)
        -- types: a1: userdata?, a2: userdata, a3: table
        if a1 == nil then
            return
        end

        if a1:IsA("SurfaceGui") then
            connectSurfaceGuiSync(a1, a2, a3)
            return
        end

        if a1:IsA("ScreenGui") then
            table.insert(
                a3,
                ((a1:GetPropertyChangedSignal("ZIndexBehavior")):Connect(function()
                    -- Line: 91
                    -- upvalues: a2 (val), a1 (val)
                    a2.ZIndexBehavior = a1.ZIndexBehavior
                end))
            )
        end
    end,
}