-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings["Settings.storybook"]
-- Decompile time: 1.06 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)

UIBlox.init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
Roact.setGlobalConfig({elementTracing = true, propValidation = true})

local u26 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    roact = Roact,
    mapStory = function(a1) -- Line: 31; upvalues: Roact (val), AppStyleProvider (val), u26 (val)
        return function(a1_2) -- Line: 32; upvalues: Roact (upval), AppStyleProvider (upval), u26 (upval), a1 (val)
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u26[a1_2.theme] or u26.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = Roact.createElement(a1, a1_2)}
            )
        end
    end,
}