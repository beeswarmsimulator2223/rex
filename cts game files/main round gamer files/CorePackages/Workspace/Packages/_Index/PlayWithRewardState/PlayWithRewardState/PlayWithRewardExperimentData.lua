-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardState.PlayWithRewardState.PlayWithRewardExperimentData
-- Decompile time: 1.93 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("PlayWithRewardState").Parent
local mutedError = require(Parent.Loggers).mutedError
local t = require(Parent.t)
local FFlagLuaAppEnableContainedRewardUi = require(script.Parent.FFlagLuaAppEnableContainedRewardUi)
local u39 = t.interface({
    titleText = t.string,
    subtitleText = t.string,
    buttonText = t.string,
    coachmarkTitleText = t.string,
    coachmarkSubtitleText = t.string,
    showButton = t.boolean,
    variantId = t.string,
    keepRewardContained = if not FFlagLuaAppEnableContainedRewardUi then nil else t.optional(t.boolean),
})
local v1 = {}
local u41 = {
    titleText = "",
    subtitleText = "",
    buttonText = "",
    coachmarkTitleText = "",
    coachmarkSubtitleText = "",
    showButton = false,
    variantId = "",
    keepRewardContained = if not FFlagLuaAppEnableContainedRewardUi then nil else false,
}

function v1.fromJsonData(a1)
    -- Line: 44
    -- upvalues: u41 (val), HttpService (val), u39 (val), mutedError (val), FFlagLuaAppEnableContainedRewardUi (val)
    -- types: a1: string
    local v1 = table.clone(u41)
    local success, err = pcall(function() -- Line: 47; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1)
    end)

    if success then
        local v2, v3 = u39(err)

        if not v2 then
            mutedError((("PlayWithRewardExperimentData invalid: %*"):format((tostring(v3)))))
            return v1
        end

        v1.titleText = err.titleText
        v1.subtitleText = err.subtitleText
        v1.buttonText = err.buttonText
        v1.coachmarkTitleText = err.coachmarkTitleText
        v1.coachmarkSubtitleText = err.coachmarkSubtitleText
        v1.showButton = err.showButton
        v1.variantId = err.variantId

        if FFlagLuaAppEnableContainedRewardUi then
            v1.keepRewardContained = err.keepRewardContained or false
        end
    end

    return v1
end

return v1