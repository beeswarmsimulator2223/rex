-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.withFoundationOrUIBloxStyle
-- Decompile time: 1.56 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local withStyle = require(Parent.UIBlox).Style.withStyle
local FFlagCoreUiMigrateUIBloxToFoundation = (require(Parent.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation

local function FoundationStyleAdapter(a1) -- Line: 15; upvalues: useTokens (val), usePreferences (val)
    return a1.renderContent((a1.tokenMapper(useTokens(), (usePreferences()))))
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Roact (val), FoundationStyleAdapter (val), withStyle (val)
    if FFlagCoreUiMigrateUIBloxToFoundation then
        return Roact.createElement(
            FoundationStyleAdapter,
            {tokenMapper = a1, renderContent = a2}
        )
    end

    return withStyle(function(a1) -- Line: 29; upvalues: a2 (val)
        return a2(a1)
    end)
end