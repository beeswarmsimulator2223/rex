-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreButton
-- Decompile time: 3.59 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Cryo = require(Parent.Cryo)
local useDesignTokens = require(Parent.Style).useDesignTokens
local u30 = Roact.PureComponent:extend("ShowMoreButton")

local function v1() -- Line: 18
end

u30.defaultProps = {layoutOrder = 1, buttonHeight = 48, onSizeChange = v1, onActivated = v1}
u30.MAX_WIDTH = 640

function u30.init(a1) -- Line: 30; upvalues: u30 (val)
    a1.state = {width = 100}
    a1.localization = {showMore = "Feature.Friends.Action.ShowMore"}

    function a1.onChangeSize(a1_2) -- Line: 39; upvalues: a1 (val), u30 (upval)
        a1:setState({
            width = math.min(a1.props.maxWidth or u30.MAX_WIDTH, a1_2.AbsoluteSize.X),
        })

        a1.props.onSizeChange(a1_2)
    end
end

function u30.render(a1) -- Line: 49; upvalues: withLocalization (val), Roact (val), Button (val), ButtonType (val)
    return withLocalization(a1.localization)(function(a1_2)
        -- Line: 50
        -- upvalues: a1 (val), Roact (upval), Button (upval), ButtonType (upval)
        local buttonHeight = a1.props.buttonHeight
        local v1 = UDim2.new(0, a1.state.width, 0, buttonHeight)
        local createFragment = Roact.createFragment
        local v2 = {}
        local createElement = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            Size = UDim2.new(1, 0, 0, buttonHeight + 48),
        }
        v3[Roact.Change.AbsoluteSize] = a1.onChangeSize
        v2.showMoreContainer = createElement(
            "Frame",
            v3,
            {
                layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                showMore = Roact.createElement(
                    Button,
                    {
                        buttonType = ButtonType.Secondary,
                        onActivated = a1.props.onActivated,
                        size = v1,
                        text = a1_2.showMore,
                    }
                ),
            }
        )

        return createFragment(v2)
    end)
end

return function(a1) -- Line: 78; upvalues: useDesignTokens (val), Roact (val), u30 (val), Cryo (val)
    local v1 = useDesignTokens()
    return Roact.createElement(
        u30,
        Cryo.Dictionary.join(
            {
                maxWidth = v1.LuaApps.FriendsLanding.ShowMore.ButtonWidth,
                buttonHeight = v1.LuaApps.FriendsLanding.ShowMore.ButtonHeight,
            },
            a1
        )
    )
end