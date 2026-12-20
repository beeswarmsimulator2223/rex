-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.usePopoverSideToFitScrollingViewport
-- Decompile time: 5.49 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetScrollingFrameStore = require(PeopleReactView.Stores.GetScrollingFrameStore)
local PopoverSide = Foundation.Enums.PopoverSide

local function choosePopoverSideForViewport(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 16
    -- upvalues: PopoverSide (val)
    -- types: a3: number, a4: number, a5: number, a6: number, a7: number, a8: number
    local v1

    if a7 <= 0 then
        return a1
    end

    local u9 = a7 + a8
    local u10 = a3 - a5
    local u11 = a6 - a4

    local function spaceFor(a1) -- Line: 34; upvalues: PopoverSide (upval), u10 (val), u11 (val)
        if a1 == PopoverSide.Top then
            return u10
        end

        return u11
    end

    local function fits(a1) -- Line: 38; upvalues: PopoverSide (upval), u10 (val), u11 (val), u9 (val)
        return u9 <= (if a1 ~= PopoverSide.Top then u11 else u10)
    end

    local v2 = if (if a2 == nil then a1 else a2) ~= PopoverSide.Top then u11 else u10

    if u9 <= v2 then
        return v1
    end

    local Bottom = if v1 ~= PopoverSide.Top then PopoverSide.Top else PopoverSide.Bottom
    local v3 = if Bottom ~= PopoverSide.Top then u11 else u10

    if u9 <= v3 then
        return Bottom
    end

    if u10 < u11 then
        return PopoverSide.Bottom
    end

    return PopoverSide.Top
end

return function(a1, a2, a3, a4, a5)
    -- Line: 55
    -- upvalues: SignalsReact (val), GetScrollingFrameStore (val), React (val), choosePopoverSideForViewport (val)
    -- upvalues: Signals (val)
    -- types: a1: boolean, a4: number, a5: number
    local u8 = SignalsReact.useSignalState(GetScrollingFrameStore)
    local v1, u13 = React.useState(nil)
    local v2 = {a1, a2, a4, a5, u8}

    React.useEffect(
        function()
            -- Line: 65
            -- upvalues: a1 (val), u13 (val), a3 (val), u8 (val), choosePopoverSideForViewport (upval), a2 (val)
            -- upvalues: a4 (val), a5 (val), Signals (upval)
            if not a1 then
                u13(nil)
                return
            end

            local function updateSide()
                -- Line: 71
                -- upvalues: a3 (upval), u8 (upval), u13 (upval), choosePopoverSideForViewport (upval), a2 (upval)
                -- upvalues: a4 (upval), a5 (upval)
                local current = a3.current

                if not current then
                    return
                end

                local u5 = u8.getAbsolutePositionY(false)
                local v1 = u8.getAbsoluteSizeY(false)

                if v1 <= 0 then
                    return
                end

                local Y = current.AbsolutePosition.Y
                local u15 = Y + current.AbsoluteSize.Y
                local u16 = u5 + v1

                u13(function(a1)
                    -- Line: 87
                    -- upvalues: choosePopoverSideForViewport (upval), a2 (upval), Y (val), u15 (val), u5 (val)
                    -- upvalues: u16 (val), a4 (upval), a5 (upval)
                    return (choosePopoverSideForViewport(a2, a1, Y, u15, u5, u16, a4, a5))
                end)
            end

            local u8_2 = Signals.createEffect(function(a1) -- Line: 101; upvalues: u8 (upval), updateSide (val)
                u8.getCanvasPositionY(a1)
                u8.getAbsolutePositionY(a1)
                u8.getAbsoluteSizeY(a1)
                updateSide()
            end)
            local u9 = {}

            if a3.current then
                table.insert(u9, ((a3.current:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateSide)))
                table.insert(u9, ((a3.current:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateSide)))
            end

            return function() -- Line: 121; upvalues: u8_2 (val), u9 (val)
                u8_2()

                for i, j in u9 do
                    j:Disconnect()
                end
            end
        end,
        v2
    )

    if a1 then
        return v1 or a2
    end

    return a2
end