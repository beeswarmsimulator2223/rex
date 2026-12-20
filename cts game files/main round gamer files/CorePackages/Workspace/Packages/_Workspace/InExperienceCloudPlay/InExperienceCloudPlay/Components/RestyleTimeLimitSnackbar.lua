-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Components.RestyleTimeLimitSnackbar
-- Decompile time: 3.72 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TransientUIOverlay = require(Parent.TransientUIOverlay)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local useSecondsLeft = require(InExperienceCloudPlay.Hooks.useSecondsLeft)
local useServiceProperty = require(InExperienceCloudPlay.Hooks.useServiceProperty)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

return function()
    -- Line: 19
    -- upvalues: React (val), getCloudClientService (val), useServiceProperty (val), useSecondsLeft (val)
    -- upvalues: FFlagLuaAppCloudClientRobloxRealityNameParam (val), useLocalization (val)
    -- upvalues: FStringLuaAppCloudClientRobloxRealityName (val), TransientUIOverlay (val)
    local v1 = React.useMemo(
        getCloudClientService,
        {}
    )
    local v2 = useServiceProperty(v1, "SessionTimeLimit")
    local v3 = useSecondsLeft(if not (useServiceProperty(v1, "IsRobloxRealityEnvironment") == true) then nil else v1, if typeof(v2) ~= "number" then nil else v2)
    local u35 = React.useRef(false)
    local u45 = if not FFlagLuaAppCloudClientRobloxRealityNameParam then
        useLocalization({title = "Feature.CloudClient.Label.RobloxRealityEndingSoon"})
    else
        useLocalization({
            title = {
                "Feature.CloudClient.Label.RobloxRealityEndingSoonV2",
                productName = FStringLuaAppCloudClientRobloxRealityName,
            },
        })
    local u52 = false

    if v3 ~= nil then
        u52 = false

        if v3 > 0 then
            u52 = v3 <= 60
        end
    end

    local useEffect = React.useEffect
    local v4 = {u52, u45.title}

    useEffect(
        function() -- Line: 33; upvalues: u52 (val), u35 (val), TransientUIOverlay (upval), u45 (val)
            if u52 and not u35.current then
                u35.current = true
                TransientUIOverlay.displaySnackbar(
                    {kind = "snackbar", title = u45.title},
                    7
                )
            end
        end,
        v4
    )

    return nil
end