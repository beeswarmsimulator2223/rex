-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.FriendCountLabel
-- Decompile time: 2.45 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local BuilderIcons = require(Parent.BuilderIcons)
local GetSelectedUsersStore = require(AppChat.Stores.GetSelectedUsersStore)

return React.memo(function()
    -- Line: 13
    -- upvalues: GetSelectedUsersStore (val), SignalsReact (val), Foundation (val), React (val), BuilderIcons (val)
    local v1 = GetSelectedUsersStore(false)
    return React.createElement(
        Foundation.View,
        {tag = "col auto-xy padding-y-small gap-small align-x-center"},
        {
            React.createElement(
                Foundation.Icon,
                {
                    LayoutOrder = 1,
                    style = (Foundation.Hooks.useTokens()).Color.Content.Emphasis,
                    name = BuilderIcons.Migration.uiblox["icons/actions/friend_sort/add_friends"].name,
                    variant = Foundation.Enums.IconVariant.Filled,
                    size = Foundation.Enums.IconSize.Large,
                }
            ),
            Label = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-truncate-end text-caption-large content-emphasis",
                    LayoutOrder = 2,
                    Text = React.joinBindings({
                        SignalsReact.useSignalBinding(v1.getSelectedUserIdsCount()),
                        (SignalsReact.useSignalBinding(v1.getMaxSize())),
                    }):map(function(a1) -- Line: 32
                        return (("%*/%*"):format(a1[1], a1[2]))
                    end),
                }
            ),
        }
    )
end)