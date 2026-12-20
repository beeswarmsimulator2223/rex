-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.OpenUIConnector
-- Decompile time: 4.90 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent

if require(Parent.Flags.FFlagTopBarDeprecateMoreMenuRodux) then
    return nil
end

local SetBackpackOpen = require(Parent.Actions.SetBackpackOpen)
local SetEmotesOpen = require(Parent.Actions.SetEmotesOpen)
local SetLeaderboardOpen = require(Parent.Actions.SetLeaderboardOpen)
local SetEmotesEnabled = require(Parent.Actions.SetEmotesEnabled)
local EventConnection = require(Parent.Parent.Common.EventConnection)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local BackpackScript = if FFlagEnableNewBackpack then
    nil
else
    require(RobloxGui.Modules.BackpackScript)
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local EmotesMenuMaster = require(RobloxGui.Modules.EmotesMenu.EmotesMenuMaster)
local PlayerListManager = require(RobloxGui.Modules.PlayerList.PlayerListManager)
local v1 = Roact.PureComponent:extend("OpenUIConnector")
v1.validateProps = t.strictInterface({
    setBackpackOpen = t.callback,
    setEmotesOpen = t.callback,
    setLeaderboardOpen = t.callback,
    setEmotesEnabled = t.callback,
})

function v1.didMount(a1)
    -- Line: 42
    -- upvalues: PlayerListManager (val), FFlagEnableNewBackpack (val), Features (val), BackpackScript (val)
    -- upvalues: EmotesMenuMaster (val)
    a1.props.setLeaderboardOpen(PlayerListManager:GetSetVisible())

    if not FFlagEnableNewBackpack then
        a1.props.setBackpackOpen(BackpackScript.IsOpen)
    else
        a1.props.setBackpackOpen(Features.getVisibility(Features.FeatureName.Backpack))

        a1.disposeBackpackListener = Features.onVisibilityChanged(
            Features.FeatureName.Backpack,
            function(a1_2) -- Line: 47; upvalues: a1 (val)
                a1.props.setBackpackOpen(a1_2)
            end
        )
    end

    a1.props.setEmotesOpen(EmotesMenuMaster:isOpen())
    a1.props.setEmotesEnabled(EmotesMenuMaster.MenuIsVisible)
end

function v1.willUnmount(a1) -- Line: 57
    if a1.disposeBackpackListener then
        a1.disposeBackpackListener()

        a1.disposeBackpackListener = nil
    end
end

function v1.render(a1)
    -- Line: 64
    -- upvalues: PlayerListManager (val), Roact (val), EventConnection (val), FFlagEnableNewBackpack (val)
    -- upvalues: BackpackScript (val), EmotesMenuMaster (val)
    return Roact.createFragment({
        LeaderboardOpenChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = (PlayerListManager:GetSetVisibleChangedEvent()).Event,
                callback = function(a1_2) -- Line: 70; upvalues: a1 (val)
                    a1.props.setLeaderboardOpen(a1_2)
                end,
            }
        ),
        BackpackOpenChangedConnection = if FFlagEnableNewBackpack then
            nil
        else
            Roact.createElement(
                EventConnection,
                {
                    event = BackpackScript.StateChanged.Event,
                    callback = function(a1_2) -- Line: 77; upvalues: a1 (val)
                        a1.props.setBackpackOpen(a1_2)
                    end,
                }
            ),
        EmotesOpenChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = EmotesMenuMaster.EmotesMenuToggled.Event,
                callback = function(a1_2) -- Line: 84; upvalues: a1 (val)
                    a1.props.setEmotesOpen(a1_2)
                end,
            }
        ),
        EmotesEnabledChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = EmotesMenuMaster.MenuVisibilityChanged.Event,
                callback = function(a1_2) -- Line: 91; upvalues: a1 (val)
                    a1.props.setEmotesEnabled(a1_2)
                end,
            }
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1)
        -- Line: 98
        -- upvalues: SetBackpackOpen (val), SetEmotesOpen (val), SetLeaderboardOpen (val), SetEmotesEnabled (val)
        return {
            setBackpackOpen = function(a1_2) -- Line: 100; upvalues: a1 (val), SetBackpackOpen (upval)
                return a1(SetBackpackOpen(a1_2))
            end,
            setEmotesOpen = function(a1_2) -- Line: 104; upvalues: a1 (val), SetEmotesOpen (upval)
                return a1(SetEmotesOpen(a1_2))
            end,
            setLeaderboardOpen = function(a1_2) -- Line: 108; upvalues: a1 (val), SetLeaderboardOpen (upval)
                return a1(SetLeaderboardOpen(a1_2))
            end,
            setEmotesEnabled = function(a1_2) -- Line: 112; upvalues: a1 (val), SetEmotesEnabled (upval)
                return a1(SetEmotesEnabled(a1_2))
            end,
        }
    end
)(v1)