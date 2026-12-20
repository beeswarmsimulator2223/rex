-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.EarlyAccess.useEarlyAccessCaption
-- Decompile time: 1.34 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local useCountdownText = require(GamePlayButton.EarlyAccess.useCountdownText)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return function(a1) -- Line: 8; upvalues: useCountdownText (val), useLocalization (val)
    local v1 = useCountdownText(if not a1 then nil else a1.unlockTimestamp)
    local v2 = useLocalization({joinIn = {"Feature.RobloxSubscription.Action.JoinIn", time = v1}})

    if v1 == "" then
        return nil
    end

    return v2.joinIn
end