-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitViewport.OutfitViewport
-- Decompile time: 22.04 ms

local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local EventConnection = (require(Parent.ReactUtils)).EventConnection
local Foundation = require(Parent.Foundation)
local OutfitViewportUtils = require(script.Parent.OutfitViewportUtils)
local useOutfitViewportInteractions = require(script.Parent.useOutfitViewportInteractions)
local u41 = game:DefineFastFlag("AvatarSwitcherPlayRandomEmote", false)
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local u50 = Color3.fromRGB(218, 203, 173)

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), useOutfitViewportInteractions (val), HttpService (val)
    -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (val), OutfitViewportUtils (val), u41 (val), u50 (val)
    -- upvalues: Foundation (val), EventConnection (val), UserInputService (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local v1, u17 = React.useState(true)
    local u21 = React.useRef("")
    local u25 = React.useRef(0)
    local v2 = not v1
    local v3 = useOutfitViewportInteractions({defaultCameraDistanceRef = u25})
    local useCallback = React.useCallback
    local v4 = {a1.onLoadingFailed}
    local u35 = useCallback(
        function(a1_2, a2)
            -- Line: 50
            -- upvalues: u17 (val), u4 (val), HttpService (upval), u21 (val)
            -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (upval), OutfitViewportUtils (upval), a1 (val)
            -- upvalues: u25 (val), u41 (upval)
            -- types: a1_2: number?
            u17(true)

            if u4.current then
                u4.current:ClearAllChildren()
            end

            if a1_2 and a2 then
                local v1, v2, v3
                local v4 = HttpService:GenerateGUID(false)
                u21.current = v4

                if not FFlagAvatarSwitcherAccurateAvatarWarning then
                    local success_2, err_2 = pcall(function()
                        -- Line: 99
                        -- upvalues: OutfitViewportUtils (upval), a1_2 (val), a2 (val)
                        return OutfitViewportUtils.buildOutfitModel(a1_2, a2)
                    end)

                    if success_2 and err_2 then
                        v1 = err_2
                        v2 = v1:WaitForChild("HumanoidRootPart", 10)

                        if not v2 then
                            if a1.onLoadingFailed then
                                a1.onLoadingFailed()
                            end

                            return
                        end

                        if u21.current ~= v4 then
                            v1:Destroy()
                            return
                        end

                        v1.Parent = u4.current
                        v2.CFrame = CFrame.new(v2.CFrame.Position - (v1:GetBoundingBox()).Position)
                        u25.current = OutfitViewportUtils.getCameraDistance(v1, 50)

                        if not u41 then
                            v3 = OutfitViewportUtils.loadIdleAnimationForAvatar(v1)

                            if v3 then
                                v3:Play()
                            end
                        else
                            OutfitViewportUtils.playRandomEmote(v1)
                        end

                        u17(false)

                        return
                    end

                    if a1.onLoadingFailed then
                        a1.onLoadingFailed()
                    end

                    return
                end

                local success, err, v5 = pcall(function()
                    -- Line: 71
                    -- upvalues: OutfitViewportUtils (upval), a1_2 (val), a2 (val)
                    return OutfitViewportUtils.buildOutfitModel(a1_2, a2)
                end)
                v1 = err
                local v6 = v5

                if success and v1 and v6 then
                    local Humanoid = v1:WaitForChild("Humanoid", 10)
                    v2 = Humanoid and Humanoid.RootPart

                    if Humanoid and v2 then
                        if u21.current ~= v4 then
                            v1:Destroy()
                            return
                        end

                        if a1.onLoaded then
                            a1.onLoaded(Humanoid, v6)
                        end

                        v1.Parent = u4.current
                        v2.CFrame = CFrame.new(v2.CFrame.Position - (v1:GetBoundingBox()).Position)
                        u25.current = OutfitViewportUtils.getCameraDistance(v1, 50)

                        if not u41 then
                            v3 = OutfitViewportUtils.loadIdleAnimationForAvatar(v1)

                            if v3 then
                                v3:Play()
                            end
                        else
                            OutfitViewportUtils.playRandomEmote(v1)
                        end

                        u17(false)

                        return
                    end

                    if a1.onLoadingFailed then
                        a1.onLoadingFailed()
                    end

                    return
                end

                if a1.onLoadingFailed then
                    a1.onLoadingFailed()
                end
            end
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {a1.outfitId, a1.rigType, u35}

    useEffect(
        function() -- Line: 143; upvalues: u35 (val), a1 (val)
            task.spawn(function() -- Line: 144; upvalues: u35 (upval), a1 (upval)
                u35(a1.outfitId, a1.rigType)
            end)
        end,
        v5
    )

    React.useLayoutEffect(
        function() -- Line: 150; upvalues: u12 (val), u8 (val)
            if u12.current then
                u12.current.CurrentCamera = u8.current
            end
        end,
        {}
    )

    local u53 = React.useCallback(
        function(a1) -- Line: 159; upvalues: u12 (val); types: a1: boolean
            local current = u12.current and u12.current:FindFirstAncestorOfClass("ScreenGui")
            local InputWrapper = current and current:FindFirstChild("InputWrapper", true)

            if InputWrapper and InputWrapper:IsA("Frame") then
                InputWrapper.Interactable = a1
            end
        end,
        {}
    )
    local createElement = React.createElement
    local v6 = {
        Size = UDim2.fromScale(1, 1),
        LightColor = u50,
        LightDirection = Vector3.new(-1, -1, 2),
        BackgroundTransparency = 1,
        ref = u12,
    }
    local InputBegan = React.Event.InputBegan
    v6[InputBegan] = if not v2 then nil else v3.onInputBegan

    v6[React.Event.MouseEnter] = function() -- Line: 176; upvalues: u53 (val)
        u53(false)
    end

    v6[React.Event.MouseLeave] = function() -- Line: 179; upvalues: u53 (val)
        u53(true)
    end

    return createElement(
        "ViewportFrame",
        v6,
        {
            WorldModel = React.createElement(
                "WorldModel",
                {ref = u4}
            ),
            Camera = React.createElement(
                "Camera",
                {
                    FieldOfView = 50,
                    CameraType = Enum.CameraType.Scriptable,
                    CFrame = v3.cameraCFrame,
                    ref = u8,
                }
            ),
            LoadingSpinner = v1
                and React.createElement(
                    Foundation.Loading,
                    {
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                    }
                ),
            InputChangedConnection = v2
                and React.createElement(
                    EventConnection,
                    {event = UserInputService.InputChanged, callback = v3.onInputChanged}
                ),
            InputEndedConnection = v2
                and React.createElement(
                    EventConnection,
                    {event = UserInputService.InputEnded, callback = v3.onInputEnded}
                ),
        }
    )
end)