-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation
-- Decompile time: 1.52 ms

local Parent = script.Parent
local FFlagMigrateSduiButton = (require(Parent.SharedFlags)).FFlagMigrateSduiButton
local FFlagMigrateSduiSkeleton = require(Parent.SharedFlags).FFlagMigrateSduiSkeleton

return {
    registerFoundationComponents = require(script.System.registerFoundationComponents),
    SduiButton = if not FFlagMigrateSduiButton then require(script.Components.SduiButton) else nil,
    SduiChip = require(script.Components.SduiChip),
    SduiIcon = require(script.Components.SduiIcon),
    SduiSkeleton = if not FFlagMigrateSduiSkeleton then require(script.Components.SduiSkeleton) else nil,
    ["jest.config"] = script["jest.config"],
}