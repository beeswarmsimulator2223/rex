-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer
-- Decompile time: 6.41 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")

require(ViewRecyclerRoblox.Parent.ViewRecycler)

local SlotGeometry = require(ViewRecyclerRoblox.RobloxAdapter.SlotGeometry)
local u22 = {}

function u22.createState() -- Line: 28
    return {anchorPointInitialized = false}
end

local function resetAppliedState(a1) -- Line: 41; types: a1: table
    a1.anchorPointInitialized = false
    a1.position = nil
    a1.size = nil
    a1.automaticSize = nil
    a1.visible = nil
    a1.zIndex = nil
end

function u22.getGeometry(a1, a2, a3, a4, a5, a6)
    -- Line: 50
    -- upvalues: SlotGeometry (val)
    -- types: a4: boolean, a5: number, a6: table?
    local v1, v2

    if a2.mainAxisOffset ~= nil then
        v1 = {startOffset = a2.mainAxisOffset}
        local mainAxisLength = a2.mainAxisLength or a1.length
        v1.length = mainAxisLength
        a1 = v1
        a5 = 0
    end

    v1, v2 = SlotGeometry.get(a1, a3, a4, a5)
    local v3 = a6 or {}
    v3.position = v1
    v3.size = v2
    v3.automaticSize = SlotGeometry.getAutomaticSize(a3, a4)
    v3.zIndexOffset = a2.zIndex

    return v3
end

function u22.place(a1, a2, a3, a4, a5)
    -- Line: 74
    -- types: a1: userdata, a2: userdata, a3: table, a4: table, a5: boolean
    local v1 = 0

    if a1.Parent ~= a2 or a4.parent ~= a2 then
        if a1.Parent ~= a2 then
            a1.Parent = a2
            v1 = v1 + 1
        end

        a4.parent = a2
        a4.anchorPointInitialized = false
        a4.position = nil
        a4.size = nil
        a4.automaticSize = nil
        a4.visible = nil
        a4.zIndex = nil
    end

    if not a4.anchorPointInitialized then
        a1.AnchorPoint = Vector2.zero
        a4.anchorPointInitialized = true
        v1 = v1 + 1
    end

    if a4.position ~= a3.position then
        a1.Position = a3.position
        a4.position = a3.position
        v1 = v1 + 1
    end

    if a4.size ~= a3.size then
        a1.Size = a3.size
        a4.size = a3.size
        v1 = v1 + 1
    end

    if a4.automaticSize ~= a3.automaticSize then
        a1.AutomaticSize = a3.automaticSize
        a4.automaticSize = a3.automaticSize
        v1 = v1 + 1
    end

    if a4.visible ~= a5 then
        a1.Visible = a5
        a4.visible = a5
        v1 = v1 + 1
    end

    local unpinnedZIndex = nil
    local zIndexOffset = a3.zIndexOffset

    if zIndexOffset ~= nil then
        if a4.unpinnedZIndex == nil then
            a4.unpinnedZIndex = a1.ZIndex
        end

        unpinnedZIndex = a4.unpinnedZIndex + zIndexOffset
    elseif a4.unpinnedZIndex ~= nil then
        unpinnedZIndex = a4.unpinnedZIndex
        a4.unpinnedZIndex = nil
    end

    if unpinnedZIndex ~= nil and a4.zIndex ~= unpinnedZIndex then
        a1.ZIndex = unpinnedZIndex
        a4.zIndex = unpinnedZIndex

        return v1 + 1
    end

    if unpinnedZIndex == nil then
        a4.zIndex = a1.ZIndex
    end

    return v1
end

function u22.updatePosition(a1, a2, a3) -- Line: 137; types: a1: userdata, a2: table, a3: table
    if a3.position == a2.position then
        return false
    end

    a1.Position = a2.position
    a3.position = a2.position

    return true
end

function u22.hide(a1, a2) -- Line: 146; types: a1: userdata, a2: table
    if a2.visible ~= false then
        a1.Visible = false
        a2.visible = false
    end
end

if FFlagViewRecyclerReact084 then
    function u22.release(a1, a2) -- Line: 155; types: a1: userdata, a2: table
        local v1 = 0

        if a2.unpinnedZIndex ~= nil then
            if a1.ZIndex ~= a2.unpinnedZIndex then
                a1.ZIndex = a2.unpinnedZIndex
                v1 = v1 + 1
            end

            a2.unpinnedZIndex = nil
        end

        if a1.Visible then
            a1.Visible = false
            v1 = v1 + 1
        end

        a2.parent = nil
        a2.anchorPointInitialized = false
        a2.position = nil
        a2.size = nil
        a2.automaticSize = nil
        a2.visible = nil
        a2.zIndex = nil

        return v1
    end
end

function u22.detach(a1, a2)
    -- Line: 174
    -- upvalues: FFlagViewRecyclerReact084 (val), u22 (val)
    -- types: a1: userdata, a2: table
    local v1

    if not FFlagViewRecyclerReact084 then
        v1 = 0

        if a2.unpinnedZIndex ~= nil then
            if a1.ZIndex ~= a2.unpinnedZIndex then
                a1.ZIndex = a2.unpinnedZIndex
                v1 = v1 + 1
            end

            a2.unpinnedZIndex = nil
        end

        if a1.Visible then
            a1.Visible = false
            v1 = v1 + 1
        end
    else
        v1 = u22.release(a1, a2)
    end

    if a1.Parent ~= nil then
        a1.Parent = nil
        v1 = v1 + 1
    end

    if not FFlagViewRecyclerReact084 then
        a2.parent = nil
        a2.anchorPointInitialized = false
        a2.position = nil
        a2.size = nil
        a2.automaticSize = nil
        a2.visible = nil
        a2.zIndex = nil
    end

    return v1
end

if not FFlagViewRecyclerReact084 then
    function u22.detachForTransfer(a1, a2) -- Line: 205; upvalues: u22 (val); types: a1: userdata, a2: table
        local v1 = u22.detach(a1, a2)

        if a1.Position ~= UDim2.new() then
            a1.Position = UDim2.new()
            v1 = v1 + 1
        end

        if a1.Size ~= UDim2.new() then
            a1.Size = UDim2.new()
            v1 = v1 + 1
        end

        if a1.AutomaticSize ~= Enum.AutomaticSize.None then
            a1.AutomaticSize = Enum.AutomaticSize.None
            v1 = v1 + 1
        end

        return v1
    end
end

return u22