-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingHeaderBar
-- Decompile time: 2.74 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local withLocalization = dependencies.withLocalization
local Actions = dependencies.RoactNavigation.Actions
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingHeaderBarPresentational = require(script.FriendsLandingHeaderBarPresentational)
local AppHeaderBar = dependencies.AppHeaderBar
local getActiveChildNavigationOptionsSafely = require(FriendsLanding.Navigator.getActiveChildNavigationOptionsSafely)
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local v1 = Roact.PureComponent:extend("FriendsLandingHeaderBar")

function v1.init(a1) -- Line: 18; upvalues: AppHeaderBar (val), isTenFootInterface (val), Actions (val)
    function a1.renderLeft(a1, a2, a3)
        -- Line: 19
        -- upvalues: AppHeaderBar (upval), isTenFootInterface (upval), Actions (upval)
        local makeBackButton = AppHeaderBar.makeBackButton

        if isTenFootInterface() then
            return nil
        end

        return makeBackButton(function() -- Line: 25; upvalues: a1 (val), Actions (upval)
            a1.dispatch(Actions.back())
        end)
    end
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: FriendsLandingContext (val), getActiveChildNavigationOptionsSafely (val), withLocalization (val)
    -- upvalues: Roact (val), FriendsLandingHeaderBarPresentational (val)
    return FriendsLandingContext.with(function(a1_2)
        -- Line: 34
        -- upvalues: a1 (val), getActiveChildNavigationOptionsSafely (upval), withLocalization (upval), Roact (upval)
        -- upvalues: FriendsLandingHeaderBarPresentational (upval)
        local navigation = a1.props.navigation
        local u6 = getActiveChildNavigationOptionsSafely(navigation)

        return withLocalization({titleText = u6.headerText.raw})(function(a1_3)
            -- Line: 40
            -- upvalues: a1_2 (val), Roact (upval), FriendsLandingHeaderBarPresentational (upval), u6 (val), a1 (upval)
            -- upvalues: navigation (val)
            local v1, v2
            local titleText = a1_3.titleText

            if not a1_2.addFriendsPageSearchbarEnabled then
                local createElement_2 = Roact.createElement
                v1 = FriendsLandingHeaderBarPresentational
                v2 = {title = titleText}
                local renderLeft_2 = u6.renderLeft or a1.renderLeft(navigation)
                v2.renderLeft = renderLeft_2
                v2.renderCenter = u6.renderCenter
                v2.renderRight = u6.renderRight

                return createElement_2(v1, v2)
            end

            local createElement = Roact.createElement
            v1 = FriendsLandingHeaderBarPresentational
            v2 = {title = titleText}
            local renderLeft = u6.renderLeft or a1.renderLeft(navigation)
            v2.renderLeft = renderLeft
            v2.renderCenter = u6.renderCenter
            v2.renderRight = u6.renderRight
            v2.isSecondary = u6.useSecondaryHeader

            return createElement(v1, v2)
        end)
    end)
end

return v1