-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Containers.UserLists.SocialProofVerticalUserListSheet
-- Decompile time: 6.29 ms

local Parent = script:FindFirstAncestor("SocialProof").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RoactUtils = require(Parent.RoactUtils)
local UserList = require(Parent.UserList)
local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local EntityType = UserList.Enums.EntityType
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useTokens = Foundation.Hooks.useTokens
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local Dash = require(Parent.Dash)
local u63 = {0.7}

return function()
    -- Line: 39
    -- upvalues: useDispatch (val), useNavigationProps (val), useTokens (val), React (val), Dash (val), EntityType (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val)
    -- upvalues: NavigateDown (val), Sheet (val), u63 (val), View (val), Text (val), VerticalUserList (val)
    local u1 = useDispatch()
    local u4 = useNavigationProps(function(a1, a2) -- Line: 41
        return {userIds = a2.userIds, title = a2.title}
    end)
    local v1 = useTokens()

    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            onClose = React.useCallback(
                function(a1)
                    -- Line: 80
                    -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u1 (val)
                    -- upvalues: NavigateBack (upval)
                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.back(a1)
                        return
                    end

                    u1(NavigateBack(a1))
                end,
                {u1, NavigateBack}
            ),
            snapPoints = u63,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        View,
                        {tag = "size-full auto-xy align-x-center"},
                        {
                            TitleText = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-align-x-left",
                                    RichText = true,
                                    Text = u4.title,
                                    fontStyle = v1.Typography.HeadingSmall,
                                    textStyle = v1.Color.Content.Emphasis,
                                }
                            ),
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    UserListContainer = React.createElement(
                        View,
                        {tag = "size-full auto-y"},
                        {
                            UserList = React.createElement(
                                VerticalUserList,
                                {
                                    entities = React.useMemo(
                                        function() -- Line: 53; upvalues: Dash (upval), u4 (val), EntityType (upval)
                                            return Dash.map(
                                                u4.userIds,
                                                function(a1) -- Line: 54; upvalues: EntityType (upval)
                                                    return {id = tostring(a1), type = EntityType.User}
                                                end
                                            )
                                        end,
                                        {u4.userIds}
                                    ),
                                    onRowSelected = React.useCallback(
                                        function(a1, a2)
                                            -- Line: 63
                                            -- upvalues: AppPage (upval), EntityType (upval)
                                            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                                            -- upvalues: u1 (val), NavigateBack (upval), NavigateDown (upval)
                                            -- types: a1: string
                                            local v1 = {
                                                name = AppPage.ProfilePlatform,
                                                detail = a1,
                                                extraProps = {profileType = EntityType.User},
                                            }

                                            if FFlagSignalsNavP3Dispatch then
                                                NavigationCommands.back(true)
                                                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)

                                                return
                                            end

                                            u1(NavigateBack(true))
                                            u1(NavigateDown(v1, true))
                                        end,
                                        {u1, NavigateBack, NavigateDown}
                                    ),
                                    initialRowCount = #u4.userIds,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end