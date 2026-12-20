-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.CoreGuiConnector
-- Decompile time: 3.57 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local StarterGui = game:GetService("StarterGui")
local Modules = RobloxGui.Modules
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent
local UpdateCoreGuiEnabled = require(Parent.Actions.UpdateCoreGuiEnabled)
local EventConnection = require(Parent.Parent.Common.EventConnection)
local FFlagMountCoreGuiBackpack = require(Modules.Flags.FFlagMountCoreGuiBackpack)

if require(Parent.Flags.FFlagTopBarDeprecateCoreGuiRodux) then
    return nil
end

local FFlagTopBarSignalizeHealthBar = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeHealthBar
local v1 = Roact.PureComponent:extend("CoreGuiConnector")
v1.validateProps = t.strictInterface({updateCoreGuiEnabled = t.callback})

function v1.didMount(a1)
    -- Line: 37
    -- upvalues: FFlagMountCoreGuiBackpack (val), FFlagTopBarSignalizeHealthBar (val), StarterGui (val)
    local v1 = a1

    for i, v in ipairs((Enum.CoreGuiType:GetEnumItems())) do
        if not FFlagMountCoreGuiBackpack or v ~= Enum.CoreGuiType.Backpack then
            if not FFlagTopBarSignalizeHealthBar then
                if v ~= Enum.CoreGuiType.All then
                    v1.props.updateCoreGuiEnabled(v, StarterGui:GetCoreGuiEnabled(v))
                end
            elseif v ~= Enum.CoreGuiType.Health and v ~= Enum.CoreGuiType.All then
                v1.props.updateCoreGuiEnabled(v, StarterGui:GetCoreGuiEnabled(v))
            end
        end
    end
end

function v1.render(a1)
    -- Line: 50
    -- upvalues: Roact (val), EventConnection (val), StarterGui (val), FFlagMountCoreGuiBackpack (val)
    return Roact.createFragment({
        CoreGuiChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = StarterGui.CoreGuiChangedSignal,
                callback = function(a1_2, a2) -- Line: 54; upvalues: FFlagMountCoreGuiBackpack (upval), a1 (val)
                    if not FFlagMountCoreGuiBackpack then
                        a1.props.updateCoreGuiEnabled(a1_2, a2)
                        return
                    end

                    if a1_2 == Enum.CoreGuiType.Backpack then
                        return
                    end

                    a1.props.updateCoreGuiEnabled(a1_2, a2)
                end,
            }
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 68; upvalues: UpdateCoreGuiEnabled (val)
        return {
            updateCoreGuiEnabled = function(a1_2, a2) -- Line: 70; upvalues: a1 (val), UpdateCoreGuiEnabled (upval)
                return a1(UpdateCoreGuiEnabled(a1_2, a2))
            end,
        }
    end
)(v1)