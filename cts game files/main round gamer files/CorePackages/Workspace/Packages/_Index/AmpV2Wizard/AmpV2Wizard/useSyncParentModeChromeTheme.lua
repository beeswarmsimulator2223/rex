-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.useSyncParentModeChromeTheme
-- Decompile time: 3.30 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.ComponentRegistry)
require(AmpV2Wizard.Types)

local getFFlagAmpV2WizardDebugUnknownNodes = require(AmpV2Wizard.getFFlagAmpV2WizardDebugUnknownNodes)
local isParentModeThemedNode = require(AmpV2Wizard.isParentModeThemedNode)
local getParentModeChromeThemeStore = require(AmpV2Wizard.getParentModeChromeThemeStore)
local FFlagAmpV2WizardServerParentFacing = require(AmpV2Wizard.FFlagAmpV2WizardServerParentFacing)

require(AmpV2Wizard.usePresentedOverPage)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 20
    -- upvalues: getFFlagAmpV2WizardDebugUnknownNodes (val), FFlagAmpV2WizardServerParentFacing (val)
    -- upvalues: isParentModeThemedNode (val), React (val), getParentModeChromeThemeStore (val)
    -- types: a1: boolean, a2: boolean, a4: string?
    local u34 = false
    local v1 = not a1

    if v1 then
        v1 = not a2

        if v1 then
            v1 = false

            if a3 ~= nil then
                v1 = true

                if a5 == nil then
                    v1 = getFFlagAmpV2WizardDebugUnknownNodes()
                end
            end
        end
    end

    if v1 then
        local node = if a6 == nil then a3 else a6.node

        if not FFlagAmpV2WizardServerParentFacing then
            u34 = isParentModeThemedNode(node.type, a4)
        else
            local v2 = false

            if node.behavior ~= nil then
                v2 = node.behavior.parentFacing == true
            end

            u34 = v2
        end
    end

    local v3 = {u34}
    React.useLayoutEffect(
        function() -- Line: 42; upvalues: getParentModeChromeThemeStore (upval), u34 (ref)
            getParentModeChromeThemeStore(false).setIsActive(u34)
        end,
        v3
    )

    React.useLayoutEffect(
        function() -- Line: 46; upvalues: getParentModeChromeThemeStore (upval)
            return function() -- Line: 47; upvalues: getParentModeChromeThemeStore (upval)
                getParentModeChromeThemeStore(false).setIsActive(false)
            end
        end,
        {}
    )
end