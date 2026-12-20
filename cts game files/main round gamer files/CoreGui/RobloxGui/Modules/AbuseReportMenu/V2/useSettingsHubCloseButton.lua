-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.useSettingsHubCloseButton
-- Decompile time: 1.25 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)

return function(a1, a2) -- Line: 15; upvalues: React (val), GuiService (val); types: a1: function?, a2: boolean
    local u5, u6 = React.useState(nil)
    local v1, u11 = React.useState(false)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 24; upvalues: a1 (val), u6 (val)
            local v1 = if not a1 then nil else a1()
            u6(if not v1 then nil else v1.PageTitleCloseButton)
        end,
        v2
    )

    v2 = {u5}
    React.useEffect(
        function() -- Line: 29; upvalues: u5 (val), u11 (val), GuiService (upval)
            if not u5 then
                u11(false)
                return nil
            end

            u11(GuiService.SelectedCoreObject == u5)

            local u24 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                -- Line: 35
                -- upvalues: u11 (upval), GuiService (upval), u5 (upval)
                u11(GuiService.SelectedCoreObject == u5)
            end)

            return function() -- Line: 42; upvalues: u24 (val)
                u24:Disconnect()
            end
        end,
        v2
    )

    return u5, v1
end