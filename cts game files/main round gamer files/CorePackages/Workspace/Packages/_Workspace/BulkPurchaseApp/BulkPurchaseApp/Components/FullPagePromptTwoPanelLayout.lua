-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.FullPagePromptTwoPanelLayout
-- Decompile time: 3.33 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useScreenSize = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local constants = require(BulkPurchaseApp.constants)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), useScreenSize (val), useDesignTokens (val), constants (val)
    -- types: a1: table
    local v1, u8 = React.useBinding(Vector2.new(0, 0))
    local v2 = useScreenSize()
    local u12 = useDesignTokens()
    local Size_300 = u12.Size.Size_300
    local u22 = false

    if v2.X < constants.MOBILE_BREAKPOINT then
        u22 = v2.X < v2.Y
    end

    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = a1.size,
        LayoutOrder = a1.LayoutOrder,
    }
    local v4 = {
        StartSlot = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = v1:map(function(a1) -- Line: 30; upvalues: u22 (val), u12 (val), Size_300 (val); types: a1: userdata
                    if u22 then
                        return (UDim2.new(1, 0, 1, -(a1.Y + u12.Size.Size_600)))
                    end

                    return (UDim2.new(0.5, -Size_300, 1, 0))
                end),
            },
            a1.startSlot
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {}
    local v6 = if not u22 then UDim2.new(0.5, -Size_300, 0, 0) else UDim2.new(1, 0, 0, 0)
    v5.Size = v6
    v6 = if not u22 then UDim2.new(0.5, Size_300, 0, 0) else UDim2.new(0, 0, 1, 0)
    v5.Position = v6
    v6 = if not u22 then Vector2.new(0, 0) else Vector2.new(0, 1)
    v5.AnchorPoint = v6
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.AutomaticSize = Enum.AutomaticSize.Y

    v5[React.Change.AbsoluteSize] = function(a1) -- Line: 45; upvalues: u8 (val)
        u8(a1.AbsoluteSize)
    end

    v4.EndSlot = createElement_3("Frame", v5, a1.endSlot)

    return createElement("Frame", v3, v4)
end