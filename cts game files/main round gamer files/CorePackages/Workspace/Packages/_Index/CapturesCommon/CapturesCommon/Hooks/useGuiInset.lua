-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Hooks.useGuiInset
-- Decompile time: 1.74 ms

local Parent = script.Parent.Parent.Parent
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection

local function v1() -- Line: 12; upvalues: GuiService (val)
    local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
    return {
        bottom = GuiInset_2.Y,
        left = GuiInset.X,
        right = GuiInset_2.X,
        top = GuiInset.Y,
    }
end

return function()
    -- Line: 22
    -- upvalues: React (val), GuiService (val), useEventConnection (val), UserInputService (val)
    local useState = React.useState
    local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
    local v1, u13 = useState({
        bottom = GuiInset_2.Y,
        left = GuiInset.X,
        right = GuiInset_2.X,
        top = GuiInset.Y,
    })

    local function v2() -- Line: 25; upvalues: u13 (val), GuiService (upval)
        local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
        u13({
            bottom = GuiInset_2.Y,
            left = GuiInset.X,
            right = GuiInset_2.X,
            top = GuiInset.Y,
        })
    end

    useEventConnection(GuiService.SafeZoneOffsetsChanged, v2)
    useEventConnection(UserInputService:GetPropertyChangedSignal("BottomBarSize"), v2)
    useEventConnection(UserInputService:GetPropertyChangedSignal("RightBarSize"), v2)

    return v1
end