-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.AddFriendsIcon.AddFriendsIcon
-- Decompile time: 3.37 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local TextKeys = require(FriendsLanding.Common.TextKeys)
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local Badge = UIBlox.App.Indicator.Badge
local Tooltip = UIBlox.App.Dialog.Tooltip
local Dash = dependencies.Dash
local useState = React.useState
local useLocalization = dependencies.Hooks.useLocalization
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local u33 = {layoutOrder = 0, friendRequestCount = 0, showTooltip = false, onActivated = Dash.noop}

return function(a1)
    -- Line: 34
    -- upvalues: Dash (val), u33 (val), useState (val), getDeepValue (val), useLocalization (val), TextKeys (val)
    -- upvalues: React (val), IconButton (val), Images (val), Badge (val), Tooltip (val)
    -- types: a1: table
    local v1 = Dash.join(u33, a1)
    local v2, u9 = useState(240)
    local v3 = useLocalization({tooltipMessage = TextKeys.NO_FRIENDS_TOOLTIP})
    local createElement = React.createElement
    local v4 = {
        size = UDim2.fromOffset(0, 0),
        icon = Images["icons/actions/friends/friendAdd"],
        position = v1.position,
        anchorPoint = Vector2.new(1, 0.5),
        layoutOrder = v1.layoutOrder,
        onActivated = v1.onActivated,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1}

    v6[React.Change.AbsoluteSize] = function(a1) -- Line: 38; upvalues: u9 (val), getDeepValue (upval)
        if a1 and a1:FindFirstChild("CallToActionTooltip", true) then
            u9(getDeepValue(a1, "CallToActionTooltip.TooltipContainer.AbsoluteSize.X") or 240)
        end
    end

    local v7 = {}
    local v8 = false

    if 0 < v1.friendRequestCount then
        v8 = React.createElement(
            Badge,
            {
                position = UDim2.new(0.5, 0, 0.5, 0),
                anchorPoint = Vector2.new(0, 1),
                value = v1.friendRequestCount,
            }
        )
    end

    v7.FriendRequestsBadge = v8
    local showTooltip = v1.showTooltip
        and React.createElement(
            Tooltip,
            {
                forceClickTriggerPoint = true,
                isDirectChild = true,
                position = UDim2.new(0, 42.5 - v2, 0, 36),
                triggerPosition = Vector2.new(0, 0),
                triggerSize = Vector2.new(36, 0),
                bodyText = v3.tooltipMessage,
            }
        )
    v7.CallToActionTooltip = showTooltip
    v5.ImagesContainer = createElement_2("Frame", v6, v7)

    return createElement(IconButton, v4, v5)
end