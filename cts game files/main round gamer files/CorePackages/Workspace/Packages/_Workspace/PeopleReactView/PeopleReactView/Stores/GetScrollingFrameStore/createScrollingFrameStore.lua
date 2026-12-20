-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Stores.GetScrollingFrameStore.createScrollingFrameStore
-- Decompile time: 3.28 ms

local Parent = (script:FindFirstAncestor("PeopleReactView")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 16; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(0)
    local v2, u9 = Signals.createSignal(0)
    local u13, u14 = Signals.createSignal(0)
    local u18, v3 = Signals.createSignal(0)
    local v4 = Signals.createComputed(function(a1) -- Line: 24; upvalues: u13 (val), u18 (val)
        return (u13(a1)) + u18(a1)
    end)
    local u24 = nil
    local u25 = nil
    local u26 = nil

    return {
        getAbsolutePositionY = v1,
        getAbsoluteSizeY = v2,
        getCanvasPositionY = v4,
        setScrollingFrame = function(a1)
            -- Line: 32
            -- upvalues: u24 (ref), u25 (ref), u26 (ref), u4 (val), u9 (val), u14 (val)
            -- types: a1: userdata
            if u24 then
                u24:Disconnect()
            end

            if u25 then
                u25:Disconnect()
            end

            if u26 then
                u26:Disconnect()
            end

            u4(a1.AbsolutePosition.Y)
            u9(a1.AbsoluteSize.Y)
            u14(a1.CanvasPosition.Y)

            u24 = (a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                -- Line: 47
                -- upvalues: u4 (upval), a1 (val)
                u4(a1.AbsolutePosition.Y)
            end)
            u25 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 51
                -- upvalues: u9 (upval), a1 (val)
                u9(a1.AbsoluteSize.Y)
            end)
            u26 = (a1:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 55
                -- upvalues: u14 (upval), a1 (val)
                u14(a1.CanvasPosition.Y)
            end)
        end,
        setCanvasPositionYOffset = v3,
        cleanUp = function() -- Line: 60; upvalues: u24 (ref), u25 (ref), u26 (ref)
            if u24 then
                u24:Disconnect()
            end

            if u25 then
                u25:Disconnect()
            end

            if u26 then
                u26:Disconnect()
            end
        end,
    }
end