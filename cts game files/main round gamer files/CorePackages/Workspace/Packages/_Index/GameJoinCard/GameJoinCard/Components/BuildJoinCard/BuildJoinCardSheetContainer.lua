-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.BuildJoinCard.BuildJoinCardSheetContainer
-- Decompile time: 1.95 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local MobileGameJoinCard = require(GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard)
local BuildJoinCardMedia = require(script.Parent.BuildJoinCardMedia)
local useBuildJoinCardViewModel = require(script.Parent.useBuildJoinCardViewModel)
local usePlayerName = require(GameJoinCard.Hooks.usePlayerName)

local function noop(a1) -- Line: 14
end

return function()
    -- Line: 16
    -- upvalues: Navigation (val), usePlayerName (val), React (val), useBuildJoinCardViewModel (val)
    -- upvalues: useLocalization (val), BuildJoinCardMedia (val), MobileGameJoinCard (val), noop (val)
    local u2 = Navigation.useNavigation()
    local userId = u2.getParam("userId")
    local v1 = false

    if type(userId) == "string" then
        v1 = userId ~= ""
    end

    assert(v1, "BuildJoinCard route needs a userId param")

    local v2 = usePlayerName(userId)
    v1 = Navigation.useNavigationFocus()
    local v3 = {u2}
    local v4 = React.useCallback(
        function() -- Line: 22; upvalues: u2 (val)
            u2.goBack()
        end,
        v3
    )

    return React.createElement(
        MobileGameJoinCard,
        {
            canUsePlatformChat = false,
            universeId = "",
            experienceName = "",
            isLoading = false,
            isInExperience = false,
            isNavigationFocused = v1,
            onClose = v4,
            onJoin = noop,
            onViewExperienceDetails = noop,
            onChat = noop,
            userId = userId,
            playerName = v2,
            actions = (useBuildJoinCardViewModel({keepsOpenOnNavigation = true, userId = userId, onClose = v4})).actions,
            content = {
                media = React.createElement(
                    BuildJoinCardMedia,
                    {slot = "Banner", userId = userId}
                ),
                title = v2,
                subtitle = (useLocalization({subtitle = "Feature.Profile.Label.IsMakingGameInBuild"})).subtitle,
            },
        }
    )
end