-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsInitializer.CoreScriptsInitializer.UIBloxInGameConfig
-- Decompile time: 0.65 ms

local Parent = script.Parent.Parent
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = SharedFlags.UIBlox

return {
    useFoundationButton = true,
    didMountUpdateFullPageModal = true,
    enableTooltipV2HoverControllerReRenderFix = UIBlox.GetFFlagUIBloxEnableTooltipV2HoverControllerReRenderFix(),
    enableTooltipV2BodyFontFix = UIBlox.GetFFlagUIBloxEnableTooltipV2BodyFontFix(),
    enableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport(),
    useFoundationToastButtonSizing = UIBlox.FFlagUIBloxToastFoundationButtonSizing,
    useTokenizedShortcutBar = SharedFlags.FFlagEnableConsoleExpControls,
    disableTokenScaling = UIBlox.FFlagUIBloxDisableTokenScaling,
    shareDerivedStyleTokens = UIBlox.FFlagUIBloxShareDerivedStyleTokens,
}