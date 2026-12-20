-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.useSeamlessAvatarLoad
-- Decompile time: 11.28 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local ErrorTypes = (require(EditProfileBackground.Analytics)).ErrorTypes
local AvatarModelPrefetch = require(EditProfileBackground.Common.AvatarModelPrefetch)
local AvatarScene = require(EditProfileBackground.Common.AvatarScene)
local getCharacterAppearanceInfoAsync = require(EditProfileBackground.Common.getCharacterAppearanceInfoAsync)
local FFlagProfileAvatarLoadTelemetry = require(Parent.SharedFlags).FFlagProfileAvatarLoadTelemetry
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local InsertService = game:GetService("InsertService")

return function(a1)
    -- Line: 65
    -- upvalues: React (val), FFlagProfileAvatarLoadTelemetry (val), FFlagProfileAvatarStandInBodyShape (val)
    -- upvalues: AvatarModelPrefetch (val), Promise (val), getCharacterAppearanceInfoAsync (val), Cryo (val)
    -- upvalues: InsertService (val), ErrorTypes (val), AvatarScene (val), FFlagProfileInspectAvatarSpin (val)
    -- upvalues: FFlagProfileInspectAvatarShopChip (val)
    -- types: a1: table
    local userId = a1.userId
    local localUserId = a1.localUserId
    local v1, u7 = React.useState(true)
    local v2, u12 = React.useState(false)
    local useEffect = React.useEffect
    local v3 = {userId, a1.cameraDistanceScale, localUserId}

    useEffect(
        function()
            -- Line: 72
            -- upvalues: userId (val), a1 (val), u7 (val), u12 (val), FFlagProfileAvatarLoadTelemetry (upval)
            -- upvalues: FFlagProfileAvatarStandInBodyShape (upval), AvatarModelPrefetch (upval), Promise (upval)
            -- upvalues: getCharacterAppearanceInfoAsync (upval), Cryo (upval), InsertService (upval)
            -- upvalues: ErrorTypes (upval), localUserId (val), AvatarScene (upval)
            -- upvalues: FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval)
            if not userId then
                return nil
            end

            local worldModelRef = a1.worldModelRef
            local cameraRef = a1.cameraRef
            local viewportFrameRef = a1.viewportFrameRef
            local characterRef = a1.characterRef
            local u10 = false
            local u11 = nil
            local u13 = os.clock()

            u7(true)
            u12(false)

            local function reportLoad(a1_2, a2)
                -- Line: 86
                -- upvalues: a1 (upval), FFlagProfileAvatarLoadTelemetry (upval), u13 (val)
                -- types: a1_2: boolean, a2: boolean?
                local onAvatarLoadFinished = a1.onAvatarLoadFinished

                if FFlagProfileAvatarLoadTelemetry and onAvatarLoadFinished then
                    onAvatarLoadFinished({
                        succeeded = a1_2,
                        loadTimeMs = (os.clock() - u13) * 1000,
                        compositionTimedOut = a2,
                    })
                end
            end

            task.defer(function()
                -- Line: 97
                -- upvalues: u10 (ref), FFlagProfileAvatarStandInBodyShape (upval), AvatarModelPrefetch (upval)
                -- upvalues: userId (upval), Promise (upval), getCharacterAppearanceInfoAsync (upval), Cryo (upval)
                -- upvalues: InsertService (upval), a1 (upval), ErrorTypes (upval), u12 (upval), u7 (upval)
                -- upvalues: FFlagProfileAvatarLoadTelemetry (upval), u13 (val), localUserId (upval), u11 (ref)
                -- upvalues: worldModelRef (val), characterRef (val), AvatarScene (upval), cameraRef (val)
                -- upvalues: FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval)
                -- upvalues: viewportFrameRef (val)
                local v1

                if u10 then
                    return
                end

                local v2 = (if not FFlagProfileAvatarStandInBodyShape then Promise.new(function(a1)
                    -- Line: 104
                    -- upvalues: getCharacterAppearanceInfoAsync (upval), userId (upval)
                    local success, err = pcall(getCharacterAppearanceInfoAsync, userId)
                    a1(if not success then nil else err)
                end) else AvatarModelPrefetch.getAppearanceInfo(userId)):andThen(function(a1)
                    -- Line: 108
                    -- upvalues: u10 (upval), Cryo (upval), Promise (upval), InsertService (upval)
                    if not u10 and a1 and a1.assets then
                        local v1 = Cryo.List.findWhere(
                            a1.assets,
                            function(a1) -- Line: 112
                                return a1.assetType.name == "Gear"
                            end
                        )

                        if not v1 then
                            return nil
                        end

                        local u11 = a1.assets[v1]

                        return Promise.new(function(a1_2)
                            -- Line: 119
                            -- upvalues: InsertService (upval), u11 (val), a1 (val)
                            -- types: a1_2: function
                            local success, err = pcall(function()
                                -- Line: 120
                                -- upvalues: InsertService (upval), u11 (upval)
                                return (InsertService:LoadAsset(u11.id)):FindFirstChildOfClass("Tool")
                            end)
                            a1_2(
                                if not success or not err or not err:IsA("Tool") then
                                    nil
                                else
                                    {tool = err, bodyType = a1.playerAvatarType}
                            )
                        end)
                    end

                    return nil
                end)
                local v3, v4 = AvatarModelPrefetch.get(userId):await()

                if u10 then
                    return
                end

                if not v3 then
                    local analytics = a1.analytics

                    if analytics then
                        analytics.fireAnalyticsEvent(
                            "EditProfileBackgroundFailure",
                            {errorType = ErrorTypes.CharacterModelCreationFailed}
                        )
                    end

                    u12(true)
                    u7(false)

                    local onAvatarLoadFinished = a1.onAvatarLoadFinished

                    if FFlagProfileAvatarLoadTelemetry and onAvatarLoadFinished then
                        onAvatarLoadFinished({succeeded = false, loadTimeMs = (os.clock() - u13) * 1000})
                    end

                    return
                end

                if localUserId and (tonumber(localUserId)) == userId then
                    AvatarModelPrefetch.clear(userId)
                end

                local u61 = v4:Clone()
                u11 = u61
                u61.Name = "Character"
                local u63 = false
                local Humanoid = u61:FindFirstChildOfClass("Humanoid")

                if not Humanoid then
                    v1 = Promise.resolve()
                else
                    v1 = Promise.race({
                        Promise.fromEvent(Humanoid.ClusterCompositionFinished),
                        ((Promise.delay(3)):andThen(function() -- Line: 165; upvalues: u63 (ref)
                            u63 = true
                        end)),
                    })
                end

                u61.Parent = worldModelRef.current
                characterRef.current = u61

                AvatarScene.place(u61, cameraRef.current, a1.cameraDistanceScale)

                local function reportAnimationFailure() -- Line: 175; upvalues: a1 (upval), ErrorTypes (upval)
                    local analytics = a1.analytics

                    if analytics then
                        analytics.fireAnalyticsEvent(
                            "EditProfileBackgroundFailure",
                            {errorType = ErrorTypes.CharacterAnimationFailed}
                        )
                    end
                end

                local u109 = nil
                local u110 = nil

                if a1.shouldAnimate then
                    local success, err, v5 = pcall(function() -- Line: 187; upvalues: AvatarScene (upval), u61 (val)
                        return (AvatarScene.playIdle(u61)), AvatarScene.getEquippedEmoteAssetId(u61)
                    end)

                    if not success or not err then
                        local analytics_2 = a1.analytics

                        if analytics_2 then
                            analytics_2.fireAnalyticsEvent(
                                "EditProfileBackgroundFailure",
                                {errorType = ErrorTypes.CharacterAnimationFailed}
                            )
                        end
                    else
                        u109 = err
                        u110 = v5
                    end
                end

                local v6 = if not u110 then
                    Promise.resolve(nil)
                else
                    Promise.new(function(a1) -- Line: 197; upvalues: InsertService (upval), u110 (ref)
                        local success, err = pcall(function()
                            -- Line: 198
                            -- upvalues: InsertService (upval), u110 (upval)
                            return (InsertService:LoadAsset(u110)):FindFirstChildOfClass("Animation")
                        end)
                        a1(if not success then nil else err)
                    end)
                v2:andThen(function(a1_2)
                    -- Line: 205
                    -- upvalues: u10 (upval), a1 (upval), u61 (val)
                    -- types: a1_2: table?
                    if not u10 and a1_2 then
                        if a1_2.bodyType == "R15" then
                            a1.equipGearR15(u61, a1_2.tool)
                            return
                        end

                        if a1_2.bodyType == "R6" then
                            a1.equipGearR6(u61, a1_2.tool)
                        end
                    end
                end)

                v1:await()

                if u10 then
                    return
                end

                AvatarScene.place(u61, cameraRef.current, a1.cameraDistanceScale)
                u7(false)

                local v7 = u63
                local onAvatarLoadFinished_2 = a1.onAvatarLoadFinished

                if FFlagProfileAvatarLoadTelemetry and onAvatarLoadFinished_2 then
                    onAvatarLoadFinished_2({
                        succeeded = true,
                        loadTimeMs = (os.clock() - u13) * 1000,
                        compositionTimedOut = v7,
                    })
                end

                if FFlagProfileInspectAvatarSpin or FFlagProfileInspectAvatarShopChip then
                    local onSceneReady = a1.onSceneReady

                    if onSceneReady
                        and cameraRef.current
                        and viewportFrameRef.current
                        and worldModelRef.current then
                        onSceneReady({
                            character = u61,
                            camera = cameraRef.current,
                            viewportFrame = viewportFrameRef.current,
                            worldModel = worldModelRef.current,
                        })
                    end
                end

                v6:andThen(function(a1_2)
                    -- Line: 236
                    -- upvalues: u10 (upval), AvatarScene (upval), u61 (val), u109 (ref), a1 (upval), ErrorTypes (upval)
                    -- types: a1_2: userdata?
                    if not u10 and a1_2 then
                        local v1 = u109

                        if not pcall(AvatarScene.playEmote, u61, a1_2, v1) then
                            local analytics = a1.analytics

                            if analytics then
                                analytics.fireAnalyticsEvent(
                                    "EditProfileBackgroundFailure",
                                    {errorType = ErrorTypes.CharacterAnimationFailed}
                                )
                            end
                        end
                    end
                end)
            end)

            return function() -- Line: 246; upvalues: u10 (ref), u11 (ref), characterRef (val)
                u10 = true

                if u11 then
                    u11:Destroy()

                    if characterRef.current == u11 then
                        characterRef.current = nil
                    end
                end
            end
        end,
        v3
    )

    return {isLoading = v1, hasFailed = v2}
end