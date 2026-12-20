-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment
-- Decompile time: 6.52 ms

require(script.Parent.Parent.Types)

local avatarFloorPosition = require(script.Parent._Utils.avatarFloorPosition)
local frameCamera = require(script.Parent._Utils.frameCamera)
local cameraPath = require(script.Parent._Utils.cameraPath)
local avatarBackground = require(script.Parent._Utils.avatarBackground)
local avatarRig = require(script.Parent._Utils.avatarRig)
local applyDefaultClothing = require(script.Parent._Utils.applyDefaultClothing)
local createPlayhead = require(script.Parent._Utils.createPlayhead)
local addKeyLight = require(script.addKeyLight)
local addFallbackBackdrop = require(script.addFallbackBackdrop)
local resolveOutfit = require(script.resolveOutfit)
local emotes = require(script.emotes)
local Flags = require(script.Flags)

local function resolveBackgroundAssetId(a1) -- Line: 66; upvalues: avatarBackground (val); types: a1: number?
    if typeof(a1) == "number" and a1 > 0 then
        return a1
    end

    return avatarBackground.DEFAULT_ASSET_ID
end

local function resolveEmoteId(a1, a2) -- Line: 86; upvalues: emotes (val); types: a1: table
    if emotes.isName(a1.emote) then
        return emotes.resolve(a1.emote, a2)
    end

    if a1.emote ~= nil then
        warn((("AvatarMoment: unknown emote %*, falling through to emoteId or wave"):format(a1.emote)))
    end

    if typeof(a1.emoteId) == "number" and 0 < a1.emoteId then
        if a2 == Enum.HumanoidRigType.R6 then
            warn((("AvatarMoment: emoteId %* plays as authored on an R6 rig, and an R15 clip will not move it. The emote arg resolves per rig."):format(a1.emoteId)))
        end

        return a1.emoteId
    end

    return emotes.resolve("wave", a2)
end

local function addBackdrop(a1, a2)
    -- Line: 104
    -- upvalues: addKeyLight (val), avatarBackground (val), addFallbackBackdrop (val)
    -- types: a1: userdata, a2: number?
    addKeyLight(a1)

    local v1 = avatarBackground.attach(a1, if typeof(a2) ~= "number" then avatarBackground.DEFAULT_ASSET_ID else if not (a2 > 0) then avatarBackground.DEFAULT_ASSET_ID else a2)

    if v1 == nil then
        addFallbackBackdrop(a1)
    end

    return v1
end

local function positiveId(a1) -- Line: 115
    if typeof(a1) == "number" and a1 > 0 then
        return a1
    end

    return nil
end

local function resolveSnapshot(a1) -- Line: 123; upvalues: resolveOutfit (val); types: a1: table
    local outfitId = a1.outfitId
    local v1 = if typeof(outfitId) ~= "number" then
        nil
    else
        if not (outfitId > 0) then nil else outfitId
    local userId = a1.userId
    local v2 = if typeof(userId) ~= "number" then nil else if not (userId > 0) then nil else userId

    if v1 ~= nil and v2 ~= nil then
        error("AvatarMoment: supply outfitId or userId, not both")
    end

    if v1 ~= nil then
        return resolveOutfit.resolve(v1)
    end

    if v2 ~= nil then
        return resolveOutfit.resolveUser(v2)
    end

    error("AvatarMoment: outfitId or userId (positive number) is required")
end

return function(a1)
    -- Line: 139
    -- upvalues: Flags (val), resolveSnapshot (val), resolveOutfit (val), addKeyLight (val), avatarBackground (val)
    -- upvalues: addFallbackBackdrop (val), applyDefaultClothing (val), avatarRig (val), avatarFloorPosition (val)
    -- upvalues: cameraPath (val), frameCamera (val), resolveEmoteId (val), createPlayhead (val)
    -- types: a1: table?
    local u147, u148, v1
    local v2 = a1 or {}

    if not Flags.MomentScenesAvatarMomentUserId then
        if typeof(v2.outfitId) ~= "number" or v2.outfitId <= 0 then
            error("AvatarMoment: outfitId (positive number) is required")
        end

        v1 = resolveOutfit.resolve(v2.outfitId)
    else
        v1 = resolveSnapshot(v2)
    end

    local Model = Instance.new("Model")
    Model.Name = "Live3DScene"
    local backgroundAssetId = v2.backgroundAssetId

    addKeyLight(Model)

    local v3 = avatarBackground.attach(Model, if typeof(backgroundAssetId) ~= "number" then avatarBackground.DEFAULT_ASSET_ID else if not (backgroundAssetId > 0) then avatarBackground.DEFAULT_ASSET_ID else backgroundAssetId)

    if v3 == nil then
        addFallbackBackdrop(Model)
    end

    Model.WorldPivot = CFrame.new()

    if v3 ~= nil then
        avatarBackground.pinToParent(v3, Model)
    end

    local humanoidDescription = v1.humanoidDescription

    if Flags.MomentScenesAvatarMomentDefaultClothing then
        humanoidDescription = applyDefaultClothing(humanoidDescription)
    end

    local v4 = avatarRig.createAvatar(humanoidDescription, v1.rigType)
    v4.Name = "Avatar"
    local Humanoid = v4:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.NameDisplayDistance = 0
    end

    avatarFloorPosition.positionOnFloor(v4, 0, CFrame.new())

    v4.Parent = Model
    local u109 = if v1.gearAssetId == nil then
        nil
    else
        avatarRig.equipGear(v4, v1.gearAssetId, v1.rigType)
    local Camera = Instance.new("Camera")
    Camera.Name = "SceneCamera"
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.FieldOfView = 56
    Camera.Parent = Model
    local v5 = v2.cameraPath or "subtle"
    local u129 = cameraPath.resolve(v5)
    _, u147, u148 = (if cameraPath.framingFor(v5) ~= "face" then frameCamera.fitStandingCharacters else frameCamera.fitStandingFace)(
        {v4},
        Camera.FieldOfView
    )
    Camera.Focus = CFrame.new(u147)
    local u163 = avatarRig.playEmote(v4, (resolveEmoteId(v2, v1.rigType)))
    local v6 = createPlayhead({
        root = Model,
        tracks = if u163 == nil then {} else {u163},
        animator = if Humanoid == nil then nil else Humanoid:FindFirstChildOfClass("Animator"),
        getDuration = function() -- Line: 210; upvalues: u163 (val)
            local Length

            if (if u163 == nil then 0 else u163.Length) <= 0 then
                return 0
            end

            return Length * 4
        end,
        syncVisuals = function(a1)
            -- Line: 223
            -- upvalues: u163 (val), Camera (val), cameraPath (upval), u147 (val), u148 (val), u129 (val)
            -- types: a1: number
            local Length = if u163 == nil then 0 else u163.Length
            local v1 = if not (Length <= 0) then Length * 4 else 0
            local v2 = if not (v1 > 0) then 0 else a1 % v1 / v1
            Camera.CFrame = cameraPath.eval(u147, u148, u129, v2)
        end,
        play = function(a1) -- Line: 228; upvalues: Humanoid (val)
            if Humanoid ~= nil then
                Humanoid.AutoRotate = false
            end

            a1()
        end,
        dispose = function(a1) -- Line: 234; upvalues: u109 (ref)
            if u109 ~= nil then
                u109:Stop(0)

                u109 = nil
            end

            a1()
        end,
    })
    local Length = if u163 == nil then 0 else u163.Length
    local v7 = 0 < (if not (Length <= 0) then Length * 4 else 0)

    return {
        root = Model,
        camera = Camera,
        playhead = v6,
        capabilities = {canUserToggle = v7, hasDuration = v7},
        dispose = v6.dispose,
    }
end