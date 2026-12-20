-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.EnabledNotifier
-- Decompile time: 3.45 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent_3 = script.Parent.Parent.Parent

if require(Parent_3.Flags.FFlagTopBarDeprecateDisplayOptionsRodux) then
    return nil
end

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local BackpackScript = if FFlagEnableNewBackpack then
    nil
else
    require(RobloxGui.Modules.BackpackScript)
local EmotesMenuMaster = require(RobloxGui.Modules.EmotesMenu.EmotesMenuMaster)
local PlayerListManager = require(RobloxGui.Modules.PlayerList.PlayerListManager)
local v1 = Roact.PureComponent:extend("CoreGuiCEnabledNotifieronnector")
v1.validateProps = t.strictInterface({topBarEnabled = t.boolean})

function v1:notifyEnabled()
    -- Line: 29
    -- upvalues: PlayerListManager (val), ChatSelector (val), FFlagEnableNewBackpack (val), BackpackScript (val)
    -- upvalues: EmotesMenuMaster (val)
    PlayerListManager:SetTopBarEnabled(self.props.topBarEnabled)
    ChatSelector:TopbarEnabledChanged(self.props.topBarEnabled)

    if not FFlagEnableNewBackpack and BackpackScript then
        BackpackScript:TopbarEnabledChanged(self.props.topBarEnabled)
    end

    EmotesMenuMaster:setTopBarEnabled(self.props.topBarEnabled)
end

function v1.didMount(a1) -- Line: 38
    a1:notifyEnabled()
end

function v1.render(a1) -- Line: 42
    return nil
end

function v1.didUpdate(a1, a2, a3) -- Line: 46
    if a1.props.topBarEnabled ~= a2.topBarEnabled then
        a1:notifyEnabled()
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 52
        return {topBarEnabled = a1.displayOptions.topbarEnabled}
    end,
    nil
)(v1)