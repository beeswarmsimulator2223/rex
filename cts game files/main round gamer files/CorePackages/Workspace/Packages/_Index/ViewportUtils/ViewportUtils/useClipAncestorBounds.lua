-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ViewportUtils.ViewportUtils.useClipAncestorBounds
-- Decompile time: 10.19 ms

local Parent = script:FindFirstAncestor("ViewportUtils").Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local intersectBounds = require(script.Parent.intersectBounds)
local FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold = SharedFlags.FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
local FIntLuaAppViewportBoundsScreenSizeThreshold = SharedFlags.FIntLuaAppViewportBoundsScreenSizeThreshold

local function getGuiAncestors(a1) -- Line: 17; types: a1: userdata
    local v1 = {}
    local Parent = a1.Parent

    while Parent do
        if Parent == game or not Parent:IsA("GuiObject") then
            break
        end

        table.insert(v1, Parent)

        Parent = Parent.Parent
    end

    return v1
end

local function computeBounds(a1) -- Line: 30; types: a1: userdata
    local AbsolutePosition = a1.AbsolutePosition
    return {min = AbsolutePosition, max = AbsolutePosition + a1.AbsoluteSize}
end

local function computeClipBounds(a1) -- Line: 39; upvalues: intersectBounds (val); types: a1: table
    local AbsolutePosition, v1
    local v2 = nil
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.ClipsDescendants or j:GetStyled("ClipsDescendants") == true then
            AbsolutePosition = j.AbsolutePosition
            v1 = {min = AbsolutePosition, max = AbsolutePosition + j.AbsoluteSize}
            v2 = if not v2 then v1 else intersectBounds(v2, v1)
        end
    end

    return v2
end

return function(a1)
    -- Line: 50
    -- upvalues: React (val), computeClipBounds (val), getGuiAncestors (val)
    -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (val)
    -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (val)
    -- types: a1: table?
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: a1 (val), u5 (val), computeClipBounds (upval), getGuiAncestors (upval)
            -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval)
            -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (upval)
            local connectToAncestors
            local current = if not a1 then nil else a1.current

            if not current then
                u5(nil)
                return
            end

            local u8 = {}
            local u9 = {}
            local u10 = nil

            local function cancelPendingUpdate() -- Line: 64; upvalues: u10 (ref)
                if u10 then
                    task.cancel(u10)

                    u10 = nil
                end
            end

            local function scheduleUpdateBounds()
                -- Line: 72
                -- upvalues: u10 (ref), u5 (upval), computeClipBounds (upval), u9 (ref)
                if u10 then
                    return
                end

                u10 = task.defer(function()
                    -- Line: 76
                    -- upvalues: u10 (upval), u5 (upval), computeClipBounds (upval), u9 (upval)
                    u10 = nil
                    u5((computeClipBounds(u9)))
                end)
            end

            local function disconnectAncestorConnections() -- Line: 82; upvalues: u8 (ref)
                for i, j in u8 do
                    if j.Connected then
                        j:Disconnect()
                    end
                end

                u8 = {}
            end

            function connectToAncestors()
                -- Line: 91
                -- upvalues: u10 (ref), disconnectAncestorConnections (val), u9 (ref), getGuiAncestors (upval)
                -- upvalues: current (val), u5 (upval), computeClipBounds (upval), u8 (ref), connectToAncestors (val)
                -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval)
                -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (upval)
                if u10 then
                    task.cancel(u10)

                    u10 = nil
                end

                disconnectAncestorConnections()

                u9 = getGuiAncestors(current)
                u5((computeClipBounds(u9)))

                local v1 = nil
                local v2 = nil

                for i, j in u9, v1, v2 do
                    table.insert(u8, ((j:GetPropertyChangedSignal("ClipsDescendants")):Connect(connectToAncestors)))
                    table.insert(u8, ((j:GetStyledPropertyChangedSignal("ClipsDescendants")):Connect(connectToAncestors)))

                    if j.ClipsDescendants or j:GetStyled("ClipsDescendants") == true then
                        local AbsolutePosition = j.AbsolutePosition
                        table.insert(
                            u8,
                            ((j:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                                -- Line: 115
                                -- upvalues: j (val), FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval)
                                -- upvalues: AbsolutePosition (ref), u10 (upval), u5 (upval), computeClipBounds (upval)
                                -- upvalues: u9 (upval)
                                local AbsolutePosition_2 = j.AbsolutePosition
                                local v1 = FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
                                local v2 = AbsolutePosition_2 - AbsolutePosition

                                if math.abs(v2.X) < v1 and math.abs(v2.Y) < v1 then
                                    return
                                end

                                AbsolutePosition = AbsolutePosition_2

                                if u10 then
                                    return
                                end

                                u10 = task.defer(function()
                                    -- Line: 76
                                    -- upvalues: u10 (upval), u5 (upval), computeClipBounds (upval), u9 (upval)
                                    u10 = nil
                                    u5((computeClipBounds(u9)))
                                end)
                            end))
                        )

                        local AbsoluteSize = j.AbsoluteSize
                        table.insert(
                            u8,
                            ((j:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                                -- Line: 130
                                -- upvalues: j (val), FIntLuaAppViewportBoundsScreenSizeThreshold (upval)
                                -- upvalues: AbsoluteSize (ref), u10 (upval), u5 (upval), computeClipBounds (upval)
                                -- upvalues: u9 (upval)
                                local AbsoluteSize_2 = j.AbsoluteSize
                                local v1 = FIntLuaAppViewportBoundsScreenSizeThreshold
                                local v2 = AbsoluteSize_2 - AbsoluteSize

                                if math.abs(v2.X) < v1 and math.abs(v2.Y) < v1 then
                                    return
                                end

                                AbsoluteSize = AbsoluteSize_2

                                if u10 then
                                    return
                                end

                                u10 = task.defer(function()
                                    -- Line: 76
                                    -- upvalues: u10 (upval), u5 (upval), computeClipBounds (upval), u9 (upval)
                                    u10 = nil
                                    u5((computeClipBounds(u9)))
                                end)
                            end))
                        )
                    end
                end
            end

            connectToAncestors()

            local u21 = current.AncestryChanged:Connect(function() -- Line: 149; upvalues: connectToAncestors (val)
                connectToAncestors()
            end)

            return function() -- Line: 153; upvalues: u10 (ref), u21 (val), disconnectAncestorConnections (val)
                if u10 then
                    task.cancel(u10)

                    u10 = nil
                end

                u21:Disconnect()
                disconnectAncestorConnections()
            end
        end,
        v2
    )

    return v1
end