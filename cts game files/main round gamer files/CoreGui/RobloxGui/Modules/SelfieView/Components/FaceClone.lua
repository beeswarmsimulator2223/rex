-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Components.FaceClone
-- Decompile time: 51.11 ms

local CorePackages = game:GetService("CorePackages")
local ModelUtils = require(script.Parent.Parent.Utils.ModelUtils)
local UserInputService = game:GetService("UserInputService")
local u21 = game:FindService("FaceAnimatorService")
local CharacterUtility = require(CorePackages.Packages.Thumbnailing).CharacterUtility
local CFrameUtility = require(CorePackages.Packages.Thumbnailing).CFrameUtility
local EngineFeature = game:GetEngineFeature("PlayerViewRemoteEventSupport")
local u37 = nil
local u38 = nil
local u44 = game:DefineFastFlag("SelfViewRestorePoseSynchronization", false)
local u50 = game:DefineFastFlag("DebugSelfViewPerfBenchmark", false)
local GetFFlagSelfViewVisibilityFix = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagSelfViewVisibilityFix
local RunService = game:GetService("RunService")
local u62 = 1.31
local u63 = 0
local u64 = nil
local u65 = nil
local u66 = {}
local u67 = {}
local u68 = nil
local u69 = {}
local u70 = {}
local u71 = nil
local u72 = nil
local u73 = nil
local u74 = nil
local u75 = Vector3.new(1.1720999479293823, 1.1811000108718872, 1.1577999591827393)
local u76 = nil
local u77 = nil
local u78 = nil
local u79 = nil
local u80 = nil
local u81 = nil
local u82 = nil
local u83 = nil
local u84 = nil
local u85 = false
local u86 = 0
local u87 = {}
local u88 = {
    AnimationPlayed = "AnimationPlayed",
    AnimationPlayedCoreScript = "AnimationPlayedCoreScript",
    DescendantAdded = "DescendantAdded",
    DescendantRemoving = "DescendantRemoving",
    HeadSize = "HeadSize",
    Color = "Color",
    CharacterAdded = "CharacterAdded",
    CharacterRemoving = "CharacterRemoving",
    HumanoidStateChanged = "HumanoidStateChanged",
    FaceControlsChanged = "FaceControlsChanged",
}
local Players = game:GetService("Players")

if not Players.LocalPlayer then
    warn("Players.LocalPlayer does not exist")
end

local LocalPlayer = Players.LocalPlayer
local u100 = false

function setCloneDirty(a1) -- Line: 92; upvalues: u63 (ref); types: a1: boolean
    if a1 then
        u63 = 0.35
        return
    end

    u63 = 0
end

function createCloneAnchor() -- Line: 100; upvalues: u76 (ref), u73 (ref)
    if u76 ~= nil then
        u76:Destroy()

        u76 = nil
    end

    local WorldModel = Instance.new("WorldModel")
    WorldModel.Parent = u73
    u76 = WorldModel
end

local function clearObserver(a1) -- Line: 112; upvalues: u87 (val); types: a1: string
    if u87[a1] then
        u87[a1]:Disconnect()

        u87[a1] = nil
    end
end

function clearCloneCharacter() -- Line: 119; upvalues: u77 (ref), u76 (ref)
    if u77 then
        u77:Destroy()

        u77 = nil
    end

    if not u76 then
        warn("cloneAnchor is nil, this shouldn't be possible")
        return
    end

    assert(u76 ~= nil)

    local SelfAvatar = u76:FindFirstChild("SelfAvatar")

    if SelfAvatar then
        SelfAvatar:Destroy()
    end

    createCloneAnchor()
end

local function clearClone() -- Line: 138; upvalues: u87 (val), u69 (ref), u38 (ref), u68 (ref)
    stopRenderStepped()

    if u87.AnimationPlayed then
        u87.AnimationPlayed:Disconnect()

        u87.AnimationPlayed = nil
    end

    if u87.AnimationPlayedCoreScript then
        u87.AnimationPlayedCoreScript:Disconnect()

        u87.AnimationPlayedCoreScript = nil
    end

    for i, j in u69 do
        if j then
            j:Stop(0)
        end
    end

    if u38 then
        u38:Stop(0)

        u38 = nil
    end

    u68 = nil
    u69 = {}

    clearCloneCharacter()
end

local function syncTrack(a1, a2)
    -- Line: 159
    -- upvalues: u38 (ref), u37 (ref), LocalPlayer (val), u66 (val)
    -- types: a1: userdata, a2: userdata
    if a1 and a2.Animation then
        local u52 = nil

        if not a2.Animation or not a2.Animation:IsA("Animation") then
            if not a2.Animation or not a2.Animation:IsA("TrackerStreamAnimation") then
                warn("No animation to clone in SelfView")
            else
                if u38 then
                    u38:Stop(0)
                end

                u37 = Instance.new("TrackerStreamAnimation")
                assert(u37 ~= nil)

                u38 = if not game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
                    a1:LoadStreamAnimationForSelfieView_deprecated(u37, LocalPlayer)
                else
                    a1:LoadStreamAnimationV2(u37, LocalPlayer, false, false)
                u52 = u38
            end
        end

        if u52 then
            u52:Play()

            u52.Priority = a2.Priority
            u66[a2] = (a2.Stopped:Connect(function() -- Line: 191; upvalues: u52 (ref), u66 (upval), a2 (val)
                u52:Stop(0)

                if u66[a2] then
                    u66[a2]:Disconnect()
                end
            end))
        end
    end
end

local function updateClone(a1)
    -- Line: 200
    -- upvalues: clearClone (val), ModelUtils (val), u77 (ref), u67 (val), u76 (ref), u74 (ref), CFrameUtility (val)
    -- upvalues: CharacterUtility (val), u75 (ref), u62 (ref), u79 (ref), u80 (ref), u81 (ref), u68 (ref), u44 (val)
    -- upvalues: u37 (ref), syncTrack (val), u87 (val)
    -- types: a1: userdata?
    clearClone()

    if not a1 then
        return
    end

    assert(a1 ~= nil)
    startRenderStepped(a1)

    local Character = a1.Character

    if a1 and a1.Character then
        local v1
        local Character_2 = a1.Character

        if not Character_2 then
            return
        end

        assert(Character_2 ~= nil)

        local v2 = ModelUtils.getAnimator(Character_2, 10)
        clearCloneCharacter()

        local Archivable = Character_2.Archivable
        Character_2.Archivable = true
        local v3 = ModelUtils.getHead(Character_2)

        if not v3 then
            return
        end

        u77 = Character_2:Clone()

        if u77 == nil then
            return
        end

        assert(u77 ~= nil)
        ModelUtils.resetPartOrientation(u77)
        ModelUtils.updateTransparency(u77, u67)
        ModelUtils.removeTags(u77)

        u77.Name = "SelfAvatar"
        ModelUtils.removeScripts(u77)
        ModelUtils.sanitizeCharacter(u77)

        Character_2.Archivable = Archivable
        u77.Parent = u76
        local HumanoidRootPart = u77:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            HumanoidRootPart.CFrame = CFrame.new((Vector3.new(0, 0, 0)))
            assert(u74 ~= nil)

            if not v3 then
                v1 = HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 2.5
                u74.CFrame = CFrame.lookAt(v1 + Vector3.new(0, 1.5, 0), HumanoidRootPart.Position)
                u74.CFrame = (CFrame.new(u74.CFrame.Position))
                    * CFrame.Angles(-0.0006981317007977319, 3.141592653589793, 0)
            else
                v1 = ModelUtils.getHead(u77)

                if v1 then
                    assert(v1 ~= nil)

                    local v4 = CFrameUtility.CalculateTargetCFrame(v1.CFrame)
                    local v5, v6 = CharacterUtility.CalculateHeadExtents(u77, v4)
                    local v7 = Vector3.new(v5.X, v5.Y, v5.Z)
                    u75 = Vector3.new(v6.X, v6.Y, v6.Z) - v7

                    assert(u75 ~= nil)

                    u62 = v1.Size.Y
                    math.min(u75.X, u75.Y)

                    local v8 = math.min(u75.X, u75.Z)
                    local Model = Instance.new("Model")
                    Model.Parent = u77
                    v1 = ModelUtils.getHead(u77)
                    Character_2.Archivable = true
                    u79 = v1:Clone()

                    assert(u79 ~= nil)

                    u79.CanCollide = false
                    u79.Parent = Model
                    u80 = ModelUtils.getNeck(u77, u79)
                    u81 = u79.CFrame

                    u79:Destroy()
                    assert(u81 ~= nil)

                    local v9 = u81.Position + u81.LookVector * (v8 * 2)
                    u74.CFrame = CFrame.lookAt(v9 + Vector3.new(0, 0.10499999672174454, -0.25), u81.Position)
                    u74.Focus = u81
                    Character_2.Archivable = Archivable

                    Model:Destroy()
                end
            end
        end

        if u77 == nil then
            return
        end

        v1 = u77:FindFirstChildWhichIsA("Humanoid")

        if v1 then
            v1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        end

        u68 = ModelUtils.getAnimator(u77, 0)

        if u68 then
            if not u44 then
                local PlayingAnimationTracks = u68:GetPlayingAnimationTracks()
                local PlayingAnimationTracksCoreScript = u68:GetPlayingAnimationTracksCoreScript()

                for i, v in ipairs(PlayingAnimationTracks) do
                    if v ~= nil then
                        v:Stop(0)
                        v:Destroy()
                    end
                end

                for i2, i3 in ipairs(PlayingAnimationTracksCoreScript) do
                    if i3 ~= nil then
                        i3:Stop(0)
                        i3:Destroy()
                    end
                end

                if u37 then
                    u37:Destroy()

                    u37 = nil
                end
            end

            if v2 then
                if not u44 then
                    for i4, j in ipairs(v2:GetPlayingAnimationTracksCoreScript()) do
                        syncTrack(u68, j)
                    end

                    u87.AnimationPlayedCoreScript = v2.AnimationPlayedCoreScript:Connect(function(a1)
                        -- Line: 388
                        -- upvalues: syncTrack (upval), u68 (upval)
                        syncTrack(u68, a1)
                    end)
                else
                    u68:SynchronizeWith(v2)
                end

                setCloneDirty(false)
            end
        end
    end
end

local function hasProperty(a1, a2) -- Line: 404
    local v1 = a1[a2]
end

function updateCachedHeadColor(a1) -- Line: 411; upvalues: u71 (ref), u72 (ref); types: a1: userdata?
    if a1 == nil then
        return
    end

    assert(a1 ~= nil)

    if pcall(function() -- Line: 417; upvalues: a1 (val)
        local Color = a1.Color
    end) then
        u71 = a1.Color

        if pcall(function() -- Line: 423; upvalues: a1 (val)
            local Size = a1.Size
        end) then
            u72 = a1.Size
        end
    end
end

local function addHumanoidStateChangedObserver(a1) -- Line: 434; upvalues: u87 (val)
    if not a1 then
        return
    end

    if not u87.HumanoidStateChanged then
        u87.HumanoidStateChanged = a1.StateChanged:Connect(function(a1, a2) -- Line: 439
            if a1 == Enum.HumanoidStateType.PlatformStanding
                and a2 == Enum.HumanoidStateType.Running then
                setCloneDirty(true)
            end

            if a2 == Enum.HumanoidStateType.GettingUp then
                setCloneDirty(true)
            end
        end)
    end
end

local function addFaceControlsObserver(a1) -- Line: 452; upvalues: u87 (val); types: a1: userdata
    if not u87.FaceControlsChanged then
        u87.FaceControlsChanged = a1.InternalFacsOverrideChanged:Connect(function() -- Line: 454
            setCloneDirty(true)
        end)
    end
end

local function characterAdded(a1)
    -- Line: 460
    -- upvalues: u73 (ref), u82 (ref), u78 (ref), ModelUtils (val), u87 (val), u88 (val), u85 (ref)
    if u73 ~= nil and u82 ~= nil then
        if not a1 then
            return
        end

        u78 = ModelUtils.getHead(a1)
        updateCachedHeadColor(u78)

        if u87.DescendantAdded then
            u87.DescendantAdded:Disconnect()

            u87.DescendantAdded = nil
        end

        if u87.DescendantRemoving then
            u87.DescendantRemoving:Disconnect()

            u87.DescendantRemoving = nil
        end

        if u87.HeadSize then
            u87.HeadSize:Disconnect()

            u87.HeadSize = nil
        end

        if u87.Color then
            u87.Color:Disconnect()

            u87.Color = nil
        end

        local v1 = a1:FindFirstChildWhichIsA("Humanoid")

        if v1 and v1 and not u87[u88.HumanoidStateChanged] then
            u87[u88.HumanoidStateChanged] = (v1.StateChanged:Connect(function(a1, a2) -- Line: 439
                if a1 == Enum.HumanoidStateType.PlatformStanding
                    and a2 == Enum.HumanoidStateType.Running then
                    setCloneDirty(true)
                end

                if a2 == Enum.HumanoidStateType.GettingUp then
                    setCloneDirty(true)
                end
            end))
        end

        local FaceControls = a1:FindFirstChildWhichIsA("FaceControls", true)

        if FaceControls and not u87[u88.FaceControlsChanged] then
            u87[u88.FaceControlsChanged] = (FaceControls.InternalFacsOverrideChanged:Connect(function() -- Line: 454
                setCloneDirty(true)
            end))
        end

        u87.DescendantAdded = a1.DescendantAdded:Connect(function(a1_2)
            -- Line: 490
            -- upvalues: u73 (upval), u82 (upval), u78 (upval), ModelUtils (upval), a1 (val), u87 (upval), u88 (upval)
            if u73 ~= nil and u82 ~= nil then
                if a1_2.Name == "Head" then
                    u78 = ModelUtils.getHead(a1)
                    updateCachedHeadColor(u78)
                end

                if a1_2:IsA("Humanoid") and a1_2 and not u87[u88.HumanoidStateChanged] then
                    u87[u88.HumanoidStateChanged] = (a1_2.StateChanged:Connect(function(a1, a2) -- Line: 439
                        if a1 == Enum.HumanoidStateType.PlatformStanding
                            and a2 == Enum.HumanoidStateType.Running then
                            setCloneDirty(true)
                        end

                        if a2 == Enum.HumanoidStateType.GettingUp then
                            setCloneDirty(true)
                        end
                    end))
                end

                if a1_2:IsA("FaceControls") and not u87[u88.FaceControlsChanged] then
                    u87[u88.FaceControlsChanged] = (a1_2.InternalFacsOverrideChanged:Connect(function() -- Line: 454
                        setCloneDirty(true)
                    end))
                end

                if ModelUtils.shouldMarkCloneDirtyForDescendant(a1_2) then
                    setCloneDirty(true)
                end
            end
        end)
        u87.DescendantRemoving = a1.DescendantRemoving:Connect(function(a1)
            -- Line: 513
            -- upvalues: u73 (upval), u82 (upval), ModelUtils (upval)
            if u73 ~= nil and u82 ~= nil then
                if a1 then
                    if not a1:IsA("MeshPart") and not a1:IsA("Accessory") then
                        return
                    end

                    if a1:IsA("MeshPart") and a1.MeshId == "" then
                        return
                    end

                    if ModelUtils.shouldMarkCloneDirtyForDescendant(a1) then
                        setCloneDirty(true)
                    end
                end
            end
        end)

        setCloneDirty(true)

        u85 = true
    end
end

local function createViewport() -- Line: 535; upvalues: u73 (ref), u82 (ref), u74 (ref)
    if u73 then
        u73:Destroy()
    end

    u73 = Instance.new("ViewportFrame")
    u73.Position = UDim2.new(0, 0, 0, 0)
    u73.Size = UDim2.new(1, 0, 1, 0)
    u73.BackgroundTransparency = 1
    u73.Parent = u82
    u73.Ambient = Color3.new(0.7529411765, 0.7098039216, 0.7137254902)
    u73.LightColor = Color3.new(1, 0.9960784314, 0.9960784314)
    u73.LightDirection = Vector3.new(9.5, -12, 7.5)
    u73.IsMirrored = true

    Instance.new("UICorner")

    local v1 = Instance.new("UICorner")
    v1.Parent = u73

    createCloneAnchor()

    if u82 then
        u82.Destroying:Connect(clearViewportFrame)
    end

    u74 = Instance.new("Camera")
    assert(u74 ~= nil)

    u74.FieldOfView = 70
    u73.CurrentCamera = u74
    u74.Parent = u73
end

function ReInit(a1)
    -- Line: 569
    -- upvalues: GetFFlagSelfViewVisibilityFix (val), u84 (ref), u100 (ref), u78 (ref), ModelUtils (val), u87 (val)
    -- upvalues: clearClone (val), createViewport (val)
    -- types: a1: userdata
    assert(a1.Character ~= nil)

    if GetFFlagSelfViewVisibilityFix() and u84 and not u84.Visible then
        u100 = false
        return
    end

    u78 = ModelUtils.getHead(a1.Character)
    updateCachedHeadColor(u78)
    setCloneDirty(false)

    if u87.CharacterAdded then
        u87.CharacterAdded:Disconnect()

        u87.CharacterAdded = nil
    end

    if u87.CharacterRemoving then
        u87.CharacterRemoving:Disconnect()

        u87.CharacterRemoving = nil
    end

    clearClone()
    createViewport()
    playerAdded(a1)
    startRenderStepped(a1)
end

local function onCharacterAdded(a1)
    -- Line: 591
    -- upvalues: u65 (ref), u85 (ref), characterAdded (val), LocalPlayer (val), u87 (val), u88 (val)
    -- types: a1: userdata
    if u65 then
        u65:Disconnect()
    end

    if u85 then
        ReInit(LocalPlayer)
    else
        characterAdded(a1)
    end

    if u87.HumanoidStateChanged then
        u87.HumanoidStateChanged:Disconnect()

        u87.HumanoidStateChanged = nil
    end

    local v1 = a1:FindFirstChildWhichIsA("Humanoid")

    if v1 then
        if not v1 then
            return
        end

        if not u87[u88.HumanoidStateChanged] then
            u87[u88.HumanoidStateChanged] = (v1.StateChanged:Connect(function(a1, a2) -- Line: 439
                if a1 == Enum.HumanoidStateType.PlatformStanding
                    and a2 == Enum.HumanoidStateType.Running then
                    setCloneDirty(true)
                end

                if a2 == Enum.HumanoidStateType.GettingUp then
                    setCloneDirty(true)
                end
            end))
        end
    end
end

local function FindInParents(a1) -- Line: 609; upvalues: u82 (ref); types: a1: string?
    if not a1 or not u82 then
        return nil
    end

    assert(u82 ~= nil, "Wrapper Frame cannot be nil")
    assert(a1 ~= nil, "Frame name cannot be nil ")

    return u82:FindFirstAncestor(a1)
end

function clearViewportFrame() -- Line: 624; upvalues: u73 (ref), u82 (ref)
    if u73 then
        u73:Destroy()
    end

    u82 = nil
    stopRenderStepped()
end

local function onOuterContainerVisibilityChanged() -- Line: 632; upvalues: u84 (ref), u85 (ref), u100 (ref)
    if u84 then
        if u84.Visible then
            if not u85 then
                return
            end

            u100 = true

            return
        end

        u100 = false
    end
end

function playerAdded(a1)
    -- Line: 651
    -- upvalues: LocalPlayer (val), u65 (ref), u87 (val), onCharacterAdded (val), characterAdded (val), clearClone (val)
    -- types: a1: userdata
    if a1 ~= nil and a1 == LocalPlayer then
        if u65 ~= nil then
            u65:Disconnect()

            u65 = nil

            if u87.CharacterAdded then
                u87.CharacterAdded:Disconnect()

                u87.CharacterAdded = nil
            end
        end

        local Character = a1.Character
        local Character_2 = a1.Character
        u65 = a1.CharacterAdded:Connect(onCharacterAdded)

        if Character_2 then
            characterAdded(Character_2)
        end

        u87.CharacterAdded = a1.CharacterAdded:Connect(characterAdded)
        u87.CharacterRemoving = a1.CharacterRemoving:Connect(function()
            -- Line: 670
            -- upvalues: u87 (upval), clearClone (upval)
            if u87.DescendantAdded then
                u87.DescendantAdded:Disconnect()

                u87.DescendantAdded = nil
            end

            if u87.DescendantRemoving then
                u87.DescendantRemoving:Disconnect()

                u87.DescendantRemoving = nil
            end

            if u87.HeadSize then
                u87.HeadSize:Disconnect()

                u87.HeadSize = nil
            end

            if u87.Color then
                u87.Color:Disconnect()

                u87.Color = nil
            end

            clearClone()

            if u87.CharacterRemoving then
                u87.CharacterRemoving:Disconnect()

                u87.CharacterRemoving = nil
            end
        end)
    end
end

function stopRenderStepped() -- Line: 681; upvalues: u64 (ref)
    if u64 then
        u64:Disconnect()

        u64 = nil
    end
end

function updateClonePartsColor(a1) -- Line: 688; upvalues: u78 (ref), u71 (ref), LocalPlayer (val), u77 (ref)
    if pcall(function() -- Line: 689; upvalues: u78 (upval)
            local Color = u78.Color
        end)
        and u78
        and u78.Color ~= u71 then
        local v1
        local Character = LocalPlayer.Character

        if not Character then
            return
        end

        assert(Character ~= nil)

        if not u77 then
            return
        end

        assert(u77 ~= nil)

        for k, v in pairs(Character:GetChildren()) do
            if v:IsA("MeshPart") then
                v1 = u77:FindFirstChild(v.Name)

                if v1 and v1:IsA("MeshPart") and v1.Color and v.Color then
                    v1.Color = v.Color
                end
            end
        end
    end

    u71 = a1
end

function startRenderStepped(a1)
    -- Line: 721
    -- upvalues: u50 (val), RunService (val), u64 (ref), GetFFlagSelfViewVisibilityFix (val), u77 (ref), u84 (ref)
    -- upvalues: u100 (ref), u68 (ref), LocalPlayer (val), u78 (ref), ModelUtils (val), u70 (ref), u69 (ref)
    -- upvalues: UserInputService (val), u86 (ref), u79 (ref), u80 (ref), u81 (ref), u74 (ref), u75 (ref), u21 (val)
    -- upvalues: EngineFeature (val), u62 (ref), u72 (ref), u71 (ref), u63 (ref), updateClone (val)
    -- types: a1: userdata
    stopRenderStepped()

    u64 = (if not u50 then RunService.RenderStepped else RunService.Heartbeat):Connect(function(a1_2)
        -- Line: 728
        -- upvalues: u50 (upval), GetFFlagSelfViewVisibilityFix (upval), u77 (upval), u84 (upval), u100 (upval)
        -- upvalues: u68 (upval), LocalPlayer (upval), u78 (upval), ModelUtils (upval), u70 (upval), u69 (upval)
        -- upvalues: UserInputService (upval), u86 (upval), u79 (upval), u80 (upval), u81 (upval), u74 (upval)
        -- upvalues: u75 (upval), u21 (upval), EngineFeature (upval), u62 (upval), u72 (upval), u71 (upval), u63 (upval)
        -- upvalues: updateClone (upval), a1 (val)
        -- types: a1_2: number
        if u50 then
            debug.profilebegin("faceclone")
        end

        if GetFFlagSelfViewVisibilityFix() and u77 and u84 and not u100 then
            if u68 ~= nil then
                for k, v in pairs((u68:GetPlayingAnimationTracks())) do
                    if v ~= nil then
                        v:Stop(0)
                    end
                end
            end

            return
        end

        if not LocalPlayer then
            if u63 > 0 then
                u63 = u63 - a1_2

                if u63 <= 0 then
                    updateClone(a1)

                    u63 = 0
                end
            end

            if u50 then
                debug.profileend()
            end

            return
        end

        local Character = LocalPlayer.Character

        if Character and Character.Parent ~= nil then
            local TrackerData, TrackerData_2, TrackerData_3, v1, v2, v3, v4, v5, v6
            assert(Character ~= nil)

            if u78 == nil or u78.Parent ~= Character then
                u78 = ModelUtils.getHead(Character)
            end

            if not u78 then
                v1 = a1_2
            else
                v4 = ModelUtils.getAnimator(Character, 0)

                if u68 == nil or v4 == nil then
                    v1 = a1_2
                else
                    local Animation, Animation_2, WeightCurrent
                    assert(u68 ~= nil)

                    for k2, i in pairs((u68:GetPlayingAnimationTracks())) do
                        if i ~= nil then
                            i:Stop(0)
                        end
                    end

                    local PlayingAnimationTracks_3 = v4:GetPlayingAnimationTracks()
                    u70 = {}
                    v1 = a1_2

                    for i2, j in ipairs(PlayingAnimationTracks_3) do
                        Animation_2 = j.Animation

                        if Animation_2
                            and Animation_2:IsA("Animation")
                            and Animation_2.AnimationId ~= "" then
                            u70[Animation_2.AnimationId] = j

                            if not u69[Animation_2.AnimationId] then
                                u69[Animation_2.AnimationId] = (u68:LoadAnimation(Animation_2))
                            end

                            v2 = u69[Animation_2.AnimationId]
                            assert(v2 ~= nil)
                            v2:Play()

                            v2.TimePosition = j.TimePosition
                            v2.Priority = j.Priority

                            v2:AdjustWeight(j.WeightCurrent, 0.1)
                        end
                    end

                    v5 = nil
                    v6 = nil

                    for k3 in u69, v5, v6 do
                        v2 = u69[k3]

                        if v2 then
                            Animation = v2.Animation

                            if Animation and not u70[Animation.AnimationId] then
                                v3 = u69[Animation.AnimationId]

                                if v3 ~= nil then
                                    v3:Stop(0)
                                end

                                u69[Animation.AnimationId] = nil
                            end
                        end
                    end

                    for i3, n in ipairs(v4:GetPlayingAnimationTracksCoreScript()) do
                        for k4, m in pairs((u68:GetPlayingAnimationTracksCoreScript())) do
                            if m.Animation:IsA("TrackerStreamAnimation") then
                                m.Priority = n.Priority
                                WeightCurrent = n.WeightCurrent

                                m:AdjustWeight(WeightCurrent, 0)
                            end
                        end
                    end
                end
            end

            v4 = nil
            local Platform = UserInputService:GetPlatform()

            if Platform == Enum.Platform.IOS then
                if u68 ~= nil then
                    for k5, i5 in pairs((u68:GetPlayingAnimationTracksCoreScript())) do
                        if i5.Animation:IsA("TrackerStreamAnimation") then
                            TrackerData, TrackerData_2, TrackerData_3 = i5:GetTrackerData()
                            v4 = TrackerData_2
                        end
                    end
                end
            elseif Platform == Enum.Platform.Android and u68 ~= nil then
                for k6, i6 in pairs((u68:GetPlayingAnimationTracksCoreScript())) do
                    if i6.Animation:IsA("TrackerStreamAnimation") then
                        TrackerData, TrackerData_2, TrackerData_3 = i6:GetTrackerData()
                        v4 = TrackerData_2
                    end
                end
            end

            u86 = u86 + 1

            if u86 == 1 then
                u86 = 0

                if u77 then
                    if not u79 then
                        u79 = ModelUtils.getHead(u77)

                        if u79 then
                            u80 = ModelUtils.getNeck(u77, u79)
                        end
                    end

                    if u79 then
                        u81 = u79.CFrame
                    end
                end

                if u74 and u79 then
                    local Head, HumanoidRootPart, v7
                    local Position = u79.Position
                    local Position_2 = u79.Position
                    local CFrame_2 = u79.CFrame

                    if u80 then
                        local Part0 = u80.Part0
                        local Part1 = u80.Part1
                        local C0 = u80.C0
                        local C1 = u80.C1
                        local Transform = u80.Transform

                        if Part0 and C0 then
                            local v8 = Part0.CFrame * C0 * Transform * C1:Inverse()
                            Position_2 = Vector3.new(v8.Position.X * 0.25, (u79.CFrame.Position.Y + v8.Position.Y + v8.Position.Y * 0.75) * 0.33333, v8.Position.Z)
                            Position = Vector3.new(v8.Position.X * 0.6, (u79.CFrame.Position.Y + v8.Position.Y + v8.Position.Y * 0.75) * 0.33333, v8.Position.Z)
                        end
                    end

                    if not u75 then
                        warn("boundsSize is nil, this shouldn't be possible")
                    end

                    assert(u75 ~= nil)

                    if not u21 or not u21.VideoAnimationEnabled then
                        v5 = Vector3.new(0, u62 * 0.25 - 1.25, -(u75.Z + 1) + 0.125)

                        if Character then
                            Head = Character:FindFirstChild("Head")

                            if Head then
                                HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

                                if HumanoidRootPart then
                                    v7 = (HumanoidRootPart.CFrame:Inverse()) * Head.CFrame
                                    v2 = Vector3.new(v7.Position.X * 0.15 + 0.125, v7.Position.Y, v7.Position.Z * 0.05)
                                    u74.CFrame = CFrame.lookAt(Position + v5 + v2, Position_2)
                                    u74.Focus = u79.CFrame
                                end
                            end
                        end
                    else
                        local DeviceCameraCFrameForSelfView, Position_5, v9, v10, v11, v12

                        if v4 ~= nil then
                            if EngineFeature then
                                DeviceCameraCFrameForSelfView = game:GetService("PlayerViewService"):GetDeviceCameraCFrameForSelfView()
                                Position_5 = DeviceCameraCFrameForSelfView.Position
                                v12, v7, v2 = DeviceCameraCFrameForSelfView:ToEulerAnglesYXZ()
                                v3 = CFrame.fromEulerAnglesYXZ(v12, v7, v2)
                                v9 = 0

                                if 0 < Position_5.Z then
                                    v9 = math.clamp(0.5 - Position_5.Z * 3, -0.5, 0.5)
                                end

                                v10 = -(u75.Z + 1)
                                v11 = Vector3.new(0, 0.105, (math.floor((v10 + v9 * v10) * 100)) / 100)
                                u74.CFrame = u74.CFrame:Lerp(CFrame.lookAt(v3 * (Position + v11), Position_2), 0.5)
                            elseif v4 then
                                v5 = Vector3.new(0, 0.105, -(u75.Z + 1))
                                v6, v12, v7 = v4:ToEulerAnglesXYZ()
                                v2 = CFrame.Angles(-v6 * 0.5, -v12 * 0.5, -v7 * 0.5)
                                u74.CFrame = CFrame.lookAt(v2 * (Position + v5), Position_2)
                            end
                        elseif not EngineFeature then
                            v5 = Vector3.new(0, u62 * 0.25 - 1.25, -(u75.Z + 1) + 0.125)

                            if Character then
                                Head = Character:FindFirstChild("Head")

                                if Head then
                                    HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

                                    if HumanoidRootPart then
                                        v7 = (HumanoidRootPart.CFrame:Inverse()) * Head.CFrame
                                        v2 = Vector3.new(v7.Position.X * 0.15 + 0.125, v7.Position.Y, v7.Position.Z * 0.05)
                                        u74.CFrame = CFrame.lookAt(Position + v5 + v2, Position_2)
                                        u74.Focus = u79.CFrame
                                    end
                                end
                            end
                        elseif EngineFeature then
                            DeviceCameraCFrameForSelfView = game:GetService("PlayerViewService"):GetDeviceCameraCFrameForSelfView()
                            Position_5 = DeviceCameraCFrameForSelfView.Position
                            v12, v7, v2 = DeviceCameraCFrameForSelfView:ToEulerAnglesYXZ()
                            v3 = CFrame.fromEulerAnglesYXZ(v12, v7, v2)
                            v9 = 0

                            if 0 < Position_5.Z then
                                v9 = math.clamp(0.5 - Position_5.Z * 3, -0.5, 0.5)
                            end

                            v10 = -(u75.Z + 1)
                            v11 = Vector3.new(0, 0.105, (math.floor((v10 + v9 * v10) * 100)) / 100)
                            u74.CFrame = u74.CFrame:Lerp(CFrame.lookAt(v3 * (Position + v11), Position_2), 0.5)
                        elseif v4 then
                            v5 = Vector3.new(0, 0.105, -(u75.Z + 1))
                            v6, v12, v7 = v4:ToEulerAnglesXYZ()
                            v2 = CFrame.Angles(-v6 * 0.5, -v12 * 0.5, -v7 * 0.5)
                            u74.CFrame = CFrame.lookAt(v2 * (Position + v5), Position_2)
                        end
                    end
                end
            end

            if u78 then
                if u78.Size ~= u72 then
                    u72 = u78.Size
                    setCloneDirty(true)
                end

                if pcall(function() -- Line: 982; upvalues: u78 (upval)
                        local Color = u78.Color
                    end)
                    and u78.Color ~= u71 then
                    updateClonePartsColor(u78.Color)
                end
            end

            if u63 > 0 then
                u63 = u63 - v1

                if u63 <= 0 then
                    updateClone(a1)

                    u63 = 0
                end
            end

            if u50 then
                debug.profileend()
            end
        end
    end)
end

return function(a1, a2, a3)
    -- Line: 1006
    -- upvalues: u82 (ref), GetFFlagSelfViewVisibilityFix (val), u83 (ref), u84 (ref)
    -- upvalues: onOuterContainerVisibilityChanged (val), createViewport (val), Players (val), LocalPlayer (val)
    -- upvalues: u87 (val), clearClone (val)
    -- types: a1: userdata, a2: userdata?, a3: string?
    if not a2 then
        return
    end

    u82 = a2

    if GetFFlagSelfViewVisibilityFix() and a3 then
        local v1
        local v2 = a3

        if not v2 then
            v1 = nil
        elseif u82 then
            assert(u82 ~= nil, "Wrapper Frame cannot be nil")
            assert(v2 ~= nil, "Frame name cannot be nil ")

            v1 = u82:FindFirstAncestor(v2)
        else
            v1 = nil
        end

        u84 = v1

        if u84 then
            (u84:GetPropertyChangedSignal("Visible")):Connect(onOuterContainerVisibilityChanged)
        end
    end

    createViewport()
    playerAdded(a1)
    Players.PlayerAdded:Connect(playerAdded)

    Players.PlayerRemoving:Connect(function(a1)
        -- Line: 1034
        -- upvalues: LocalPlayer (upval), u87 (upval), clearClone (upval)
        if a1 == LocalPlayer then
            if u87.HumanoidStateChanged then
                u87.HumanoidStateChanged:Disconnect()

                u87.HumanoidStateChanged = nil
            end

            if u87.CharacterAdded then
                u87.CharacterAdded:Disconnect()

                u87.CharacterAdded = nil
            end

            if u87.CharacterRemoving then
                u87.CharacterRemoving:Disconnect()

                u87.CharacterRemoving = nil
            end

            if u87.FaceControlsChanged then
                u87.FaceControlsChanged:Disconnect()

                u87.FaceControlsChanged = nil
            end

            clearClone()
        end
    end)

    startRenderStepped(a1)

    return clearClone
end