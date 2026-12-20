-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.VR.usePanel3DRenderStep
-- Decompile time: 9.35 ms

local Parent_4 = script.Parent
local Parent_3 = Parent_4.Parent.Parent.Parent
local React = require(Parent_3.React)
local Constants = require(Parent_4.Constants)

local function GetUserCFrameWorldSpace(a1, a2) -- Line: 12
    local UserCFrame = a2:GetUserCFrame(a1)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera.HeadLocked then
        UserCFrame = a2:GetUserCFrame(Enum.UserCFrame.Head):Inverse() * UserCFrame
    end

    return CurrentCamera.CFrame
        * ((CFrame.new(UserCFrame.p * CurrentCamera.HeadScale))
            * (UserCFrame - UserCFrame.p))
end

return function(a1, a2) -- Line: 24; upvalues: Constants (val), React (val), GetUserCFrameWorldSpace (val)
    if a1.anchoring == Constants.AnchoringTypes.PanelManaged
        and a1.connectPanelManagerFunction then
        return
    end

    local u11 = React.useRef(a1.offset)
    local u15 = React.useRef(nil)
    local u19 = React.useRef(false)
    local vrService = a1.vrService

    React.useEffect(
        function() -- Line: 35; upvalues: u11 (val), a1 (val)
            u11.current = a1.offset
        end,
        {}
    )

    local useCallback = React.useCallback
    local v1 = {
        a1.anchoring,
        a1.faceCamera,
        a1.lerp,
        a1.offset,
        a1.partSize,
        a1.alignedPanel,
        a1.offsetCallback,
        a1.tiltCallback,
    }
    local u39 = useCallback(
        function(a1_2)
            -- Line: 39
            -- upvalues: a1 (val), Constants (upval), vrService (val), GetUserCFrameWorldSpace (upval), u15 (val)
            -- upvalues: u19 (val), u11 (val), a2 (val)
            local Position_5, v1, v2, v3, v4, v5
            local CurrentCamera = workspace.CurrentCamera
            local CFrame_2 = CurrentCamera.CFrame
            local HeadScale = CurrentCamera.HeadScale
            local v6 = nil

            if a1.anchoring ~= Constants.AnchoringTypes.Head then
                if a1.anchoring == Constants.AnchoringTypes.Wrist then
                    if not vrService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
                        if vrService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
                            v6 = vrService:GetUserCFrame(Enum.UserCFrame.LeftHand)
                        end
                    elseif vrService.GuiInputUserCFrame == Enum.UserCFrame.LeftHand then
                        v6 = vrService:GetUserCFrame(Enum.UserCFrame.RightHand)
                    elseif vrService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
                        v6 = vrService:GetUserCFrame(Enum.UserCFrame.LeftHand)
                    end

                    if not v6 then
                        v6 = vrService:GetUserCFrame(Enum.UserCFrame.Head)
                    end

                    Position_5 = (CFrame_2 * CFrame.new(v6.Position * HeadScale)).Position

                    if a1.offsetCallback then
                        Position_5 = a1.offsetCallback({finalPosition = Position_5, cameraHeadScale = HeadScale})
                    end

                    if not a1.lerp or u11.current == nil then
                        u11.current = a1.offset
                    else
                        u11.current = u11.current:Lerp(a1.offset, 7.2 * a1_2)
                    end

                    v2 = nil

                    if u11.current ~= nil then
                        if not a1.faceCamera then
                            v3, v4, v5 = v6:ToOrientation()
                            v1 = CFrame.new(u11.current.Position * HeadScale)
                            v2 = (CFrame.new(Position_5)) * CFrame.Angles(-v3, v4, -v5)
                                * v1
                        else
                            v3 = GetUserCFrameWorldSpace(Enum.UserCFrame.Head, vrService)
                            v2 = CFrame.new(Position_5 + u11.current.Position * HeadScale, v3.Position)
                        end
                    end

                    if a1.tiltCallback then
                        v2 = a1.tiltCallback({panelCFrame = v2, cameraHeadScale = HeadScale})
                    end

                    if a2.current ~= nil then
                        a2.current.CFrame = v2
                        a2.current.Size = Vector3.new(a1.partSize.X * HeadScale, a1.partSize.Y * HeadScale, 0.05)
                    end

                    return
                end

                return
            end

            v6 = vrService:GetUserCFrame(Enum.UserCFrame.Head)
            v2 = GetUserCFrameWorldSpace(Enum.UserCFrame.Head, vrService)

            if u15.current == nil then
                u15.current = v2
            end

            assert(u15.current ~= nil, "lastLookCFrame should not be nil.")

            if (u15.current.LookVector:Dot(v2.LookVector)) < 0.85 then
                u19.current = true
            elseif 0.99 < (u15.current.LookVector:Dot(v2.LookVector)) then
                u19.current = false
            end

            if u19.current then
                u15.current = u15.current:Lerp(v2, 7.2 * a1_2)
            end

            local v7 = v2.Position + u15.current.LookVector * HeadScale * 2
            Position_5 = Vector3.new(v7.X, v2.Position.Y, v7.Z)
            local alignedPanel = a1.alignedPanel

            if alignedPanel then
                local Part = alignedPanel:GetPart()

                if Part
                    and alignedPanel:IsPositionLockedType()
                    and (alignedPanel:IsVisible() or alignedPanel.alwaysUpdatePosition) then
                    Position_5 = Vector3.new(Part.Position.X, v2.Position.Y - 0.4 * HeadScale, Part.Position.Z)
                end
            end

            if a1.offsetCallback then
                Position_5 = a1.offsetCallback({finalPosition = Position_5, cameraHeadScale = HeadScale})
            end

            if not a1.lerp or u11.current == nil then
                u11.current = a1.offset
            else
                u11.current = u11.current:Lerp(a1.offset, 7.2 * a1_2)
            end

            v2 = nil

            if u11.current ~= nil then
                if not a1.faceCamera then
                    v3, v4, v5 = v6:ToOrientation()
                    v1 = CFrame.new(u11.current.Position * HeadScale)
                    v2 = (CFrame.new(Position_5)) * CFrame.Angles(-v3, v4, -v5) * v1
                else
                    v3 = GetUserCFrameWorldSpace(Enum.UserCFrame.Head, vrService)
                    v2 = CFrame.new(Position_5 + u11.current.Position * HeadScale, v3.Position)
                end
            end

            if a1.tiltCallback then
                v2 = a1.tiltCallback({panelCFrame = v2, cameraHeadScale = HeadScale})
            end

            if a2.current ~= nil then
                a2.current.CFrame = v2
                a2.current.Size = Vector3.new(a1.partSize.X * HeadScale, a1.partSize.Y * HeadScale, 0.05)
            end
        end,
        v1
    )
    local useEffect_2 = React.useEffect
    local v2 = {a1.anchoring, u39}

    useEffect_2(
        function() -- Line: 161; upvalues: a1 (val), Constants (upval), u39 (val)
            if a1.anchoring == Constants.AnchoringTypes.World then
                return function() -- Line: 205
                end
            end

            local u5 = nil
            local u36 = nil

            local function onCurrentCameraChanged() -- Line: 166; upvalues: u5 (ref), u39 (upval)
                if u5 then
                    u5:Disconnect()
                end

                if workspace.CurrentCamera then
                    u5 = (workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(function()
                        -- Line: 173
                        -- upvalues: u39 (upval)
                        u39(0)
                    end)
                end
            end

            local u18 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(onCurrentCameraChanged)

            onCurrentCameraChanged()

            if a1.alignedPanel then
                local Part = a1.alignedPanel:GetPart()

                if Part then
                    u36 = (Part:GetPropertyChangedSignal("CFrame")):Connect(function()
                        -- Line: 186
                        -- upvalues: u39 (upval)
                        u39(0)
                    end)
                end
            end

            local u42 = a1.movementUpdateEvent:Connect(u39)

            return function() -- Line: 194; upvalues: u42 (val), u18 (ref), u5 (ref), u36 (ref)
                u42:Disconnect()
                u18:Disconnect()

                if u5 then
                    u5:Disconnect()
                end

                if u36 then
                    u36:Disconnect()
                end
            end
        end,
        v2
    )
end