-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.BlurredModalPortal
-- Decompile time: 1.94 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local InGameMenu = script:FindFirstAncestor("InGameMenu")
local Constants = require(InGameMenu.Resources.Constants)
local v1 = Roact.PureComponent:extend("BlurredModalPortal")
local strictInterface = t.strictInterface
local v2 = {Enabled = t.boolean}
v2[Roact.Children] = (t.optional(t.table))
v1.validateProps = strictInterface(v2)

function v1.render(a1) -- Line: 20; upvalues: Roact (val), CoreGui (val), Constants (val)
    return Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            InGameMenuModalBlur = Roact.createElement(
                "ScreenGui",
                {
                    OnTopOfCoreBlur = true,
                    IgnoreGuiInset = true,
                    Enabled = a1.props.Enabled,
                    DisplayOrder = Constants.DisplayOrder.BlurredModalPortal,
                },
                a1.props[Roact.Children]
            ),
        }
    )
end

function v1.didUpdate(a1, a2) -- Line: 34; upvalues: VRService (val), RunService (val)
    if VRService.VREnabled then
        return
    end

    local Enabled = a2.Enabled
    local Enabled_2 = a1.props.Enabled

    if Enabled ~= Enabled_2 then
        RunService:SetRobloxGuiFocused(Enabled_2)
    end
end

return v1