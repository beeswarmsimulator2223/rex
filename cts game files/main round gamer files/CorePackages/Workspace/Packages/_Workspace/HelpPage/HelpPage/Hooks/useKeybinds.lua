-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Hooks.useKeybinds
-- Decompile time: 2.32 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)

require(Parent_2.Configs.ConfigTypes)

local KeybindContext = require(Parent_2.Context.KeybindContext)
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)
local useAbilities = if not FFlagHelpPageCCL then nil else require(script.Parent.useAbilities)

return function() -- Line: 16; upvalues: React (val), KeybindContext (val), FFlagHelpPageCCL (val), useAbilities (val)
    local v1 = React.useContext(KeybindContext)
    local v2 = if not FFlagHelpPageCCL then nil else useAbilities()

    if v2 ~= nil and v1.controls ~= nil then
        local v3 = {}

        for i, j in v1.controls do
            if i ~= "Jump" then
                v3[i] = j
            end
        end

        for k, n in v2 do
            v3[k] = n
        end

        return {abilitiesAvailable = true, groups = v1.groups, controls = v3}
    end

    return v1
end