-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsShareChip
-- Decompile time: 1.95 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local Game = (require(Parent.DataHydration)).Game
local Localization = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local useLocalization = Localization.Hooks.useLocalization
local useExperienceDetailsShare = require(ServerDrivenUi.Content.ExperienceDetails.Hooks.useExperienceDetailsShare)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), SignalsReact (val), Game (val), useExperienceDetailsShare (val), React (val)
    -- upvalues: SduiChip (val), Foundation (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local v1 = useLocalization({share = "Feature.SocialShare.Action.Share"})
    local v2 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)

    return React.createElement(
        SduiChip,
        {
            text = v1.share,
            leadingIconName = Foundation.Enums.IconName.ArrowThickToRight,
            onActivated = useExperienceDetailsShare(universeId, v2 and v2.rootPlaceId or nil, "ExperienceDetailsShareChip"),
            layoutOrder = layoutOrder,
        }
    )
end)