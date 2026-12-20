-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.configureTopBarWithNavigationOptions
-- Decompile time: 2.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local SignalsReact = require(Parent.SignalsReact)
local createChatTopBar = require(AppChat.createChatTopBar)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)

local function TopBarFromStore(a1)
    -- Line: 61
    -- upvalues: RoactNavigation (val), GetTopBarStore (val), SignalsReact (val), ArgCheck (val), Cryo (val)
    -- upvalues: createChatTopBar (val)
    local navigation = a1.navigation
    local v1 = RoactNavigation.getActiveChildNavigationOptions(navigation)
    local state = navigation.state
    local v2 = state.routes[state.index]
    local v3 = SignalsReact.useSignalState((GetTopBarStore(false).getScreenTopBar(v2.routeName)))

    ArgCheck.isType(v3, "table", "screenTopBar")

    local v4 = v3
    local params = v2.params and v2.params.conversationId
    local conversationId = v3.conversationId

    if params and conversationId and params ~= conversationId then
        v4 = Cryo.Dictionary.union(
            v3,
            {headerText = {raw = "", shouldLocalize = false}}
        )
    end

    return createChatTopBar(
        Cryo.Dictionary.join(
            v4,
            v1,
            {navigation = navigation}
        )
    )
end

return function(a1) -- Line: 92; upvalues: Roact (val), TopBarFromStore (val)
    return Roact.createElement(
        TopBarFromStore,
        {navigation = a1}
    )
end