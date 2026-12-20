-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingContextualMenu
-- Decompile time: 4.54 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withStyle = UIBlox.Style.withStyle
local withLocalization = dependencies.withLocalization
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local Images = UIBlox.App.ImageSet.Images
local mapStateToProps = require(FriendsLanding.Components.FriendsLandingContainer.mapStateToProps)
local RoactRodux = dependencies.RoactRodux
local compose = dependencies.SocialLibraries.RoduxTools.compose
local FriendsNetworking = dependencies.FriendsNetworking
local EnumScreens = require(FriendsLanding.EnumScreens)
local memoize = dependencies.memoize
local Otter = dependencies.Otter
local u47 = (require(Parent.DataHydration)).Friends.FriendsStore.get()
local v1 = Roact.PureComponent:extend("FriendsLandingContextualMenu")
local u53 = {motorCallback = Otter.instant}
u53.open = {targetValue = 1}
u53.close = {targetValue = 0}

function v1.init(a1) -- Line: 37; upvalues: memoize (val), EnumScreens (val), u47 (val), Images (val)
    function a1.onClose() -- Line: 38; upvalues: a1 (val)
        if a1.props.navigation then
            a1.props.navigation.goBack()
        end
    end

    a1.onUnfriend = memoize(function(a1_2, a2) -- Line: 44; upvalues: a1 (val), EnumScreens (upval)
        a1.props.navigation.navigate(
            EnumScreens.GenericToast,
            {toastProps = {toastContent = {toastTitle = a1_2, iconImage = a2}}}
        )
    end)
    a1.onActivated = memoize(function(a1_2, a2) -- Line: 55; upvalues: a1 (val), u47 (upval), Images (upval)
        return function() -- Line: 56; upvalues: a1 (upval), u47 (upval), a1_2 (val), Images (upval), a2 (val)
            local userId = a1.props.navigation.state.params.userId

            if userId ~= nil then
                ((u47.Unfriend(userId)):andThen(function()
                    -- Line: 61
                    -- upvalues: a1 (upval), a1_2 (upval), Images (upval)
                    a1.onUnfriend(a1_2, Images["icons/actions/friends/friendRemove"])
                end)):catch(function() -- Line: 64; upvalues: a1 (upval), a2 (upval)
                    a1.onUnfriend(a2)
                end)
            end

            a1.onClose()
        end
    end)
end

function v1.render(a1)
    -- Line: 73
    -- upvalues: withStyle (val), withLocalization (val), Roact (val), ContextualMenu (val), Images (val)
    -- upvalues: MenuDirection (val), u53 (val)
    return withStyle(function(a1_2)
        -- Line: 74
        -- upvalues: withLocalization (upval), Roact (upval), ContextualMenu (upval), Images (upval), a1 (val)
        -- upvalues: MenuDirection (upval), u53 (upval)
        return withLocalization({
            unfriend = "Feature.Friends.Action.Unfriend",
            error = "Feature.Toast.NetworkingError.SomethingIsWrong",
            success = "Feature.Friends.Action.FriendRemoved",
        })(function(a1_2)
            -- Line: 79
            -- upvalues: Roact (upval), ContextualMenu (upval), Images (upval), a1 (upval), MenuDirection (upval)
            -- upvalues: u53 (upval)
            return Roact.createElement(
                ContextualMenu,
                {
                    open = true,
                    closeBackgroundVisible = false,
                    buttonProps = {
                        {
                            icon = Images["icons/actions/friends/friendRemove"],
                            text = a1_2.unfriend,
                            onActivated = a1.onActivated(a1_2.success, a1_2.error),
                        },
                    },
                    menuDirection = MenuDirection.Up,
                    openPositionY = UDim.new(1, -24),
                    screenSize = a1.props.screenSize,
                    onDismiss = a1.onClose,
                    motorOverrideOptions = u53,
                }
            )
        end)
    end)
end

return compose(
    RoactRodux.connect(
        mapStateToProps,
        function(a1) -- Line: 105; upvalues: FriendsNetworking (val)
            return {
                unfriendTargetUserId = function(a1_2) -- Line: 107; upvalues: a1 (val), FriendsNetworking (upval)
                    return a1(FriendsNetworking.UnfriendTargetUserId.API(a1_2))
                end,
            }
        end
    ),
    FriendsLandingContext.connect(function(a1, a2) -- Line: 112
        return {screenSize = a1.screenSize}
    end)
)(v1)