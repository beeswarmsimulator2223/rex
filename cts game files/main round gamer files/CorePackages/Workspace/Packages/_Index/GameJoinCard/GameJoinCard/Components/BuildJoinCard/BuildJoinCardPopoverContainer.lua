-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.BuildJoinCard.BuildJoinCardPopoverContainer
-- Decompile time: 0.98 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local DesktopGameJoinCard = require(GameJoinCard.Components.DesktopGameJoinCard.DesktopGameJoinCard)
local BuildJoinCardMedia = require(script.Parent.BuildJoinCardMedia)
local useBuildJoinCardViewModel = require(script.Parent.useBuildJoinCardViewModel)

local function noop(a1) -- Line: 20
end

return function(a1)
    -- Line: 22
    -- upvalues: useBuildJoinCardViewModel (val), useLocalization (val), React (val), BuildJoinCardMedia (val)
    -- upvalues: DesktopGameJoinCard (val), noop (val)
    -- types: a1: table
    local v1 = useBuildJoinCardViewModel({keepsOpenOnNavigation = false, userId = a1.userId, onClose = a1.onClose})
    local v2 = useLocalization({isMakingGameIn = "Feature.Profile.Label.IsMakingGameIn", build = "CommonUI.Features.NavBar.Build"})

    return React.createElement(
        DesktopGameJoinCard,
        {
            layoutOrder = 1,
            gameIconUrl = "",
            isLoading = false,
            isConsole = false,
            consolePlatformLabel = "",
            playerName = a1.playerName,
            experienceName = v2.build,
            onJoin = noop,
            onViewExperienceDetails = noop,
            anchorRef = a1.anchorRef,
            isOpen = a1.isOpen,
            onClose = a1.onClose,
            actions = v1.actions,
            content = {
                media = React.createElement(
                    BuildJoinCardMedia,
                    {slot = "Icon", userId = a1.userId}
                ),
                activityText = v2.isMakingGameIn,
            },
        }
    )
end