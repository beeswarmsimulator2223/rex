-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.AvatarStandIn
-- Decompile time: 5.65 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local AvatarModelPrefetch = require(EditProfileBackground.Common.AvatarModelPrefetch)
local AvatarScene = require(EditProfileBackground.Common.AvatarScene)
local StandInAvatar = require(EditProfileBackground.Common.StandInAvatar)
local useStandInSwap = require(script.Parent.useStandInSwap)
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape

local function getStandInClone(a1)
    -- Line: 35
    -- upvalues: FFlagProfileAvatarStandInBodyShape (val), StandInAvatar (val), AvatarModelPrefetch (val)
    -- types: a1: number?
    if FFlagProfileAvatarStandInBodyShape and a1 ~= nil then
        return AvatarModelPrefetch.getBodyShapeStandIn(a1):andThen(function(a1) -- Line: 39; types: a1: userdata?
            if a1 then
                return (a1:Clone())
            end

            return nil
        end)
    end

    return StandInAvatar.get()
end

local function StandInScene(a1)
    -- Line: 44
    -- upvalues: React (val), FFlagProfileAvatarStandInBodyShape (val), StandInAvatar (val), AvatarModelPrefetch (val)
    -- upvalues: AvatarScene (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {a1.bodyShapeUserId, a1.cameraDistanceScale, a1.shouldAnimate}

    useEffect(
        function()
            -- Line: 50
            -- upvalues: u4 (val), u12 (val), a1 (val), FFlagProfileAvatarStandInBodyShape (upval)
            -- upvalues: StandInAvatar (upval), AvatarModelPrefetch (upval), u8 (val), AvatarScene (upval)
            if u4.current and u12.current then
                u4.current.CurrentCamera = u12.current
            end

            local u8_2 = false
            local u9 = nil
            local bodyShapeUserId = a1.bodyShapeUserId

            ;((if not FFlagProfileAvatarStandInBodyShape then StandInAvatar.get() else if bodyShapeUserId ~= nil then AvatarModelPrefetch.getBodyShapeStandIn(bodyShapeUserId):andThen(function(a1)
                -- Line: 39
                -- types: a1: userdata?
                if a1 then
                    return (a1:Clone())
                end

                return nil
            end) else StandInAvatar.get()):andThen(function(a1_2)
                -- Line: 58
                -- upvalues: a1 (upval), u8_2 (ref), u8 (upval), u9 (ref), AvatarScene (upval), u12 (upval)
                -- types: a1_2: userdata?
                if a1_2 == nil then
                    if a1.onMissing then
                        a1.onMissing()
                    end

                    return
                end

                if not u8_2 and u8.current ~= nil then
                    u9 = a1_2
                    a1_2.Parent = u8.current

                    AvatarScene.place(a1_2, u12.current, a1.cameraDistanceScale)

                    if a1.shouldAnimate then
                        AvatarScene.playIdle(a1_2)
                    end

                    if a1.onPlaced then
                        a1.onPlaced()
                    end

                    return
                end

                a1_2:Destroy()
            end)):catch(function() -- Line: 79; upvalues: a1 (upval)
                if a1.onMissing then
                    a1.onMissing()
                end
            end)

            return function() -- Line: 85; upvalues: u8_2 (ref), u9 (ref)
                u8_2 = true

                if u9 then
                    u9:Destroy()
                end
            end
        end,
        v1
    )

    return React.createElement(
        "ViewportFrame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ref = u4,
            ImageTransparency = a1.transparency,
            Ambient = a1.ambient,
            LightColor = a1.lightColor,
        },
        {
            WorldModel = React.createElement(
                "WorldModel",
                {ref = u8}
            ),
            Camera = React.createElement(
                "Camera",
                {
                    CameraType = Enum.CameraType.Scriptable,
                    CFrame = a1.cameraCFrame,
                    ref = u12,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 112
    -- upvalues: FFlagProfileAvatarStandInBodyShape (val), useStandInSwap (val), React (val), StandInScene (val)
    -- types: a1: table
    local userId = if not FFlagProfileAvatarStandInBodyShape then nil else a1.userId
    local v1 = if not FFlagProfileAvatarStandInBodyShape then
        nil
    else
        useStandInSwap({
            userId = userId,
            transparency = a1.transparency,
            isReducedMotion = a1.isReducedMotion,
            runService = a1.runService,
        })
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    local genericTransparency = if not FFlagProfileAvatarStandInBodyShape then
        a1.transparency
    else
        v1.genericTransparency
    v3.transparency = genericTransparency
    v3.cameraCFrame = a1.cameraCFrame
    v3.ambient = a1.ambient
    v3.lightColor = a1.lightColor
    v3.cameraDistanceScale = a1.cameraDistanceScale
    v3.shouldAnimate = a1.shouldAnimate
    v2.Generic = createElement_2(StandInScene, v3)
    v2.BodyShape = if not FFlagProfileAvatarStandInBodyShape or not userId then
        nil
    else
        React.createElement(
            StandInScene,
            {
                transparency = v1.bodyShapeTransparency,
                cameraCFrame = a1.cameraCFrame,
                ambient = a1.ambient,
                lightColor = a1.lightColor,
                cameraDistanceScale = a1.cameraDistanceScale,
                shouldAnimate = a1.shouldAnimate,
                bodyShapeUserId = userId,
                onPlaced = v1.onBodyShapePlaced,
                onMissing = v1.onBodyShapeMissing,
            }
        )

    return createElement(Fragment, nil, v2)
end