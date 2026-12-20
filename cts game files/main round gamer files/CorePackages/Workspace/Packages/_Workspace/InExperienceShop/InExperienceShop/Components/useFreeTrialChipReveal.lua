-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.useFreeTrialChipReveal
-- Decompile time: 11.22 ms

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local FFlagFreeTrialChipBuyAnimation = require(InExperienceShop.Flags.FFlagFreeTrialChipBuyAnimation)

game:DefineFastInt("FreeTrialChipRevealDurationMs", 300)

local function easeOut(a1) -- Line: 15; upvalues: TweenService (val); types: a1: number
    return TweenService:GetValue(math.clamp(a1, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

return function(a1, a2)
    -- Line: 34
    -- upvalues: React (val), RunService (val), TweenService (val), FFlagFreeTrialChipBuyAnimation (val)
    -- types: a1: boolean, a2: string?
    local u5, u6 = React.useState(nil)
    local v1, u11 = React.useState(nil)
    local u15 = React.useRef(nil)
    u15.current = v1
    local u19 = React.useRef(true)
    local u23 = React.useRef(nil)
    local u27 = React.useRef(false)
    local u31, u32 = React.useState(false)
    local u36 = React.useRef(nil)
    local u40 = React.useRef(nil)
    local u44 = React.useRef(nil)
    local v2 = {a1, u6, u11, u32}

    React.useEffect(
        function()
            -- Line: 51
            -- upvalues: a1 (val), u23 (val), u27 (val), u19 (val), u6 (val), u11 (val), u32 (val), u36 (val)
            if not a1 then
                u23.current = nil
                u27.current = false
                u19.current = true

                u6(nil)
                u11(nil)
                u32(false)

                return
            end

            local current = u36.current
            local v1 = if current == nil then nil else current:FindFirstAncestorWhichIsA("LayerCollector")

            if v1 ~= nil and not ((game:GetFastInt("FreeTrialChipRevealDurationMs")) <= 0) then
                u6(v1)
                return
            end

            u32(true)
        end,
        v2
    )

    v2 = {u31, u5, u11}
    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: u44 (val), u31 (val), u5 (val), u15 (val), u23 (val), u27 (val), u19 (val), u11 (val)
            local current = u44.current

            if not u31 and u5 ~= nil and current ~= nil then
                local function publishRevealChipSize(a1)
                    -- Line: 83
                    -- upvalues: u15 (upval), u23 (upval), u27 (upval), u19 (upval), u11 (upval)
                    -- types: a1: userdata
                    local current

                    if u15.current == nil then
                        current = u23.current

                        if current ~= nil
                            and a1.X == current.X
                            and a1.Y == current.Y then
                            return
                        end

                        if current ~= nil then
                            u23.current = nil
                            u27.current = false
                            u19.current = true
                        end

                        u15.current = a1
                        u11(a1)

                        return
                    end

                    if not (a1.X <= 0) and not (a1.Y <= 0) then
                        current = u23.current

                        if current ~= nil
                            and a1.X == current.X
                            and a1.Y == current.Y then
                            return
                        end

                        if current ~= nil then
                            u23.current = nil
                            u27.current = false
                            u19.current = true
                        end

                        u15.current = a1
                        u11(a1)
                    end
                end

                publishRevealChipSize(current.AbsoluteSize)

                local u15_2 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 103
                    -- upvalues: publishRevealChipSize (val), current (val)
                    publishRevealChipSize(current.AbsoluteSize)
                end)

                return function() -- Line: 106; upvalues: u15_2 (val)
                    u15_2:Disconnect()
                end
            end
        end,
        v2
    )

    local u63 = v1 ~= nil
    local v3 = {u31, u63, u5, u32}

    React.useEffect(
        function()
            -- Line: 112
            -- upvalues: u44 (val), u40 (val), u31 (val), u63 (val), u5 (val), RunService (upval), TweenService (upval)
            -- upvalues: u23 (val), u19 (val), u32 (val)
            local current = u44.current
            local current_2 = u40.current

            if not u31 and u63 and u5 ~= nil and current ~= nil and current_2 ~= nil then
                local u7 = u5

                local function getRestPosition() -- Line: 120; upvalues: current_2 (val), u7 (val)
                    return current_2.AbsolutePosition - u7.AbsolutePosition
                end

                local FastInt = game:GetFastInt("FreeTrialChipRevealDurationMs")
                local X = u7.AbsoluteSize.X
                current.Position = UDim2.fromOffset(X, (current_2.AbsolutePosition - u7.AbsolutePosition).Y)
                local u23_2 = 0
                local u24 = nil
                u24 = RunService.Heartbeat:Connect(function(a1)
                    -- Line: 131
                    -- upvalues: u23_2 (ref), current_2 (val), u7 (val), FastInt (val), TweenService (upval)
                    -- upvalues: current (val), X (val), u24 (ref), u23 (upval), u19 (upval), u32 (upval)
                    -- types: a1: number
                    local v1
                    u23_2 = u23_2 + a1 * 1000
                    local v2 = current_2.AbsolutePosition - u7.AbsolutePosition

                    if not (FastInt > 0) then
                        v1 = 1
                    else
                        local v3 = u23_2 / FastInt
                        v1 = TweenService:GetValue(math.clamp(v3, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    end

                    current.Position = UDim2.fromOffset(X + (v2.X - X) * v1, v2.Y)

                    if FastInt <= u23_2 then
                        if u24 ~= nil then
                            u24:Disconnect()
                        end

                        u23.current = nil
                        u19.current = true

                        u32(true)
                    end
                end)

                return function() -- Line: 148; upvalues: u24 (ref)
                    if u24 ~= nil then
                        u24:Disconnect()
                    end
                end
            end
        end,
        v3
    )

    if FFlagFreeTrialChipBuyAnimation then
        local u85 = React.useRef(nil)
        local v4 = {a1, a2, u6, u32}

        React.useLayoutEffect(
            function()
                -- Line: 159
                -- upvalues: a2 (val), a1 (val), u85 (val), u36 (val), u23 (val), u15 (val), u27 (val), u19 (val)
                -- upvalues: u6 (val), u32 (val)
                if a2 ~= nil and a1 then
                    local current = u85.current
                    u85.current = a2

                    if current ~= nil and current ~= a2 then
                        local current_2 = u36.current
                        local v1 = if current_2 == nil then
                            nil
                        else
                            current_2:FindFirstAncestorWhichIsA("LayerCollector")

                        if v1 ~= nil and not ((game:GetFastInt("FreeTrialChipRevealDurationMs")) <= 0) then
                            u23.current = u15.current
                            u27.current = true
                            u19.current = false

                            u6(v1)
                            u32(false)

                            return
                        end

                        return
                    end

                    return
                end

                u85.current = nil
            end,
            v4
        )
    end

    return {
        isSettled = u31,
        revealLayer = u5,
        revealChipSize = v1,
        revealSizeIsOwnRef = u19,
        sampleOnSettleRef = u27,
        slotRef = u36,
        placeholderRef = u40,
        revealRef = u44,
    }
end