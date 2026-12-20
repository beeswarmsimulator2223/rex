-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.getPresetIconRichText
-- Decompile time: 0.94 ms

local getPresetIconSize = require(script.Parent.getPresetIconSize)
return function(a1) -- Line: 12; upvalues: getPresetIconSize (val); types: a1: number
    return (("<font size='%*' weight='700' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>lightning-bolt</font>"):format((getPresetIconSize(a1))))
end