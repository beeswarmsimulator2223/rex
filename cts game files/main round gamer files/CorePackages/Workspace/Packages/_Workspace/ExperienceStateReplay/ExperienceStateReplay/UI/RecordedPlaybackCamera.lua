-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.RecordedPlaybackCamera
-- Decompile time: 36.77 ms

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local CreateTemporaryOverlay = require(script.Parent.CreateTemporaryOverlay)
local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)
local RecordedReticleAlignment = require(script.Parent.RecordedReticleAlignment)
local RecordedScreenContext = require(script.Parent.RecordedScreenContext)
local u35 = game:DefineFastFlag("ExperienceStateReplayAimAlignmentProbe", false)
local u41 = game:DefineFastFlag("ExperienceStateReplayCenterRecordedReticle", false)
local FFlagExperienceStateReplayRestoreRecordedClothing = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)
local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)
local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

return {
    create = function()
        -- Line: 21
        -- upvalues: RecordedReticleAlignment (val), FFlagExperienceStateReplayRecordedViewportEvent (val), u41 (val)
        -- upvalues: u35 (val), RecordedScreenContext (val), Workspace (val), Players (val)
        -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (val), AimAlignmentProbe (val)
        -- upvalues: FFlagExperienceStateReplayUseRecordedCurrentCamera (val), CreateTemporaryOverlay (val)
        local u0 = {}
        local u1 = nil
        local u2 = false
        local u3 = nil
        local u4 = nil
        local u5 = {}
        local u6 = nil
        local u7 = nil
        local u8 = false
        local u9 = nil
        local u10 = 0
        local u11 = nil
        local u12 = false
        local u13 = false
        local u14 = 0
        local u17 = RecordedReticleAlignment.create()
        local u24 = if not FFlagExperienceStateReplayRecordedViewportEvent then
            nil
        else
            if u41 then
                RecordedScreenContext.start()
            else
                if not u35 then nil else RecordedScreenContext.start()
        local u25 = false
        local u26 = nil
        local u27 = {}
        local u28 = {"BasePart", "Decal", "Beam", "ParticleEmitter", "Trail"}

        local function clearRecordedPovCameraState() -- Line: 58; upvalues: u6 (ref), u7 (ref)
            if u6 ~= nil then
                local camera = u6.camera

                if camera.Parent ~= nil then
                    camera.CameraType = u6.cameraType
                    camera.CameraSubject = u6.cameraSubject
                    camera.Focus = u6.focus
                    camera.FieldOfView = u6.fieldOfView
                end

                u6 = nil
            end

            u7 = nil
        end

        local function captureRecordedPovCameraState(a1)
            -- Line: 73
            -- upvalues: u6 (ref), u7 (ref), u9 (ref), u10 (ref), u11 (ref)
            if u6 ~= nil and u6.camera == a1 then
                return
            end

            if u6 ~= nil then
                local camera = u6.camera

                if camera.Parent ~= nil then
                    camera.CameraType = u6.cameraType
                    camera.CameraSubject = u6.cameraSubject
                    camera.Focus = u6.focus
                    camera.FieldOfView = u6.fieldOfView
                end

                u6 = nil
            end

            u7 = nil
            u9 = nil
            u10 = 0

            if u11 ~= nil and u11.camera ~= a1 then
                u11 = nil
            end

            u6 = {
                camera = a1,
                cameraType = a1.CameraType,
                cameraSubject = a1.CameraSubject,
                focus = a1.Focus,
                fieldOfView = a1.FieldOfView,
            }
        end

        local function restoreViewmodelPart(a1, a2) -- Line: 94
            local v1 = a1.originalProperties[a2]

            if v1 ~= nil then
                if v1.anchored ~= nil and a2:IsA("BasePart") then
                    a2.Anchored = v1.anchored
                end

                a2.LocalTransparencyModifier = v1.localTransparencyModifier
            end
        end

        local function hasLocalTransparencyModifier(a1) -- Line: 104; upvalues: u28 (val)
            for i, j in u28 do
                if a1:IsA(j) then
                    return true
                end
            end

            return false
        end

        local function removeCachedViewmodelPart(a1, a2) -- Line: 113
            local v1 = a1.partIndices[a2]

            if v1 == nil then
                return
            end

            local v2 = a1.parts[#a1.parts]
            a1.parts[v1] = v2
            a1.parts[#a1.parts] = nil
            a1.partIndices[a2] = nil

            if v2 ~= a2 then
                a1.partIndices[v2] = v1
            end

            a1.originalProperties[a2] = nil
        end

        local function getViewmodelParts(a1) -- Line: 129; upvalues: u0 (ref), u28 (val)
            local v1 = u0[a1]

            if v1 ~= nil then
                return v1.parts
            end

            local u8 = {parts = {}, partIndices = {}, originalProperties = {}}

            local function addPart(a1) -- Line: 140; upvalues: u28 (upval), u8 (ref)
                for i, j in u28 do
                    if a1:IsA(j) then
                        if u8.partIndices[a1] == nil then
                            table.insert(u8.parts, a1)

                            u8.partIndices[a1] = #u8.parts
                            u8.originalProperties[a1] = {
                                anchored = if not a1:IsA("BasePart") then nil else a1.Anchored,
                                localTransparencyModifier = a1.LocalTransparencyModifier,
                            }
                        end

                        return
                    end
                end

                if false then
                    table.insert(u8.parts, a1)

                    u8.partIndices[a1] = #u8.parts
                    u8.originalProperties[a1] = {
                        anchored = if not a1:IsA("BasePart") then nil else a1.Anchored,
                        localTransparencyModifier = a1.LocalTransparencyModifier,
                    }
                end
            end

            for i, j in a1:GetDescendants() do
                addPart(j)
            end

            u8.descendantAdded = a1.DescendantAdded:Connect(addPart)
            u8.descendantRemoving = a1.DescendantRemoving:Connect(function(a1) -- Line: 154; upvalues: u8 (ref)
                local v1 = u8.originalProperties[a1]

                if v1 ~= nil then
                    if v1.anchored ~= nil and a1:IsA("BasePart") then
                        a1.Anchored = v1.anchored
                    end

                    a1.LocalTransparencyModifier = v1.localTransparencyModifier
                end

                local v2 = u8
                v1 = v2.partIndices[a1]

                if v1 == nil then
                    return
                end

                local v3 = v2.parts[#v2.parts]
                v2.parts[v1] = v3
                v2.parts[#v2.parts] = nil
                v2.partIndices[a1] = nil

                if v3 ~= a1 then
                    v2.partIndices[v3] = v1
                end

                v2.originalProperties[a1] = nil
            end)
            u0[a1] = u8

            return u8.parts
        end

        local function clearViewmodelPartState(a1) -- Line: 162; upvalues: u0 (ref)
            local v1
            local v2 = u0[a1]

            if v2 == nil then
                return
            end

            v2.descendantAdded:Disconnect()
            v2.descendantRemoving:Disconnect()

            local v3 = nil
            local v4 = nil

            for i in v2.originalProperties, v3, v4 do
                v1 = v2.originalProperties[i]

                if v1 ~= nil then
                    if v1.anchored ~= nil and i:IsA("BasePart") then
                        i.Anchored = v1.anchored
                    end

                    i.LocalTransparencyModifier = v1.localTransparencyModifier
                end
            end

            u0[a1] = nil
        end

        local function clearViewmodelPartStates()
            -- Line: 176
            -- upvalues: u0 (ref), u1 (ref), u2 (ref), u5 (ref), u3 (ref), u4 (ref)
            local v1, v2, v3
            local v4 = u0
            u0 = {}
            local v5 = nil
            local v6 = nil

            for i, j in v4, v5, v6 do
                j.descendantAdded:Disconnect()
                j.descendantRemoving:Disconnect()

                v2 = nil
                v3 = nil

                for k in j.originalProperties, v2, v3 do
                    v1 = j.originalProperties[k]

                    if v1 ~= nil then
                        if v1.anchored ~= nil and k:IsA("BasePart") then
                            k.Anchored = v1.anchored
                        end

                        k.LocalTransparencyModifier = v1.localTransparencyModifier
                    end
                end
            end

            u1 = nil
            u2 = false
            u5 = {}

            if u3 ~= nil then
                u3:Disconnect()

                u3 = nil
            end

            if u4 ~= nil then
                u4:Disconnect()

                u4 = nil
            end
        end

        local function clearHiddenAvatarParts() -- Line: 199; upvalues: u27 (ref), u26 (ref)
            for i, j in u27 do
                i.LocalTransparencyModifier = j
            end

            u27 = {}
            u26 = nil
        end

        local function considerFirstPersonViewmodel(a1)
            -- Line: 223
            -- upvalues: u1 (ref), clearViewmodelPartState (val), Workspace (upval), u5 (ref)
            if a1:IsA("Model") and a1.Name == "FirstPerson" then
                if u1 ~= nil and u1 ~= a1 then
                    local v1 = u1
                    clearViewmodelPartState(v1)

                    if v1:IsDescendantOf(Workspace) then
                        u5[v1] = true
                    end
                end

                u1 = a1
                u5[a1] = nil
            end
        end

        local function reconsiderPendingFirstPersonModels(a1)
            -- Line: 238
            -- upvalues: u5 (ref), Workspace (upval), u1 (ref), clearViewmodelPartState (val)
            local v1
            local v2 = u5
            u5 = {}
            local v3 = nil
            local v4 = nil
            local v5 = a1

            for i in v2, v3, v4 do
                if i:IsDescendantOf(Workspace) then
                    if v5 == nil then
                        if i:IsA("Model") and i.Name == "FirstPerson" then
                            if u1 ~= nil and u1 ~= i then
                                v1 = u1
                                clearViewmodelPartState(v1)

                                if v1:IsDescendantOf(Workspace) then
                                    u5[v1] = true
                                end
                            end

                            u1 = i
                            u5[i] = nil
                        end
                    elseif not i:IsDescendantOf(v5) and i:IsA("Model") and i.Name == "FirstPerson" then
                        if u1 ~= nil and u1 ~= i then
                            v1 = u1
                            clearViewmodelPartState(v1)

                            if v1:IsDescendantOf(Workspace) then
                                u5[v1] = true
                            end
                        end

                        u1 = i
                        u5[i] = nil
                    end
                end
            end
        end

        local function findFirstPersonViewmodel()
            -- Line: 251
            -- upvalues: u1 (ref), Workspace (upval), clearViewmodelPartState (val)
            -- upvalues: reconsiderPendingFirstPersonModels (val), u3 (ref), considerFirstPersonViewmodel (val)
            -- upvalues: u4 (ref), u5 (ref), u2 (ref)
            if u1 ~= nil then
                if u1:IsDescendantOf(Workspace) then
                    return u1
                end

                local v1 = u1
                clearViewmodelPartState(v1)

                u1 = nil
                reconsiderPendingFirstPersonModels(v1)
            end

            if u3 == nil then
                u3 = Workspace.DescendantAdded:Connect(considerFirstPersonViewmodel)
                u4 = Workspace.DescendantRemoving:Connect(function(a1)
                    -- Line: 264
                    -- upvalues: u5 (upval), u1 (upval), clearViewmodelPartState (upval)
                    -- upvalues: reconsiderPendingFirstPersonModels (upval)
                    u5[a1] = nil

                    if a1 == u1 then
                        clearViewmodelPartState(a1)

                        u1 = nil
                        reconsiderPendingFirstPersonModels(a1)
                    end
                end)
            end

            local ViewModels = Workspace:FindFirstChild("ViewModels")
            local FirstPerson = ViewModels and ViewModels:FindFirstChild("FirstPerson")

            if FirstPerson ~= nil and FirstPerson:IsA("Model") then
                u5[FirstPerson] = nil
                return FirstPerson
            end

            if not u2 then
                local v2
                u2 = true

                for i, j in Workspace:GetDescendants() do
                    if j:IsA("Model") and j.Name == "FirstPerson" then
                        if u1 ~= nil and u1 ~= j then
                            v2 = u1
                            clearViewmodelPartState(v2)

                            if v2:IsDescendantOf(Workspace) then
                                u5[v2] = true
                            end
                        end

                        u1 = j
                        u5[j] = nil
                    end
                end
            end

            return u1
        end

        local function findRecordedCamera(a1) -- Line: 294; upvalues: u12 (ref), Workspace (upval), u7 (ref)
            if u12 and a1.Name == "Camera" and a1.Parent == Workspace then
                u7 = a1
                return a1
            end

            local v1 = false

            if u7 ~= nil then
                v1 = false

                if u7 ~= a1 then
                    v1 = u7:IsDescendantOf(Workspace)
                end
            end

            if v1 and u7.Name == "Camera" then
                return u7
            end

            u7 = nil

            for i, j in Workspace:GetChildren() do
                if j:IsA("Camera") and j ~= a1 and j.Name == "Camera" then
                    u7 = j
                    return u7
                end
            end

            return nil
        end

        local function findRecordedViewport(a1)
            -- Line: 325
            -- upvalues: findRecordedCamera (val), u24 (val)
            -- types: a1: userdata?
            if a1 == nil then
                return nil, nil
            end

            local v1 = findRecordedCamera(a1)

            if u24 == nil then
                return v1, nil
            end

            return v1, u24.getViewportSize()
        end

        local function isUnsetFocus(a1) -- Line: 337; types: a1: userdata
            local v1 = true

            if a1 ~= CFrame.new() then
                v1 = a1 == CFrame.new(0, 0, -5)
            end

            return v1
        end

        local function stepAvatarVisibility(a1) -- Line: 341; upvalues: Players (upval), u26 (ref), u27 (ref)
            local Character, Head, Magnitude

            if a1 == nil then
                return
            end

            local v1 = nil
            local v2 = 1.8

            for i, j in Players:GetPlayers() do
                Character = j.Character

                if j ~= Players.LocalPlayer and Character ~= nil then
                    Head = Character:FindFirstChild("Head")

                    if Head ~= nil and Head:IsA("BasePart") then
                        Magnitude = (Head.Position - a1.CFrame.Position).Magnitude

                        if Magnitude < v2 then
                            v1 = Character
                            v2 = Magnitude
                        end
                    end
                end
            end

            if v1 ~= u26 then
                for k, n in u27 do
                    k.LocalTransparencyModifier = n
                end

                u27 = {}
                u26 = nil

                if v1 ~= nil then
                    print("[CAMVIS] hiding camera-occupying avatar distance=" .. tostring(v2))
                end

                u26 = v1
            end

            if u26 == nil then
                return
            end

            for m, i5 in u27 do
                if not m:IsDescendantOf(u26) then
                    m.LocalTransparencyModifier = i5
                    u27[m] = nil
                end
            end

            for i6, i7 in u26:GetDescendants() do
                if i7:IsA("BasePart") then
                    if i7:FindFirstAncestorOfClass("Tool") == nil then
                        if u27[i7] == nil then
                            u27[i7] = i7.LocalTransparencyModifier
                        end

                        i7.LocalTransparencyModifier = 1
                    end
                elseif i7:IsA("Decal") and i7:FindFirstAncestorOfClass("Tool") == nil then
                    if u27[i7] == nil then
                        u27[i7] = i7.LocalTransparencyModifier
                    end

                    i7.LocalTransparencyModifier = 1
                end
            end
        end

        local function syncRecordedCamera()
            -- Line: 398
            -- upvalues: Workspace (upval), findRecordedCamera (val), captureRecordedPovCameraState (val), u11 (ref)
            -- upvalues: u8 (ref)
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera == nil then
                return
            end

            local v1 = findRecordedCamera(CurrentCamera)

            if v1 ~= nil then
                captureRecordedPovCameraState(CurrentCamera)

                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                CurrentCamera.CameraSubject = nil

                if v1 == CurrentCamera then
                    if u11 ~= nil and u11.camera == CurrentCamera then
                        if CurrentCamera.CFrame ~= u11.cframe then
                            CurrentCamera.CFrame = u11.cframe
                        end

                        if CurrentCamera.Focus ~= u11.focus then
                            CurrentCamera.Focus = u11.focus
                        end

                        if CurrentCamera.FieldOfView ~= u11.fieldOfView then
                            CurrentCamera.FieldOfView = u11.fieldOfView
                        end
                    end

                    return
                end

                u8 = true
                CurrentCamera.CFrame = v1.CFrame
                local Focus = v1.Focus
                local v2 = true

                if Focus ~= CFrame.new() then
                    v2 = Focus == CFrame.new(0, 0, -5)
                end

                CurrentCamera.Focus = if not v2 then Focus else v1.CFrame
                CurrentCamera.FieldOfView = v1.FieldOfView
            end
        end

        local function stepRecordedPov()
            -- Line: 436
            -- upvalues: syncRecordedCamera (val), Workspace (upval)
            -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (upval), stepAvatarVisibility (val), u7 (ref)
            -- upvalues: u9 (ref), u10 (ref), u8 (ref), u41 (upval), u25 (ref)
            -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (upval), u17 (val), findRecordedViewport (val)
            -- upvalues: findRecordedCamera (val), u35 (upval), u14 (ref), AimAlignmentProbe (upval), u13 (ref)
            -- upvalues: findFirstPersonViewmodel (val), getViewmodelParts (val)
            local v1, v2
            syncRecordedCamera()

            local CurrentCamera = Workspace.CurrentCamera

            if FFlagExperienceStateReplayRestoreRecordedClothing then
                stepAvatarVisibility(CurrentCamera)
            end

            if CurrentCamera ~= nil and u7 == nil then
                local CFrame_2 = CurrentCamera.CFrame

                if u9 ~= nil and CFrame_2 ~= u9 then
                    u10 = u10 + 1

                    if u10 >= 3 and not u8 then
                        u8 = true
                        print("[CAMDRV] synchronized moving in-place playback camera")
                    end
                end

                u9 = CFrame_2
            end

            if u41 and not u25 then
                if not FFlagExperienceStateReplayRecordedViewportEvent then
                    local success_2, err_2 = pcall(u17.step, CurrentCamera, CurrentCamera and findRecordedCamera(CurrentCamera))
                    v1 = success_2
                    v2 = err_2
                else
                    local success, err = pcall(u17.step, CurrentCamera, (findRecordedViewport(CurrentCamera)))
                    v1 = success
                    v2 = err
                end

                if not v1 then
                    u25 = true
                    warn("[AIMALIGN] reticle correction failed: " .. tostring(v2))
                end
            end

            if u35 then
                u14 = u14 + 1

                if u14 % 300 == 1 then
                    if not FFlagExperienceStateReplayRecordedViewportEvent then
                        local success_4, err_4 = pcall(AimAlignmentProbe.sample, CurrentCamera, CurrentCamera and findRecordedCamera(CurrentCamera))
                        v1 = success_4
                        v2 = err_4
                    else
                        local success_3, err_3 = pcall(AimAlignmentProbe.sample, CurrentCamera, (findRecordedViewport(CurrentCamera)))
                        v1 = success_3
                        v2 = err_3
                    end

                    if not v1 then
                        warn("[AIMALIGN] probe failed: " .. tostring(v2))
                    end
                end
            end

            if not u13 then
                return
            end

            v1 = findFirstPersonViewmodel()

            if CurrentCamera == nil then
                return
            end

            local v3 = if v1 == nil then {} else getViewmodelParts(v1)
            local v4 = nil
            local v5 = nil

            for i, j in v3, v4, v5 do
                if j:IsA("BasePart") then
                    j.Anchored = true
                end

                j.LocalTransparencyModifier = 0
            end
        end

        return {
            activate = function(a1, a2, a3)
                -- Line: 505
                -- upvalues: u27 (ref), u26 (ref), clearViewmodelPartStates (val), u6 (ref), u7 (ref), u8 (ref)
                -- upvalues: u9 (ref), u11 (ref), u12 (ref), u10 (ref), u13 (ref), u14 (ref), u17 (val), u25 (ref)
                -- upvalues: FFlagExperienceStateReplayUseRecordedCurrentCamera (upval), CreateTemporaryOverlay (upval)
                -- upvalues: stepRecordedPov (val), Workspace (upval), findRecordedCamera (val)
                -- upvalues: syncRecordedCamera (val)
                for i, j in u27 do
                    i.LocalTransparencyModifier = j
                end

                u27 = {}
                u26 = nil

                clearViewmodelPartStates()

                if u6 ~= nil then
                    local camera = u6.camera

                    if camera.Parent ~= nil then
                        camera.CameraType = u6.cameraType
                        camera.CameraSubject = u6.cameraSubject
                        camera.Focus = u6.focus
                        camera.FieldOfView = u6.fieldOfView
                    end

                    u6 = nil
                end

                u7 = nil
                u8 = false
                u9 = nil
                u11 = nil
                u12 = false
                u10 = 0
                u13 = false
                u14 = 0

                u17.clear()

                u25 = false
                u12 = FFlagExperienceStateReplayUseRecordedCurrentCamera and a3 == true
                local v1 = string.gsub(string.gsub(a1 or "RECORDED_POV_VIEWMODEL", "^%s+", ""), "%s+$", "")

                if v1 == "" then
                    v1 = "RECORDED_POV_VIEWMODEL"
                end

                if v1 ~= "RECORDED_POV" and v1 ~= "RECORDED_POV_VIEWMODEL" then
                    warn("Unsupported headless replay camera mode: " .. v1 .. "; using RECORDED_POV_VIEWMODEL")

                    v1 = "RECORDED_POV_VIEWMODEL"
                end

                u13 = v1 == "RECORDED_POV_VIEWMODEL"
                CreateTemporaryOverlay.hideOverlay()
                a2("ReplayCam", Enum.RenderPriority.Last.Value, stepRecordedPov)

                if u12 then
                    local CurrentCamera = Workspace.CurrentCamera

                    if CurrentCamera ~= nil and findRecordedCamera(CurrentCamera) == CurrentCamera then
                        syncRecordedCamera()
                    end
                end
            end,
            clear = function()
                -- Line: 208
                -- upvalues: u27 (ref), u26 (ref), clearViewmodelPartStates (val), u6 (ref), u7 (ref), u8 (ref)
                -- upvalues: u9 (ref), u11 (ref), u12 (ref), u10 (ref), u13 (ref), u14 (ref), u17 (val), u25 (ref)
                for i, j in u27 do
                    i.LocalTransparencyModifier = j
                end

                u27 = {}
                u26 = nil

                clearViewmodelPartStates()

                if u6 ~= nil then
                    local camera = u6.camera

                    if camera.Parent ~= nil then
                        camera.CameraType = u6.cameraType
                        camera.CameraSubject = u6.cameraSubject
                        camera.Focus = u6.focus
                        camera.FieldOfView = u6.fieldOfView
                    end

                    u6 = nil
                end

                u7 = nil
                u8 = false
                u9 = nil
                u11 = nil
                u12 = false
                u10 = 0
                u13 = false
                u14 = 0

                u17.clear()

                u25 = false
            end,
            destroy = function() -- Line: 555; upvalues: u24 (val)
                if u24 ~= nil then
                    u24.stop()
                end
            end,
            resetRecordedScreenContext = if u24 == nil then nil else u24.reset,
            hasSyncedRecordedCamera = function() -- Line: 566; upvalues: u8 (ref)
                return u8
            end,
            noteAppliedProjection = function()
                -- Line: 533
                -- upvalues: u12 (ref), Workspace (upval), findRecordedCamera (val), u11 (ref), u8 (ref)
                if not u12 then
                    return
                end

                local CurrentCamera = Workspace.CurrentCamera

                if CurrentCamera ~= nil and findRecordedCamera(CurrentCamera) == CurrentCamera then
                    local Focus = CurrentCamera.Focus
                    local v1 = {camera = CurrentCamera, cframe = CurrentCamera.CFrame}
                    local v2 = true

                    if Focus ~= CFrame.new() then
                        v2 = Focus == CFrame.new(0, 0, -5)
                    end

                    v1.focus = if not v2 then Focus else CurrentCamera.CFrame
                    v1.fieldOfView = CurrentCamera.FieldOfView
                    u11 = v1

                    if not u8 then
                        u8 = true
                        print("[CAMDRV] synchronized recorded CurrentCamera from the source clock")
                    end
                end
            end,
        }
    end,
}