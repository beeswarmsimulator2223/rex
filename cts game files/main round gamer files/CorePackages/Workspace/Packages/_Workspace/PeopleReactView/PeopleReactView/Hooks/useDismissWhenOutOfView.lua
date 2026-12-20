-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useDismissWhenOutOfView
-- Decompile time: 4.21 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetScrollingFrameStore = require(PeopleReactView.Stores.GetScrollingFrameStore)

local function isGuiObjectOutOfScrollingFrameView(a1, a2, a3, a4)
    -- Line: 10
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1 = a3 + a4
    local v2 = true

    if not (a1 + a2 < a3) then
        v2 = v1 < a1
    end

    return v2
end

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: SignalsReact (val), GetScrollingFrameStore (val), React (val), Signals (val)
    -- types: a1: boolean, a2: function
    local u6 = SignalsReact.useSignalState(GetScrollingFrameStore)
    local v1 = {a1, a2, u6}

    React.useEffect(
        function() -- Line: 27; upvalues: a1 (val), a3 (val), u6 (val), a2 (val), Signals (upval)
            if not a1 then
                return
            end

            local u1 = false

            local function dismissIfOutOfView() -- Line: 34; upvalues: u1 (ref), a3 (upval), u6 (upval), a2 (upval)
                if u1 then
                    return
                end

                local current = a3.current

                if not current then
                    return
                end

                local v1 = u6.getAbsoluteSizeY(false)

                if v1 <= 0 then
                    return
                end

                local Y = current.AbsolutePosition.Y
                local Y_2 = current.AbsoluteSize.Y
                local v2 = u6.getAbsolutePositionY(false)
                local v3 = v2 + v1
                local v4 = true

                if not (Y + Y_2 < v2) then
                    v4 = v3 < Y
                end

                if v4 then
                    u1 = true
                    a2()
                end
            end

            local u6_2 = Signals.createEffect(function(a1) -- Line: 62; upvalues: u6 (upval), dismissIfOutOfView (val)
                u6.getCanvasPositionY(a1)
                u6.getAbsolutePositionY(a1)
                u6.getAbsoluteSizeY(a1)
                dismissIfOutOfView()
            end)
            local u20 = nil

            if a3.current then
                u20 = (a3.current:GetPropertyChangedSignal("AbsolutePosition")):Connect(dismissIfOutOfView)
            end

            return function() -- Line: 77; upvalues: u6_2 (val), u20 (ref)
                u6_2()

                if u20 then
                    u20:Disconnect()
                end
            end
        end,
        v1
    )
end