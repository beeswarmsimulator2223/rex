-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CoreScriptsRhodiumTest.TestHelpers.createInstanceWithProps
-- Decompile time: 1.80 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)

return function(a1, a2, a3) -- Line: 6; upvalues: Roact (val), UIBlox (val)
    local u10 = Instance.new("ScreenGui", game:GetService("CoreGui"))
    local v1 = if a3 then
        Roact.createElement(
            "Frame",
            {Size = a3},
            {testElement = Roact.createElement(a1, a2)}
        )
    else
        Roact.createElement(a1, a2)
    local v2 = Roact.createFragment({
        styleProvider = Roact.createElement(
            UIBlox.App.Style.AppStyleProvider,
            {style = {themeName = "Dark", fontName = "Gotham"}},
            {myElement = v1}
        ),
    })
    local u50 = Roact.mount(v2, u10)

    return u10,
        function() -- Line: 32; upvalues: Roact (upval), u50 (val), u10 (val)
            Roact.unmount(u50)
            u10:Destroy()
        end
end