-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.useFreeTrialChipDismiss
-- Decompile time: 9.02 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local ControlState = require(Parent.Foundation).Enums.ControlState
local submitFreeTrialTopBarChip = require(InExperienceShop.submitFreeTrialTopBarChip)
local getChipDismissInput = require(script.Parent.getChipDismissInput)
local isDismissSwipe = require(script.Parent.isDismissSwipe)

return function(a1)
    -- Line: 36
    -- upvalues: React (val), getChipDismissInput (val), ControlState (val), submitFreeTrialTopBarChip (val)
    -- upvalues: isDismissSwipe (val)
    -- types: a1: table
    local isVisible = a1.isVisible
    local isSettled = a1.isSettled
    local revealLayer = a1.revealLayer
    local chipRef = a1.chipRef
    local v1, u9 = React.useState(false)
    local u13 = React.useRef(false)
    local u17 = React.useRef(nil)
    local u19, u20 = getChipDismissInput()

    local function cancelHoverHide() -- Line: 46; upvalues: u17 (val)
        local current = u17.current

        if current ~= nil then
            task.cancel(current)

            u17.current = nil
        end
    end

    local function showCloseButton() -- Line: 54; upvalues: u17 (val), u9 (val)
        local current = u17.current

        if current ~= nil then
            task.cancel(current)

            u17.current = nil
        end

        u9(true)
    end

    local function scheduleHideCloseButton() -- Line: 59; upvalues: u17 (val), u9 (val)
        local current = u17.current

        if current ~= nil then
            task.cancel(current)

            u17.current = nil
        end

        u17.current = task.delay(
            0.15,
            function() -- Line: 61; upvalues: u17 (upval), u9 (upval)
                u17.current = nil
                u9(false)
            end
        )
    end

    local u31 = React.useRef(function(a1) -- Line: 93; types: a1: userdata
    end)
    local u35 = React.useRef(function(a1) -- Line: 94; types: a1: userdata
    end)
    local v2 = {isVisible, isSettled, revealLayer, u19, u20}

    React.useLayoutEffect(
        function()
            -- Line: 96
            -- upvalues: chipRef (val), isVisible (val), u19 (val), u17 (val), u9 (val), u20 (val)
            -- upvalues: isDismissSwipe (upval), u13 (val), submitFreeTrialTopBarChip (upval), u31 (val), u35 (val)
            local current = chipRef.current

            if current ~= nil and isVisible then
                local u3 = {}

                if u19 then
                    table.insert(
                        u3,
                        (current.MouseEnter:Connect(function() -- Line: 106; upvalues: u17 (upval), u9 (upval)
                            local current = u17.current

                            if current ~= nil then
                                task.cancel(current)

                                u17.current = nil
                            end

                            u9(true)
                        end))
                    )

                    table.insert(
                        u3,
                        (current.MouseLeave:Connect(function() -- Line: 112; upvalues: u17 (upval), u9 (upval)
                            local current = u17.current

                            if current ~= nil then
                                task.cancel(current)

                                u17.current = nil
                            end

                            u17.current = task.delay(
                                0.15,
                                function() -- Line: 61; upvalues: u17 (upval), u9 (upval)
                                    u17.current = nil
                                    u9(false)
                                end
                            )
                        end))
                    )
                end

                if u20 then
                    local u22 = nil

                    local function onTouchBegan(a1) -- Line: 120; upvalues: u22 (ref); types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.Touch then
                            u22 = a1.Position
                        end
                    end

                    local function onTouchEnded(a1)
                        -- Line: 125
                        -- upvalues: u22 (ref), isDismissSwipe (upval), u13 (upval), submitFreeTrialTopBarChip (upval)
                        -- types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.Touch and u22 ~= nil then
                            local v1 = a1.Position - u22
                            u22 = nil

                            if isDismissSwipe(v1.X, v1.Y) then
                                u13.current = true
                                submitFreeTrialTopBarChip.dismiss()
                            end
                        end
                    end

                    u31.current = onTouchBegan
                    u35.current = onTouchEnded

                    table.insert(u3, (current.InputBegan:Connect(onTouchBegan)))
                    table.insert(u3, (current.InputEnded:Connect(onTouchEnded)))
                end

                return function() -- Line: 142; upvalues: u31 (upval), u35 (upval), u3 (val), u17 (upval)
                    function u31.current(a1) -- Line: 143; types: a1: userdata
                    end

                    function u35.current(a1) -- Line: 144; types: a1: userdata
                    end

                    for i, j in u3 do
                        j:Disconnect()
                    end

                    local current = u17.current

                    if current ~= nil then
                        task.cancel(current)

                        u17.current = nil
                    end
                end
            end
        end,
        v2
    )

    return {
        hovered = v1,
        pointerDismiss = u19,
        onChipStateChanged = function(a1) -- Line: 67; upvalues: ControlState (upval), u17 (val), u9 (val)
            if a1 ~= ControlState.Hover and a1 ~= ControlState.Selected then
                if a1 == ControlState.Default or a1 == ControlState.Initialize then
                    local current = u17.current

                    if current ~= nil then
                        task.cancel(current)

                        u17.current = nil
                    end

                    u17.current = task.delay(
                        0.15,
                        function() -- Line: 61; upvalues: u17 (upval), u9 (upval)
                            u17.current = nil
                            u9(false)
                        end
                    )
                end

                return
            end

            local current_2 = u17.current

            if current_2 ~= nil then
                task.cancel(current_2)

                u17.current = nil
            end

            u9(true)
        end,
        onCloseActivated = function() -- Line: 75; upvalues: submitFreeTrialTopBarChip (upval)
            submitFreeTrialTopBarChip.dismiss()
        end,
        onCloseStateChanged = function(a1) -- Line: 79; upvalues: ControlState (upval), u17 (val), u9 (val)
            if a1 == ControlState.Hover or a1 == ControlState.Pressed then
                local current = u17.current

                if current ~= nil then
                    task.cancel(current)

                    u17.current = nil
                end

                u9(true)
            end
        end,
        onTouchBegan = function(a1) -- Line: 159; upvalues: u31 (val); types: a1: userdata
            u31.current(a1)
        end,
        onTouchEnded = function(a1) -- Line: 162; upvalues: u35 (val); types: a1: userdata
            u35.current(a1)
        end,
        consumeSuppressedActivation = function() -- Line: 85; upvalues: u13 (val)
            if not u13.current then
                return false
            end

            u13.current = false

            return true
        end,
    }
end