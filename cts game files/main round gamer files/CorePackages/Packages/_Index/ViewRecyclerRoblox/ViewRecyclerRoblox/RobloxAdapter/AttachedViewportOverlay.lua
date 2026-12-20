-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.AttachedViewportOverlay
-- Decompile time: 6.18 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
require(ViewRecyclerRoblox.Parent.ViewRecycler)

local ScrollbarOverlay = require(ViewRecyclerRoblox.RobloxAdapter.ScrollbarOverlay)
local v1 = {}

local function createFrame(a1, a2) -- Line: 20; types: a1: string, a2: userdata
    local Frame = Instance.new("Frame")
    Frame.Name = a1
    Frame.Active = false
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Selectable = false
    Frame.Parent = a2

    return Frame
end

function v1.new(a1, a2) -- Line: 31; upvalues: ScrollbarOverlay (val); types: a1: userdata
    local Folder = Instance.new("Folder")
    Folder.Name = "ViewRecyclerOverlayContainer"
    local Frame = Instance.new("Frame")
    Frame.Name = "ViewRecyclerOverlayBounds"
    Frame.Active = false
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Selectable = false
    Frame.Parent = Folder
    Frame.Size = UDim2.fromScale(1, 1)
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "ViewRecyclerOverlayWindow"
    Frame_2.Active = false
    Frame_2.BackgroundTransparency = 1
    Frame_2.BorderSizePixel = 0
    Frame_2.Selectable = false
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "ViewRecyclerOverlay"
    Frame_3.Active = false
    Frame_3.BackgroundTransparency = 1
    Frame_3.BorderSizePixel = 0
    Frame_3.Selectable = false
    Frame_3.Parent = Frame_2
    Frame_3.ClipsDescendants = true
    local u40 = ScrollbarOverlay.connect(a1, Frame_3, a2)
    local u41 = false

    local function synchronize() -- Line: 47; upvalues: u41 (ref), Folder (val), Frame_2 (val), a1 (val), Frame (val)
        if not u41 and Folder.Parent ~= nil then
            Frame_2.Visible = a1.Visible
            Frame_2.ZIndex = a1.ZIndex + 1
            Frame.ZIndex = Frame_2.ZIndex
            local AbsoluteSize = Frame.AbsoluteSize

            if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                local AbsoluteSize_2 = a1.AbsoluteSize
                local v1 = a1.AbsolutePosition - Frame.AbsolutePosition
                Frame_2.Size = UDim2.fromScale(AbsoluteSize_2.X / AbsoluteSize.X, AbsoluteSize_2.Y / AbsoluteSize.Y)
                local v2 = a1.AbsolutePosition - Frame_2.AbsolutePosition

                if 0.5 <= (math.abs(v2.X)) or 0.5 <= (math.abs(v2.Y)) then
                    Frame_2.Position = UDim2.fromScale(v1.X / AbsoluteSize.X, v1.Y / AbsoluteSize.Y)
                end
            end
        end
    end

    local u44 = {}
    local v1 = (a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(synchronize)
    local v2 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(synchronize)
    local v3 = (a1:GetPropertyChangedSignal("Visible")):Connect(synchronize)
    local v4 = (a1:GetPropertyChangedSignal("ZIndex")):Connect(synchronize)
    local v5 = (a1:GetPropertyChangedSignal("Parent")):Connect(function()
        -- Line: 67
        -- upvalues: u41 (ref), Folder (val), a1 (val), synchronize (val)
        if u41 then
            return
        end

        Folder.Parent = a1.Parent
        synchronize()
    end)
    local v6 = (Frame_2:GetPropertyChangedSignal("AbsolutePosition")):Connect(synchronize)
    local PropertyChangedSignal_7 = Frame:GetPropertyChangedSignal("AbsoluteSize")
    u44[1] = v1
    u44[2] = v2
    u44[3] = v3
    u44[4] = v4
    u44[5] = v5
    u44[6] = v6
    u44[7] = PropertyChangedSignal_7:Connect(synchronize)

    if not u41 then
        Folder.Parent = a1.Parent
        synchronize()
    end

    return (table.freeze({
        overlay = Frame_3,
        destroy = function() -- Line: 88; upvalues: u41 (ref), u44 (val), u40 (val), Folder (val)
            if u41 then
                return
            end

            u41 = true

            for i, j in u44 do
                j:Disconnect()
            end

            u40()
            Folder:Destroy()
        end,
    }))
end

return v1