-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.useAnimateScrollViewToSelection
-- Decompile time: 6.53 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local TweenService = game:GetService("TweenService")
local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local React = require(Parent.React)
local GamepadService = game:GetService("GamepadService")
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseAnimateScrollViewToSelectionHelper = SharedFlags.FFlagUseAnimateScrollViewToSelectionHelper
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local AnimateScrollViewToSelectionHelper = require(AppBlox.AnimateScrollViewToSelectionHelper)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: FFlagUseAnimateScrollViewToSelectionHelper (val), React (val), AnimateScrollViewToSelectionHelper (val)
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), GamepadService (val), UserGameSettings (val)
    -- upvalues: TweenService (val)
    -- types: a1: table?, a2: number, a3: boolean?
    local v1

    if FFlagUseAnimateScrollViewToSelectionHelper then
        v1 = {a1, a2, if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a3}
        React.useEffect(
            function()
                -- Line: 21
                -- upvalues: a1 (val), AnimateScrollViewToSelectionHelper (upval), a2 (val)
                -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), a3 (val)
                local u19 = nil
                local u18 = {}

                if a1 then
                    local v1, v2 = AnimateScrollViewToSelectionHelper(a1.current, a2, nil, if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a3)
                    u18 = v1
                    u19 = v2
                end

                return function() -- Line: 33; upvalues: u18 (ref), u19 (ref)
                    for i, j in u18 do
                        j:Disconnect()
                    end

                    if u19 then
                        u19:Cancel()
                    end
                end
            end,
            v1
        )

        return
    end

    v1 = {a1, a2}
    React.useEffect(
        function()
            -- Line: 49
            -- upvalues: a1 (val), GamepadService (upval), UserGameSettings (upval), TweenService (upval), a2 (val)
            local u0 = {}
            local u1 = nil

            if a1 and a1.current ~= nil then
                local current = a1.current
                local Y = current.AbsolutePosition.Y
                local Y_2 = current.AbsoluteWindowSize.Y

                table.insert(
                    u0,
                    ((current:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                        -- Line: 61
                        -- upvalues: Y (ref), current (val)
                        Y = current.AbsolutePosition.Y
                    end))
                )

                table.insert(
                    u0,
                    ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                        -- Line: 67
                        -- upvalues: Y_2 (ref), current (val)
                        Y_2 = current.AbsoluteWindowSize.Y
                    end))
                )

                table.insert(
                    u0,
                    (current.SelectionChanged:Connect(function(a1, a2_2, a3)
                        -- Line: 73
                        -- upvalues: current (val), GamepadService (upval), u1 (ref), Y_2 (ref), Y (ref)
                        -- upvalues: UserGameSettings (upval), TweenService (upval), a2 (upval)
                        -- types: a3: userdata
                        if a3 ~= nil
                            and a3:IsDescendantOf(current)
                            and not GamepadService.GamepadCursorEnabled then
                            if u1 then
                                u1:Cancel()

                                u1 = nil
                            end

                            local Y_3 = a3.AbsoluteSize.Y
                            local v1 = a3.AbsolutePosition.Y - (Y_2 * 0.5 - Y_3 * 0.5 + Y)
                            local CanvasPosition = current.CanvasPosition
                            local v2 = Vector2.new(CanvasPosition.X, CanvasPosition.Y + v1)

                            if UserGameSettings.ReducedMotion then
                                current.CanvasPosition = v2
                                return
                            end

                            u1 = TweenService:Create(
                                current,
                                TweenInfo.new(a2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
                                {CanvasPosition = v2}
                            )

                            if u1 then
                                u1:Play()
                            end
                        end
                    end))
                )
            end

            return function() -- Line: 113; upvalues: u0 (val), u1 (ref)
                for i, j in u0 do
                    j:Disconnect()
                end

                if u1 then
                    u1:Cancel()
                end
            end
        end,
        v1
    )
end