-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useSpinDragInput
-- Decompile time: 21.91 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local AvatarSpin = script.Parent.Parent.AvatarSpin

require(AvatarSpin.AvatarSpinPhysics)

local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)

return function(a1) -- Line: 40; upvalues: React (val), GetInspectAvatarSpinIntroStore (val); types: a1: table
    local physicsRef = a1.physicsRef
    local dragRef = a1.dragRef
    local wasThrownRef = a1.wasThrownRef
    local isClosing = a1.isClosing
    local userInputService = a1.userInputService
    local clock = a1.clock
    local setFocusedId = a1.setFocusedId
    local setShowHint = a1.setShowHint
    local u12 = React.useRef(a1.onTap)
    u12.current = a1.onTap
    local u17 = React.useRef(a1.onSpinStarted)
    u17.current = a1.onSpinStarted
    local v1 = {isClosing, clock}
    local v2 = React.useCallback(
        function(a1, a2)
            -- Line: 55
            -- upvalues: dragRef (val), physicsRef (val), isClosing (val), clock (val)
            -- types: a1: userdata?, a2: userdata
            if not dragRef.current and physicsRef.current and not isClosing then
                local v1

                if not (a2.UserInputType == Enum.UserInputType.Touch)
                    and a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                dragRef.current = {
                    isSpinning = false,
                    hasMoved = false,
                    input = a2,
                    isTouch = v1,
                    startX = a2.Position.X,
                    startTime = clock(),
                    startPosition = Vector2.new(a2.Position.X, a2.Position.Y),
                    layer = a1,
                }
            end
        end,
        v1
    )
    local v3 = {userInputService, clock, setFocusedId, setShowHint}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: dragRef (val), physicsRef (val), wasThrownRef (val), clock (val), userInputService (val)
            -- upvalues: setFocusedId (val), setShowHint (val), GetInspectAvatarSpinIntroStore (upval), u17 (val)
            -- upvalues: u12 (val)
            local function isDragInput(a1, a2, a3) -- Line: 78; types: a1: table, a2: userdata
                if a1.isTouch then
                    return a2 == a1.input
                end

                return a2.UserInputType == a3
            end

            local function letGo(a1)
                -- Line: 85
                -- upvalues: dragRef (upval), physicsRef (upval), wasThrownRef (upval), clock (upval)
                -- types: a1: table
                dragRef.current = nil
                local current = physicsRef.current

                if a1.isSpinning and current then
                    wasThrownRef.current = true
                    current:dragEnd((clock()))
                end
            end

            local u7 = userInputService.InputChanged:Connect(function(a1)
                -- Line: 94
                -- upvalues: dragRef (upval), physicsRef (upval), userInputService (upval), wasThrownRef (upval)
                -- upvalues: clock (upval), setFocusedId (upval), setShowHint (upval)
                -- upvalues: GetInspectAvatarSpinIntroStore (upval), u17 (upval)
                -- types: a1: userdata
                local current = dragRef.current
                local current_2 = physicsRef.current

                if current and current_2 then
                    local MouseMovement = Enum.UserInputType.MouseMovement

                    if if not current.isTouch then
                        a1.UserInputType == MouseMovement
                    else
                        a1 == current.input then
                        if not current.isTouch
                            and not userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                            dragRef.current = nil
                            local current_3 = physicsRef.current

                            if current.isSpinning and current_3 then
                                wasThrownRef.current = true
                                current_3:dragEnd((clock()))
                            end

                            return
                        end

                        local X = a1.Position.X

                        if current.isSpinning then
                            current_2:dragMove(X, (clock()))
                            return
                        end

                        if 6
                            <= ((Vector2.new(X, a1.Position.Y)) - current.startPosition).Magnitude then
                            current.hasMoved = true
                        end

                        if (math.abs(X - current.startX)) < 6 then
                            return
                        end

                        current.isSpinning = true
                        setFocusedId(nil)
                        setShowHint(false)
                        GetInspectAvatarSpinIntroStore(false).markDragged()
                        current_2:dragStart(current.startX, current.startTime)
                        current_2:dragMove(X, (clock()))

                        local current_4 = u17.current

                        if current_4 then
                            current_4()
                        end
                    end
                end
            end)
            local u13 = userInputService.InputEnded:Connect(function(a1)
                -- Line: 130
                -- upvalues: dragRef (upval), physicsRef (upval), wasThrownRef (upval), clock (upval), u12 (upval)
                -- types: a1: userdata
                local current = dragRef.current

                if current then
                    local MouseButton1 = Enum.UserInputType.MouseButton1

                    if if not current.isTouch then
                        a1.UserInputType == MouseButton1
                    else
                        a1 == current.input then
                        dragRef.current = nil
                        local current_2 = physicsRef.current

                        if current.isSpinning and current_2 then
                            wasThrownRef.current = true
                            current_2:dragEnd((clock()))
                        end

                        if not current.isSpinning and not current.hasMoved then
                            u12.current(current)
                        end
                    end
                end
            end)
            local u19 = userInputService.WindowFocusReleased:Connect(function()
                -- Line: 141
                -- upvalues: dragRef (upval), physicsRef (upval), wasThrownRef (upval), clock (upval)
                local current = dragRef.current

                if current then
                    dragRef.current = nil
                    local current_2 = physicsRef.current

                    if current.isSpinning and current_2 then
                        wasThrownRef.current = true
                        current_2:dragEnd((clock()))
                    end
                end
            end)

            return function()
                -- Line: 148
                -- upvalues: u7 (val), u13 (val), u19 (val), dragRef (upval), physicsRef (upval), wasThrownRef (upval)
                -- upvalues: clock (upval)
                u7:Disconnect()
                u13:Disconnect()
                u19:Disconnect()

                local current = dragRef.current

                if current then
                    dragRef.current = nil
                    local current_2 = physicsRef.current

                    if current.isSpinning and current_2 then
                        wasThrownRef.current = true
                        current_2:dragEnd((clock()))
                    end
                end
            end
        end,
        v3
    )

    return {onInputBegan = v2}
end