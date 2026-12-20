-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.ReparentableHost
-- Decompile time: 1.87 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local SlotGeometry = require(ViewRecyclerRoblox.RobloxAdapter.SlotGeometry)
local GuiService = game:GetService("GuiService")
local u23 = {}

function u23.clearSelection(a1) -- Line: 15; upvalues: GuiService (val); types: a1: userdata
    local SelectedObject = GuiService.SelectedObject

    if SelectedObject ~= nil then
        if SelectedObject == a1 or SelectedObject:IsDescendantOf(a1) then
            GuiService.SelectedObject = nil
        end
    end
end

function u23.create(a1) -- Line: 22; types: a1: string
    local Frame = Instance.new("Frame")
    Frame.Name = a1
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new()
    Frame.Size = UDim2.new()

    return Frame
end

function u23.place(a1, a2)
    -- Line: 32
    -- upvalues: FFlagViewRecyclerReact084 (val), SlotGeometry (val)
    -- types: a1: userdata, a2: table
    a1.AutomaticSize = a2.automaticSize

    if FFlagViewRecyclerReact084 then
        a1.Position = UDim2.new()
    end

    a1.Size = SlotGeometry.getHostSize(a2.automaticSize)
    a1.Parent = a2.placeholder
end

function u23.detach(a1) -- Line: 42; upvalues: u23 (val); types: a1: userdata
    u23.clearSelection(a1)

    a1.Parent = nil
end

function u23.destroy(a1) -- Line: 47; upvalues: u23 (val); types: a1: userdata
    u23.detach(a1)
    a1:Destroy()
end

return u23