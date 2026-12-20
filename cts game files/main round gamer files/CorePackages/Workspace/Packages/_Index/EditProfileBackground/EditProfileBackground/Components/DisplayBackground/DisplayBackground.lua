-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.DisplayBackground
-- Decompile time: 26.53 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local View = Foundation.View
local Image = Foundation.Image
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local getDisplayBackgroundId = require(EditProfileBackground.Common.BackgroundUtils).getDisplayBackgroundId
local ErrorTypes = require(EditProfileBackground.Analytics).ErrorTypes
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformMeTabMobileProfileHero = require(Parent.SharedFlags).FFlagProfilePlatformMeTabMobileProfileHero
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Promise = require(Parent.Promise)
local LoadableImage = require(Parent.UIBlox).App.Loading.LoadableImage

local function shouldEnableAnimation() -- Line: 28; upvalues: UserInputService (val)
    return UserInputService.PreferredInput ~= Enum.PreferredInput.Touch
end

local u70 = Color3.fromRGB(210, 210, 210)
local u75 = Color3.fromRGB(250, 250, 250)
local u77 = if not FFlagProfilePlatformNewProfileHeader then nil else 6.5
local u80 = if not FFlagProfilePlatformNewProfileHeader then nil else 8
local u89 = if not FFlagProfilePlatformNewProfileHeader then
    nil
else
    math.rad((if not FFlagProfilePlatformNewProfileHeader then nil else 70) / 2)

local function getCameraDistanceForCharacterHeight(a1, a2)
    -- Line: 48
    -- upvalues: u89 (val), u77 (val), u80 (val)
    -- types: a1: number, a2: number
    return (math.clamp(a1 / ((math.tan(u89)) * 2) * a2, u77 * a2, u80 * a2))
end

local u101 = if not FFlagProfilePlatformNewProfileHeader then nil else 2
local u104 = CFrame.new((Vector3.new(0, 1000, 0)))
local FFlagPPVBackgroundUse2DAsLoadingState = require(Parent.SharedFlags).FFlagPPVBackgroundUse2DAsLoadingState
local EngineFeature = game:DefineFastFlag("PPVBackgroundUnthrottleProfileV2", false)

if EngineFeature then
    EngineFeature = game:GetEngineFeature("IsGetThrottleFramerateEnabledAvailable")
end

local u130 = game:DefineFastFlag("PPVBackgroundUnthrottleRefCount", false)
local FFlagPPVEnable3DBackground = require(Parent.SharedFlags).FFlagPPVEnable3DBackground
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local AvatarModelPrefetch = require(EditProfileBackground.Common.AvatarModelPrefetch)
local FFlagProfileAvatarSeamlessLoad = require(Parent.SharedFlags).FFlagProfileAvatarSeamlessLoad
local FFlagProfileAvatarLoadTelemetry = require(Parent.SharedFlags).FFlagProfileAvatarLoadTelemetry
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local AvatarStandIn = require(script.Parent.AvatarStandIn)
local useAvatarCrossfade = require(script.Parent.useAvatarCrossfade)
local useSeamlessAvatarLoad = require(script.Parent.useSeamlessAvatarLoad)
local getCharacterAppearanceInfoAsync = require(EditProfileBackground.Common.getCharacterAppearanceInfoAsync)
local InsertService = game:GetService("InsertService")
local u190 = 0
local u191 = nil

local function acquireUnthrottle() -- Line: 118; upvalues: u190 (ref), u191 (ref), RunService (val)
    if u190 == 0 then
        u191 = RunService:getThrottleFramerateEnabled()
        RunService:setThrottleFramerateEnabled(false)
    end

    u190 = u190 + 1
end

local function releaseUnthrottle() -- Line: 126; upvalues: u190 (ref), RunService (val), u191 (ref)
    u190 = u190 - 1

    if u190 <= 0 then
        u190 = 0
        RunService:setThrottleFramerateEnabled(u191 == true)

        u191 = nil
    end
end

local function playToolAnimation(a1) -- Line: 155; types: a1: userdata
    if not a1:IsDescendantOf(game) then
        return
    end

    local Animate = a1:FindFirstChild("Animate")
    assert(Animate ~= nil, "Expected animate to always exist")

    local toolnone = Animate:FindFirstChild("toolnone")
    assert(toolnone ~= nil, "Expected tool animation to always exist")

    local v1 = toolnone:GetChildren()[1]

    if v1 == nil then
        return
    end

    assert(v1:IsA("Animation"), "Unexpected type for tool animation")

    local Humanoid = a1:FindFirstChild("Humanoid")
    assert(Humanoid ~= nil, "Expected humanoid to always exist")

    local Animator = Humanoid:FindFirstChild("Animator")
    assert(Animator ~= nil, "Expected Animator to always exist")
    assert(Animator:IsA("Animator"), "Animator should be of type Animator")

    local v2 = Animator:LoadAnimation(v1)
    v2.Looped = true

    v2:Play()
end

return function(a1)
    -- Line: 186
    -- upvalues: useLocalUserId (val), useSelectedTheme (val), React (val), EngineFeature (val)
    -- upvalues: FFlagPPVEnable3DBackground (val), InsertService (val), getDisplayBackgroundId (val), u70 (val)
    -- upvalues: u75 (val), u130 (val), u190 (ref), u191 (ref), RunService (val), releaseUnthrottle (val)
    -- upvalues: playToolAnimation (val), FFlagProfileAvatarSeamlessLoad (val), FFlagProfileAvatarLoadTelemetry (val)
    -- upvalues: Promise (val), AvatarModelPrefetch (val), FFlagProfileInspectAvatarSpin (val)
    -- upvalues: FFlagProfileInspectAvatarShopChip (val), getCharacterAppearanceInfoAsync (val), Cryo (val)
    -- upvalues: ErrorTypes (val), u104 (val), FFlagProfilePlatformNewProfileHeader (val), u101 (val)
    -- upvalues: FFlagProfilePlatformMeTabMobileProfileHero (val), u89 (val), u77 (val), u80 (val)
    -- upvalues: UserInputService (val), useSeamlessAvatarLoad (val), Foundation (val), useAvatarCrossfade (val)
    -- upvalues: View (val), AvatarStandIn (val), FFlagProfileAvatarStandInBodyShape (val), Image (val)
    -- upvalues: FFlagPPVBackgroundUse2DAsLoadingState (val), LoadableImage (val), Loading (val), IconSize (val)
    -- types: a1: table
    local v1
    local v2 = useLocalUserId()
    local userId = a1.userId

    if not userId then
        userId = v2

        if userId then
            userId = tonumber(v2)
        end
    end

    local u9 = useSelectedTheme()
    local u13 = React.useRef(nil)
    local u17 = React.useRef(nil)
    local u21 = React.useRef(nil)
    local u25 = React.useRef(nil)
    local v3, u30 = React.useState(true)
    local u36 = if not EngineFeature then nil else React.useRef(nil)

    if FFlagPPVEnable3DBackground then
        local useEffect = React.useEffect
        v1 = {a1.currentBackgroundId}

        useEffect(
            function()
                -- Line: 200
                -- upvalues: a1 (val), InsertService (upval), getDisplayBackgroundId (upval), u9 (val), u17 (val)
                -- upvalues: u13 (val), u70 (upval), u75 (upval)
                task.defer(function()
                    -- Line: 202
                    -- upvalues: a1 (upval), InsertService (upval), getDisplayBackgroundId (upval), u9 (upval)
                    -- upvalues: u17 (upval), u13 (upval), u70 (upval), u75 (upval)
                    if not a1.currentBackgroundId then
                        return
                    end

                    local success, err = pcall(function()
                        -- Line: 207
                        -- upvalues: InsertService (upval), getDisplayBackgroundId (upval), a1 (upval), u9 (upval)
                        local v1 = u9
                        return InsertService:LoadAsset((getDisplayBackgroundId(a1.currentBackgroundId, v1)))
                    end)

                    if success and err then
                        if u17.current then
                            for k, v in pairs(u17.current:GetChildren()) do
                                if v.Name ~= "Character" then
                                    v:Destroy()
                                end
                            end
                        end

                        local Model = Instance.new("Model")
                        Model.Name = "BackgroundModel"
                        Model.Parent = u17.current

                        for k2, i in pairs(err:GetChildren()) do
                            i.Parent = Model
                        end

                        Model:PivotTo((CFrame.new(0, 7, -4.5)))
                        err:Destroy()

                        local current = u13.current

                        if current then
                            current.Ambient = u70
                            current.LightColor = u75
                            current.LightDirection = Vector3.new(-0.5, 0.20000000298023224, 0.20000000298023224)
                        end
                    end
                end)
            end,
            v1
        )
    end

    if EngineFeature then
        React.useEffect(
            function()
                -- Line: 244
                -- upvalues: u130 (upval), u190 (upval), u191 (upval), RunService (upval), releaseUnthrottle (upval)
                -- upvalues: u36 (val)
                if not u130 then
                    u36.current = RunService:getThrottleFramerateEnabled()
                    RunService:setThrottleFramerateEnabled(false)

                    return function() -- Line: 252; upvalues: RunService (upval), u36 (upval)
                        RunService:setThrottleFramerateEnabled(u36.current or true)
                    end
                end

                if u190 == 0 then
                    u191 = RunService:getThrottleFramerateEnabled()
                    RunService:setThrottleFramerateEnabled(false)
                end

                u190 = u190 + 1

                return releaseUnthrottle
            end,
            {}
        )
    end

    local u61 = React.useCallback(
        function(a1, a2) -- Line: 259; upvalues: playToolAnimation (upval); types: a1: userdata, a2: userdata
            if a1 and a2 then
                local RightHand = a1:FindFirstChild("RightHand")

                if RightHand and RightHand:IsA("BasePart") then
                    local RightGripAttachment = RightHand:FindFirstChild("RightGripAttachment")

                    if RightGripAttachment and RightGripAttachment:IsA("Attachment") then
                        local Handle = a2:FindFirstChild("Handle")

                        if Handle and Handle:IsA("BasePart") then
                            local v1, v2 = a1, a2

                            for i, v in ipairs(a2:GetDescendants()) do
                                if v:IsA("Script") or v:IsA("LocalScript") then
                                    v.Disabled = true
                                end
                            end

                            v2.Parent = v1
                            playToolAnimation(v1)

                            Handle.CFrame = RightGripAttachment.WorldCFrame
                            local Weld = Instance.new("Weld")
                            Weld.Parent = v2
                            Weld.Part0 = Handle
                            Weld.Part1 = RightHand
                            Weld.C0 = v2.Grip
                            Weld.C1 = RightGripAttachment.CFrame
                        end
                    end
                end
            end
        end,
        {}
    )
    local u66 = React.useCallback(
        function(a1, a2) -- Line: 296; types: a1: userdata, a2: userdata
            if a1 and a2 then
                local v1 = a1:FindFirstChild("Right Arm")

                if v1 and v1:IsA("BasePart") then
                    local RightGripAttachment = v1:FindFirstChild("RightGripAttachment")

                    if RightGripAttachment and RightGripAttachment:IsA("Attachment") then
                        local v2 = a1:FindFirstChild("Right Shoulder", true)

                        if v2 and v2:IsA("Motor6D") then
                            local Handle = a2:FindFirstChild("Handle")

                            if Handle and Handle:IsA("BasePart") then
                                local v3, v4 = a1, a2

                                for i, v in ipairs(a2:GetDescendants()) do
                                    if v:IsA("Script") or v:IsA("LocalScript") then
                                        v.Disabled = true
                                    end
                                end

                                v4.Parent = v3
                                v2.C0 = v2.C0 * CFrame.Angles(0, 0, 1.5707963267948966)
                                Handle.CFrame = RightGripAttachment.WorldCFrame
                                local v5 = (CFrame.new(0, -1, 0))
                                    * CFrame.Angles(-1.5707963267948966, 0, 0)
                                local Weld = Instance.new("Weld")
                                Weld.Parent = v4
                                Weld.Part0 = Handle
                                Weld.Part1 = v1
                                Weld.C0 = v4.Grip
                                Weld.C1 = v5
                            end
                        end
                    end
                end
            end
        end,
        {}
    )
    local useEffect_3 = React.useEffect
    local v4 = {}
    local cameraDistanceScale = if not FFlagProfilePlatformMeTabMobileProfileHero then
        nil
    else
        a1.cameraDistanceScale
    v4[1] = userId
    v4[2] = cameraDistanceScale

    useEffect_3(
        function()
            -- Line: 333
            -- upvalues: FFlagProfileAvatarSeamlessLoad (upval), userId (val), FFlagProfileAvatarLoadTelemetry (upval)
            -- upvalues: u30 (val), Promise (upval), AvatarModelPrefetch (upval), FFlagProfileInspectAvatarSpin (upval)
            -- upvalues: FFlagProfileInspectAvatarShopChip (upval), getCharacterAppearanceInfoAsync (upval)
            -- upvalues: InsertService (upval), Cryo (upval), a1 (val), ErrorTypes (upval), u17 (val), u104 (upval)
            -- upvalues: u25 (val), u61 (val), u66 (val), FFlagProfilePlatformNewProfileHeader (upval), u21 (val)
            -- upvalues: u101 (upval), FFlagProfilePlatformMeTabMobileProfileHero (upval), u89 (upval), u77 (upval)
            -- upvalues: u80 (upval), u13 (val), EngineFeature (upval), UserInputService (upval)
            if FFlagProfileAvatarSeamlessLoad then
                return nil
            end

            local u2 = false
            task.defer(function()
                -- Line: 339
                -- upvalues: userId (upval), FFlagProfileAvatarLoadTelemetry (upval), u30 (upval), Promise (upval)
                -- upvalues: AvatarModelPrefetch (upval), FFlagProfileInspectAvatarSpin (upval)
                -- upvalues: FFlagProfileInspectAvatarShopChip (upval), getCharacterAppearanceInfoAsync (upval)
                -- upvalues: InsertService (upval), Cryo (upval), a1 (upval), ErrorTypes (upval), u2 (ref), u17 (upval)
                -- upvalues: u104 (upval), u25 (upval), u61 (upval), u66 (upval)
                -- upvalues: FFlagProfilePlatformNewProfileHeader (upval), u21 (upval), u101 (upval)
                -- upvalues: FFlagProfilePlatformMeTabMobileProfileHero (upval), u89 (upval), u77 (upval), u80 (upval)
                -- upvalues: u13 (upval), EngineFeature (upval), UserInputService (upval)
                if not userId then
                    return
                end

                local v1 = if not FFlagProfileAvatarLoadTelemetry then 0 else os.clock()
                u30(true)

                local u11 = Promise.resolve(nil)
                local u15 = Promise.resolve(nil)
                local v2 = AvatarModelPrefetch.get(userId)
                local v3 = Promise.new(function(a1)
                    -- Line: 351
                    -- upvalues: FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval)
                    -- upvalues: getCharacterAppearanceInfoAsync (upval), userId (upval), u11 (ref), Promise (upval)
                    -- upvalues: InsertService (upval), Cryo (upval), u15 (ref)
                    local success, err = pcall(function()
                        -- Line: 352
                        -- upvalues: FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval)
                        -- upvalues: getCharacterAppearanceInfoAsync (upval), userId (upval)
                        if not FFlagProfileInspectAvatarSpin and not FFlagProfileInspectAvatarShopChip then
                            return (game:GetService("Players")):GetCharacterAppearanceInfoAsync(userId)
                        end

                        return getCharacterAppearanceInfoAsync(userId)
                    end)

                    if success and err then
                        if err.emotes and #err.emotes > 0 then
                            u11 = Promise.new(function(a1) -- Line: 360; upvalues: InsertService (upval), err (val)
                                local success, err_2 = pcall(function()
                                    -- Line: 361
                                    -- upvalues: InsertService (upval), err (upval)
                                    return ((InsertService:LoadAsset(err.emotes[1].assetId)):FindFirstChildOfClass("Animation"))
                                end)
                                a1(if not success then nil else err_2)
                            end)
                        end

                        if err.assets then
                            local v1 = Cryo.List.findWhere(
                                err.assets,
                                function(a1) -- Line: 370
                                    return a1.assetType.name == "Gear"
                                end
                            )

                            if v1 then
                                local u22 = err.assets[v1]
                                u15 = Promise.new(function(a1)
                                    -- Line: 375
                                    -- upvalues: InsertService (upval), u22 (val)
                                    local success, err = pcall(function()
                                        -- Line: 376
                                        -- upvalues: InsertService (upval), u22 (upval)
                                        return (InsertService:LoadAsset(u22.id)):FindFirstChildOfClass("Tool")
                                    end)
                                    a1(if not success then nil else if not err then nil else if not err:IsA("Tool") then nil else err)
                                end)
                            end
                        end
                    end

                    a1(if not success then nil else err)
                end)
                local v4, v5 = Promise.all({
                    v2,
                    v3:catch(function() -- Line: 395
                        return nil
                    end),
                }):await()

                if not v4 then
                    if a1.analytics then
                        a1.analytics.fireAnalyticsEvent(
                            "EditProfileBackgroundFailure",
                            {errorType = ErrorTypes.CharacterModelCreationFailed}
                        )
                    end

                    u30(false)

                    if FFlagProfileAvatarLoadTelemetry
                        and not u2
                        and a1.onAvatarLoadFinished
                        and u17.current then
                        a1.onAvatarLoadFinished({succeeded = false, loadTimeMs = (os.clock() - v1) * 1000})
                    end

                    return
                end

                local u66_2 = v5[1]
                local v6 = v5[2]

                AvatarModelPrefetch.clear(userId)

                u66_2.Name = "Character"
                u66_2.Parent = u17.current

                if u66_2.PrimaryPart then
                    u66_2.PrimaryPart.CFrame = u104
                end

                u25.current = u66_2

                if v6 then
                    local v7
                    _, v7 = u15:await()

                    if v7 then
                        local playerAvatarType = v6.playerAvatarType

                        if playerAvatarType == "R15" then
                            u61(u66_2, v7)
                        elseif playerAvatarType == "R6" then
                            u66(u66_2, v7)
                        end
                    end
                end

                local Humanoid = u66_2:FindFirstChild("Humanoid")

                if Humanoid then
                    Promise.race({
                        Promise.fromEvent(Humanoid.ClusterCompositionFinished),
                        (Promise.delay(3)),
                    }):await()
                end

                if u66_2.PrimaryPart then
                    u66_2.PrimaryPart.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3.new(0, 0, -10)))
                    local RightFoot = u66_2:FindFirstChild("RightFoot") or u66_2:FindFirstChild("Right Leg")

                    if RightFoot and RightFoot:IsA("BasePart") then
                        local v8 = u66_2.PrimaryPart.Position.Y
                            + (-3 - (RightFoot.Position.Y - RightFoot.Size.Y / 2))
                        u66_2.PrimaryPart.CFrame = CFrame.lookAt(Vector3.new(0, v8, 0), (Vector3.new(0, 0, -10)))

                        if FFlagProfilePlatformNewProfileHeader and u21.current then
                            local v9, v10
                            local BoundingBox, BoundingBox_2 = u66_2:GetBoundingBox()
                            local v11 = BoundingBox_2.Y + u101
                            local Y = BoundingBox.Position.Y

                            if not FFlagProfilePlatformMeTabMobileProfileHero then
                                v9 = math.clamp(v11 / (math.tan(u89) * 2), u77, u80)
                            else
                                v10 = a1.cameraDistanceScale or 1
                                v9 = math.clamp(v11 / ((math.tan(u89)) * 2) * v10, u77 * v10, u80 * v10)
                            end

                            v10 = Vector3.new(0, 0, -v9)
                            local v12 = Vector3.new(0, Y, 10)
                            u21.current.CFrame = CFrame.lookAt(v10, v12)
                        end
                    end
                end

                u30(false)

                if FFlagProfileAvatarLoadTelemetry
                    and not u2
                    and a1.onAvatarLoadFinished
                    and u17.current then
                    a1.onAvatarLoadFinished({succeeded = true, loadTimeMs = (os.clock() - v1) * 1000})
                end

                if FFlagProfileInspectAvatarSpin or FFlagProfileInspectAvatarShopChip then
                    local onSceneReady = a1.onSceneReady

                    if onSceneReady and u21.current and u13.current and u17.current then
                        onSceneReady({
                            character = u66_2,
                            camera = u21.current,
                            viewportFrame = u13.current,
                            worldModel = u17.current,
                        })
                    end
                end

                if EngineFeature then
                    if not (pcall(function() -- Line: 520; upvalues: u11 (ref), u66_2 (val)
                            local v1
                            _, v1 = u11:await()
                            local Animation1 = ((u66_2:FindFirstChild("Animate")):FindFirstChild("idle")):FindFirstChild("Animation1")
                            local Animator = (u66_2:FindFirstChild("Humanoid")):FindFirstChild("Animator")

                            if Animation1 then
                                if Animator then
                                    if Animator:IsA("Animator") then
                                        local u34 = Animator:LoadAnimation(Animation1)

                                        if not v1 then
                                            u34:Play()
                                        else
                                            local v2 = Animator:LoadAnimation(v1)
                                            v2.Looped = false

                                            v2:Play()

                                            v2.Stopped:Connect(function() -- Line: 535; upvalues: u34 (val)
                                                u34:Play()
                                            end)
                                        end
                                    end
                                end
                            end
                        end))
                        and a1.analytics then
                        a1.analytics.fireAnalyticsEvent(
                            "EditProfileBackgroundFailure",
                            {errorType = ErrorTypes.CharacterAnimationFailed}
                        )
                    end
                elseif UserInputService.PreferredInput ~= Enum.PreferredInput.Touch
                    and not (pcall(function() -- Line: 520; upvalues: u11 (ref), u66_2 (val)
                        local v1
                        _, v1 = u11:await()
                        local Animation1 = ((u66_2:FindFirstChild("Animate")):FindFirstChild("idle")):FindFirstChild("Animation1")
                        local Animator = (u66_2:FindFirstChild("Humanoid")):FindFirstChild("Animator")

                        if Animation1 then
                            if Animator then
                                if Animator:IsA("Animator") then
                                    local u34 = Animator:LoadAnimation(Animation1)

                                    if not v1 then
                                        u34:Play()
                                    else
                                        local v2 = Animator:LoadAnimation(v1)
                                        v2.Looped = false

                                        v2:Play()

                                        v2.Stopped:Connect(function() -- Line: 535; upvalues: u34 (val)
                                            u34:Play()
                                        end)
                                    end
                                end
                            end
                        end
                    end))
                    and a1.analytics then
                    a1.analytics.fireAnalyticsEvent(
                        "EditProfileBackgroundFailure",
                        {errorType = ErrorTypes.CharacterAnimationFailed}
                    )
                end
            end)

            return if not FFlagProfileAvatarLoadTelemetry then
                nil
            else
                function() -- Line: 555; upvalues: u2 (ref)
                    u2 = true
                end
        end,
        v4
    )

    v1 = if not FFlagProfileAvatarSeamlessLoad then
        nil
    else
        useSeamlessAvatarLoad({
            userId = userId,
            localUserId = v2,
            cameraDistanceScale = a1.cameraDistanceScale,
            shouldAnimate = EngineFeature or UserInputService.PreferredInput ~= Enum.PreferredInput.Touch,
            analytics = a1.analytics,
            onSceneReady = a1.onSceneReady,
            onAvatarLoadFinished = a1.onAvatarLoadFinished,
            viewportFrameRef = u13,
            worldModelRef = u17,
            cameraRef = u21,
            characterRef = u25,
            equipGearR15 = u61,
            equipGearR6 = u66,
        })
    local hasFailed = if not FFlagProfileAvatarSeamlessLoad then false else v1.hasFailed
    v4 = if not FFlagProfileAvatarSeamlessLoad then
        false
    else
        Foundation.Hooks.usePreferences().reducedMotion == true
    local v5 = if not FFlagProfileAvatarSeamlessLoad then
        nil
    else
        useAvatarCrossfade({isRevealed = not v1.isLoading, isReducedMotion = v4})

    React.useEffect(function() -- Line: 589; upvalues: u13 (val), u21 (val)
        if u13.current and u21.current then
            u13.current.CurrentCamera = u21.current
        end
    end)

    local createElement = React.createElement
    local v6 = {ZIndex = 2, Size = UDim2.new(1, 0, 0, a1.height)}
    local v7 = {
        Background = React.createElement(
            "ViewportFrame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ref = u13,
                Ambient = u70,
                LightColor = u75,
                ImageTransparency = if not FFlagProfileAvatarSeamlessLoad then nil else v5.avatarTransparency,
            },
            {
                WorldModel = React.createElement(
                    "WorldModel",
                    {ref = u17}
                ),
                Camera = React.createElement(
                    "Camera",
                    {
                        CameraType = Enum.CameraType.Scriptable,
                        CFrame = CFrame.lookAt(Vector3.new(0, 0, -8), (Vector3.new(0, 1, 10))),
                        ref = u21,
                    }
                ),
            }
        ),
    }
    v7.StandIn = if not FFlagProfileAvatarSeamlessLoad or not v5.isStandInShown or hasFailed then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-full", ZIndex = 2},
            {
                AvatarStandIn = React.createElement(
                    AvatarStandIn,
                    {
                        transparency = v5.standInTransparency,
                        cameraCFrame = CFrame.lookAt(Vector3.new(0, 0, -8), (Vector3.new(0, 1, 10))),
                        ambient = u70,
                        lightColor = u75,
                        cameraDistanceScale = a1.cameraDistanceScale,
                        shouldAnimate = EngineFeature
                            or UserInputService.PreferredInput ~= Enum.PreferredInput.Touch,
                        userId = if not FFlagProfileAvatarStandInBodyShape then nil else userId,
                        isReducedMotion = if not FFlagProfileAvatarStandInBodyShape then nil else v4,
                    }
                ),
            }
        )
    v7.FailedThumbnail = if not FFlagProfileAvatarSeamlessLoad
        or not hasFailed or not a1.userThumbnail then
        nil
    else
        React.createElement(
            Image,
            {
                tag = "anchor-center-center",
                ZIndex = 2,
                Position = UDim2.new(0.5, 0, 0.5, -24),
                Size = UDim2.new(1, -48, 1, -48),
                ScaleType = Enum.ScaleType.Fit,
                Image = a1.userThumbnail,
            }
        )
    local v8 = not FFlagProfileAvatarSeamlessLoad

    if v8 then
        v8 = v3

        if v8 then
            v8 = React.createElement(
                View,
                {tag = "size-full-full", ZIndex = 2},
                {
                    if not FFlagPPVBackgroundUse2DAsLoadingState then
                        React.createElement(
                            Loading,
                            {
                                size = IconSize.Large,
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            }
                        )
                    else
                        React.createElement(
                            LoadableImage,
                            {
                                BackgroundTransparency = 1,
                                useShimmerAnimationWhileLoading = true,
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.new(0.5, 0, 0.5, -24),
                                Size = UDim2.new(1, -48, 1, -48),
                                ScaleType = Enum.ScaleType.Fit,
                                Image = a1.userThumbnail,
                            }
                        ),
                }
            )
        end
    end

    v7.LoadingFrame = v8

    return createElement(View, v6, v7)
end