-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.CoreGuiEnabled
-- Decompile time: 2.66 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent

if require(Parent.Flags.FFlagTopBarDeprecateCoreGuiRodux) then
    return nil
end

local Actions = Parent.Actions
local UpdateCoreGuiEnabled = require(Actions.UpdateCoreGuiEnabled)
local v1 = if not (require(RobloxGui.Modules.Flags.FFlagMountCoreGuiBackpack)) then
    {
        [Enum.CoreGuiType.PlayerList] = true,
        [Enum.CoreGuiType.Health] = true,
        [Enum.CoreGuiType.Backpack] = true,
        [Enum.CoreGuiType.Chat] = true,
        [Enum.CoreGuiType.EmotesMenu] = true,
    }
else
    {
        [Enum.CoreGuiType.PlayerList] = true,
        [Enum.CoreGuiType.Health] = true,
        [Enum.CoreGuiType.Chat] = true,
        [Enum.CoreGuiType.EmotesMenu] = true,
    }
local createReducer = Rodux.createReducer
local v2 = {}

v2[UpdateCoreGuiEnabled.name] = function(a1, a2) -- Line: 41; upvalues: Cryo (val)
    if a2.coreGuiType == Enum.CoreGuiType.All then
        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = a2.enabled
        end

        return v1
    end

    local join = Cryo.Dictionary.join
    local v2 = {}
    v2[a2.coreGuiType] = a2.enabled

    return join(a1, v2)
end

return (createReducer(v1, v2))