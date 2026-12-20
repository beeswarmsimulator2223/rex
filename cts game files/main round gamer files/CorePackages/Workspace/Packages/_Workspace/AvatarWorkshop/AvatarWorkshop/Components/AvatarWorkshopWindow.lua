-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarWorkshopWindow
-- Decompile time: 5.23 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local RoactNavigation = require(Parent.RoactNavigation)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local AvatarWorkshopPolicyProvider = require(AvatarWorkshop.Components.AvatarWorkshopPolicyProvider)
local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local WorkshopNavigator = require(AvatarWorkshop.Navigation.Navigators.WorkshopNavigator)
local RespawnDialogContainer = require(AvatarWorkshop.Components.Modals.RespawnDialogContainer)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local respawnAvatar = require(AvatarWorkshop.Utils.respawnAvatar)
local u55 = RoactNavigation.createAppContainer(WorkshopNavigator)

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), useSignalState (val), getAvatarStateStore (val), getUiStateStore (val), React (val)
    -- upvalues: respawnAvatar (val), AvatarWorkshopPolicyProvider (val), WorkshopWindowContext (val), u55 (val)
    -- upvalues: RespawnDialogContainer (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = useSignalState(getAvatarStateStore)
    local v2 = useSignalState(getUiStateStore)
    local v3 = useSignalState(v2.getIsRespawnDialogOpen)
    local v4 = {u5}

    React.useEffect(
        function() -- Line: 37; upvalues: u5 (val)
            u5.loadCurrentAvatar()
        end,
        v4
    )

    local setIsRespawnDialogOpen = v2.setIsRespawnDialogOpen
    local v5 = {setIsRespawnDialogOpen}

    React.useEffect(
        function() -- Line: 43; upvalues: setIsRespawnDialogOpen (val)
            return function() -- Line: 44; upvalues: setIsRespawnDialogOpen (upval)
                setIsRespawnDialogOpen(false)
            end
        end,
        v5
    )

    local getRespawnBehaviour = a1.getRespawnBehaviour
    local respawnBehaviorChangedEvent = a1.respawnBehaviorChangedEvent
    local u30, u31 = React.useState(function() -- Line: 51; upvalues: getRespawnBehaviour (val)
        if getRespawnBehaviour == nil then
            return false
        end

        return (getRespawnBehaviour())
    end)
    local v6 = {respawnBehaviorChangedEvent, getRespawnBehaviour}

    React.useEffect(
        function() -- Line: 59; upvalues: respawnBehaviorChangedEvent (val), u31 (val), getRespawnBehaviour (val)
            local u7 = if not respawnBehaviorChangedEvent then
                nil
            else
                respawnBehaviorChangedEvent.Event:Connect(u31)

            if getRespawnBehaviour then
                u31((getRespawnBehaviour()))
            end

            return function() -- Line: 69; upvalues: u7 (val)
                if u7 then
                    u7:Disconnect()
                end
            end
        end,
        v6
    )

    return React.createElement(
        "Frame",
        {
            Active = true,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = v1.Color.Surface.Surface_100.Color3,
            BackgroundTransparency = v1.Color.Surface.Surface_100.Transparency,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
            Navigation = React.createElement(
                AvatarWorkshopPolicyProvider,
                nil,
                React.createElement(
                    WorkshopWindowContext.Provider,
                    {
                        value = React.useMemo(
                            function()
                                -- Line: 76
                                -- upvalues: a1 (val), u30 (val), getRespawnBehaviour (val), respawnAvatar (upval)
                                return {
                                    verticalLayout = a1.verticalLayout,
                                    onClose = a1.onClose,
                                    respawnEnabled = u30,
                                    respawn = function()
                                        -- Line: 81
                                        -- upvalues: getRespawnBehaviour (upval), respawnAvatar (upval)
                                        if getRespawnBehaviour then
                                            respawnAvatar(getRespawnBehaviour)
                                        end
                                    end,
                                }
                            end,
                            {a1.verticalLayout, a1.onClose, u30, getRespawnBehaviour}
                        ),
                    },
                    {
                        Navigator = React.createElement(u55),
                        RespawnDialog = if not v3 then nil else React.createElement(RespawnDialogContainer),
                    }
                )
            ),
        }
    )
end