-- Script path: game:GetService("CoreGui").RobloxGui.Modules.LuobuWarningToast.LuobuWarningToastComponent
-- Decompile time: 3.23 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local Toast = UIBlox.App.Dialog.Toast
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ContentProvider = game:GetService("ContentProvider")
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local v1 = Roact.PureComponent:extend("LuobuWarningToastComponent")
local u51 = RobloxTranslator:FormatByKey("InGame.CommonUI.Message.LuobuGameJoinWarning")

function v1.init(a1) -- Line: 18; upvalues: Images (val), ContentProvider (val), u51 (val)
    a1.state = {isLoaded = false}
    task.spawn(function() -- Line: 23; upvalues: Images (upval), ContentProvider (upval), a1 (val)
        local Image = Images["icons/status/alert"].Image
        pcall(function() -- Line: 25; upvalues: ContentProvider (upval), Image (val)
            ContentProvider:PreloadAsync({Image})
        end)

        a1:setState({isLoaded = true})
    end)

    function a1.getToastContent() -- Line: 33; upvalues: Images (upval), u51 (upval)
        return {
            iconImage = Images["icons/status/alert"],
            iconColorStyle = {Transparency = 0, Color = Color3.new(1, 1, 1)},
            toastTitle = u51,
        }
    end
end

function v1.render(a1) -- Line: 45; upvalues: Roact (val), Toast (val), renderWithCoreScriptsStyleProvider (val)
    if not a1.state.isLoaded then
        return nil
    end

    return renderWithCoreScriptsStyleProvider({
        RobloxCaptureNotificationGui = Roact.createElement(
            "ScreenGui",
            {
                AutoLocalize = false,
                DisplayOrder = 9,
                IgnoreGuiInset = true,
                OnTopOfCoreBlur = true,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            },
            {
                Content = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    {
                        WarningToast = Roact.createElement(
                            Toast,
                            {duration = 5, show = true, toastContent = a1.getToastContent()}
                        ),
                    }
                ),
            }
        ),
    })
end

return v1