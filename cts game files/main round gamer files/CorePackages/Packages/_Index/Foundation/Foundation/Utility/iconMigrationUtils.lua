-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.iconMigrationUtils
-- Decompile time: 1.08 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = script.Parent
local Parent_2 = Foundation.Parent
local uiblox = require(Parent_2.BuilderIcons).Migration.uiblox
local isBuilderIcon = require(Parent.isBuilderIcon)

return {
    isMigrated = function(a1) -- Line: 22; upvalues: uiblox (val); types: a1: string
        return uiblox[a1] ~= nil
    end,
    isBuilderOrMigratedIcon = function(a1) -- Line: 25; upvalues: isBuilderIcon (val), uiblox (val); types: a1: string
        return isBuilderIcon(a1) or uiblox[a1] ~= nil
    end,
    normalizeIconName = function(a1) -- Line: 31; upvalues: uiblox (val); types: a1: string
        if not (uiblox[a1] ~= nil) then
            return {name = a1}
        end

        local v1 = uiblox[a1]

        return {name = v1.name, variant = v1.variant}
    end,
}