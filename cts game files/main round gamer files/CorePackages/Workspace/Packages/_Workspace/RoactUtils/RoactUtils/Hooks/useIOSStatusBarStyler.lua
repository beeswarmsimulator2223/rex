-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useIOSStatusBarStyler
-- Decompile time: 5.15 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local NotificationType = require(Parent.RobloxAppEnums).NotificationType
local React = require(Parent.React)

local function u29(a1)
    -- Line: 18
    -- upvalues: UserInputService (val), GuiService (val), HttpService (val), NotificationType (val)
    -- types: a1: string
    if (UserInputService:GetPlatform()) == Enum.Platform.IOS then
        GuiService:BroadcastNotification(
            HttpService:JSONEncode({style = a1}),
            NotificationType.SET_STATUS_BAR_STYLE
        )
    end
end

return function(a1, a2) -- Line: 30; upvalues: u29 (val), React (val); types: a1: boolean, a2: function?
    local u3 = a2

    if not u3 then
        u3 = u29
    end

    local v1 = {a1}
    React.useEffect(
        function() -- Line: 33; upvalues: a1 (val), u3 (val)
            u3(if not a1 then "default" else "lightcontent")
            return function() -- Line: 36; upvalues: u3 (upval)
                u3("default")
            end
        end,
        v1
    )
end