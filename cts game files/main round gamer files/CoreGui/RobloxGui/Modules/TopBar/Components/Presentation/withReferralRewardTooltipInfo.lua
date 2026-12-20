-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.withReferralRewardTooltipInfo
-- Decompile time: 2.66 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local HttpRequest = require(CorePackages.Packages.HttpRequest)
local FFlagLuaAppDefaultHttpRetry = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local u32 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 7; upvalues: HttpRequest (val)
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("WithReferralRewardTooltipInfoHttpRetryCount", 4),
})
local Url = require(CorePackages.Workspace.Packages.Http).Url
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local Cryo = require(CorePackages.Packages.Cryo)

function GetReferralRewardTooltipInfo() -- Line: 19; upvalues: Url (val), u32 (val)
    return u32(
        string.format(
            "%sreferral-reward-metadata/v1/get-reward-metadata?%s",
            Url.APIS_URL,
            (Url:makeQueryString({UniverseId = game.GameId}))
        ),
        "GET"
    )
end

function withReferralRewardTooltipInfo(a1) -- Line: 27; upvalues: Cryo (val), React (val), useLocalization (val)
    return function(a1_2) -- Line: 28; upvalues: Cryo (upval), React (upval), useLocalization (upval), a1 (val)
        local v1 = Cryo.Dictionary.join(
            a1_2,
            {referralRewardTooltipText = ""}
        )
        local v2, u11 = React.useState("")

        React.useEffect(
            function() -- Line: 33; upvalues: u11 (val)
                ((GetReferralRewardTooltipInfo()):andThen(function(a1) -- Line: 34; upvalues: u11 (upval)
                    if a1 and a1.responseBody and a1.responseBody.name then
                        u11(a1.responseBody.name)

                        task.delay(
                            4,
                            function() -- Line: 37; upvalues: u11 (upval)
                                u11("")
                            end
                        )
                    end
                end)):catch(function(a1) -- Line: 41
                    warn(a1)
                end)
            end,
            {}
        )

        local v3 = useLocalization({
            referralRewardTooltipText = {"CoreScripts.TopBar.RobloxMenuReferralRewardTooltip", referralRewardName = v2},
        })

        if v2 ~= "" then
            v1 = Cryo.Dictionary.join(
                v1,
                {referralRewardTooltipText = v3.referralRewardTooltipText}
            )
        end

        return React.createElement(a1, v1)
    end
end

return withReferralRewardTooltipInfo