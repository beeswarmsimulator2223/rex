-- Script path: game:GetService("CorePackages").Packages._Index.BuilderIcons.BuilderIcons
-- Decompile time: 0.65 ms

local Icon = require(script.Icon)
local IconVariant = require(script.IconVariant)
local Font = require(script.Font)
local Migration = require(script.Migration)
local builderIconPlatformUtils = require(script.builderIconPlatformUtils)

return {
    Icon = Icon,
    IconVariant = IconVariant,
    Font = Font,
    Migration = Migration,
    getBuilderIconForKeycode = builderIconPlatformUtils.getBuilderIconForKeycode,
    getBuilderIconForCurrentPlatform = builderIconPlatformUtils.getBuilderIconForCurrentPlatform,
}