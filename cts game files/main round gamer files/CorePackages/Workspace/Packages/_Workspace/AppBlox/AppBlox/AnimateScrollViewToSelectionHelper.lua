-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.AnimateScrollViewToSelectionHelper
-- Decompile time: 9.53 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local CenterOnFocusScroll = require(AppBlox.CenterOnFocusScroll)
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local u39 = game:DefineFastFlag("AnimateScrollViewIgnoreStaleSelection", false)

function AnimateScrollViewToSelectionHelper(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: GamepadService (val), u39 (val), GuiService (val), FFlagLuaAppMediaGalleryGamepadSupport (val)
    -- upvalues: CenterOnFocusScroll (val), UserGameSettings (val), TweenService (val)
    -- types: a1: userdata?, a2: number, a3: function?, a4: boolean?
    local v1 = {}
    local u5 = nil

    if not a1 then
        return v1
    end

    local Y = a1.AbsolutePosition.Y
    local Y_2 = a1.AbsoluteWindowSize.Y

    table.insert(
        v1,
        ((a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(function() -- Line: 29; upvalues: Y (ref), a1 (val)
            Y = a1.AbsolutePosition.Y
        end))
    )

    table.insert(
        v1,
        ((a1:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
            -- Line: 35
            -- upvalues: Y_2 (ref), a1 (val)
            Y_2 = a1.AbsoluteWindowSize.Y
        end))
    )

    table.insert(
        v1,
        (a1.SelectionChanged:Connect(function(a1_2, a2_2, a3_2)
            -- Line: 41
            -- upvalues: a1 (val), GamepadService (upval), u39 (upval), GuiService (upval), u5 (ref)
            -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), a4 (val), CenterOnFocusScroll (upval), Y (ref)
            -- upvalues: Y_2 (ref), UserGameSettings (upval), a3 (val), TweenService (upval), a2 (val)
            -- types: a3_2: userdata
            if a3_2 and a3_2:IsDescendantOf(a1) and not GamepadService.GamepadCursorEnabled then
                local v1

                if u39
                    and a3_2 ~= GuiService.SelectedCoreObject
                    and a3_2 ~= GuiService.SelectedObject then
                    return
                end

                if u5 then
                    u5:Cancel()

                    u5 = nil
                end

                local Y_3 = a3_2.AbsoluteSize.Y
                local Y_4 = a3_2.AbsolutePosition.Y
                local CanvasPosition = a1.CanvasPosition

                if FFlagLuaAppMediaGalleryGamepadSupport and a4 then
                    local v2 = CenterOnFocusScroll.getRevealOnlyCanvasY(Y_4, Y_3, CanvasPosition, Y, Y_2)

                    if v2 == nil then
                        return
                    end

                    v1 = Vector2.new(CanvasPosition.X, v2)

                    if UserGameSettings.ReducedMotion then
                        a1.CanvasPosition = v1
                        return
                    end

                    if a3 and a3() then
                        a1.CanvasPosition = v1
                        return
                    end

                    u5 = TweenService:Create(
                        a1,
                        TweenInfo.new(a2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
                        {CanvasPosition = v1}
                    )

                    if u5 then
                        u5:Play()
                    end

                    return
                end

                v1 = Vector2.new(CanvasPosition.X, CanvasPosition.Y + (Y_4 - (Y_2 * 0.5 - Y_3 * 0.5 + Y)))

                if UserGameSettings.ReducedMotion then
                    a1.CanvasPosition = v1
                    return
                end

                if a3 and a3() then
                    a1.CanvasPosition = v1
                    return
                end

                u5 = TweenService:Create(
                    a1,
                    TweenInfo.new(a2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
                    {CanvasPosition = v1}
                )

                if u5 then
                    u5:Play()
                end
            end
        end))
    )

    return v1, u5
end

return AnimateScrollViewToSelectionHelper