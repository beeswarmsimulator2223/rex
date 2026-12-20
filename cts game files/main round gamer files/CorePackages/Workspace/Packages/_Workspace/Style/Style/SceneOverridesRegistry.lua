-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.SceneOverridesRegistry
-- Decompile time: 10.15 ms

local Parent = script:FindFirstAncestor("Style").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ColorMode = Foundation.Enums.ColorMode
local getSceneOverridesStore = require(script.Parent.getSceneOverridesStore)

return function(a1)
    -- Line: 14
    -- upvalues: useTokens (val), React (val), ColorMode (val), getSceneOverridesStore (val)
    -- types: a1: table
    local isActive = a1.isActive
    local u3 = useTokens()
    local v1 = {u3}
    local u9 = React.useMemo(
        function() -- Line: 18; upvalues: u3 (val), ColorMode (upval)
            local Color3 = u3.Color.Extended.Gray.Gray_300.Color3
            local Color3_2 = u3.Color.Extended.Gray.Gray_400.Color3
            local Color3_3 = u3.Color.Extended.Gray.Gray_500.Color3
            local Color3_4 = u3.Color.Extended.Gray.Gray_700.Color3
            local Color3_5 = u3.Color.Extended.Gray.Gray_800.Color3
            local Color3_6 = u3.Color.Extended.Gray.Gray_900.Color3
            local Color3_7 = u3.Color.Extended.Gray.Gray_1100.Color3
            local Color3_8 = u3.Color.Surface.Surface_200.Color3
            local Color3_9 = u3.Color.Surface.Surface_100.Color3

            if u3.Config.ColorMode.Name == ColorMode.Light then
                return {
                    SkyboxBlockerTransparency = 0,
                    FogStart = 400,
                    FogEnd = 500,
                    SkyboxBlockerColor = Color3_2:Lerp(Color3_8, 0.6),
                    BackPanel = Color3_3:Lerp(Color3_8, 0.6),
                    Clouds = Color3_3:Lerp(Color3_8, 0.3),
                    LargerShapes = Color3_3:Lerp(Color3_8, 0.4),
                    AvatarParticles = Color3_3:Lerp(Color3_8, 0.4),
                    Baseplate = Color3:Lerp(Color3_8, 0.2),
                    FogColor = Color3_2:Lerp(Color3_8, 0.4),
                }
            end

            return {
                SkyboxBlockerTransparency = 0,
                FogStart = 400,
                FogEnd = 500,
                SkyboxBlockerColor = Color3_5:Lerp(Color3_8, 0.3),
                BackPanel = Color3_4:Lerp(Color3_8, 0.3),
                Clouds = Color3_4:Lerp(Color3_8, 0.3),
                LargerShapes = Color3_4:Lerp(Color3_9, 0.4),
                AvatarParticles = Color3_4:Lerp(Color3_8, 0.4),
                Baseplate = Color3_6:Lerp(Color3_8, 0.2),
                FogColor = Color3_7:Lerp(Color3_8, 0.3),
            }
        end,
        v1
    )
    local v2 = {isActive, u9}

    React.useEffect(
        function() -- Line: 59; upvalues: getSceneOverridesStore (upval), isActive (val), u9 (val)
            local u1 = getSceneOverridesStore()

            if not isActive then
                return
            end

            u1.setSceneOverrides(u9)

            return function() -- Line: 66; upvalues: u1 (val)
                u1.setSceneOverrides(nil)
            end
        end,
        v2
    )

    return a1.children
end