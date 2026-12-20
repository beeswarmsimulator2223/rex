-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CoreScriptsRhodiumTest.Helpers.withServices
-- Decompile time: 2.96 ms

local dumpInstanceTree
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local ColorMode = (require(CorePackages.Packages.Foundation)).Enums.ColorMode

function dumpInstanceTree(a1, a2) -- Line: 17; upvalues: dumpInstanceTree (val)
    local v1 = a2 or ""

    if a1 == nil then
        print(v1 .. "[nil Instance]")
        return
    end

    print(v1 .. a1.Name)

    v1 = v1 .. "  "

    for i, v in ipairs(a1:GetChildren()) do
        dumpInstanceTree(v, v1)
    end
end

return function(a1, a2, a3, a4, a5)
    -- Line: 44
    -- upvalues: Rodux (val), Roact (val), RoactRodux (val), AppStyleProvider (val), ColorMode (val), Constants (val)
    -- upvalues: HttpService (val), CoreGui (val), dumpInstanceTree (val)
    local v1 = Roact.createElement(
        RoactRodux.StoreProvider,
        {
            store = Rodux.Store.new(
                a3,
                a4 or {},
                {Rodux.thunkMiddleware}
            ),
        },
        {
            AppStyleProvider = Roact.createElement(
                AppStyleProvider,
                {
                    style = {
                        themeName = ColorMode.Dark,
                        fontName = Constants.FontName.Gotham,
                    },
                },
                {
                    Folder = Roact.createElement(
                        "Folder",
                        {},
                        {
                            Root = Roact.createElement(
                                a2,
                                a5 or {}
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local v2 = tostring(a2)
    local v3 = Roact.createElement(
        "ScreenGui",
        {ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
        {[v2] = v1}
    )
    local v4 = "Test-" .. HttpService:GenerateGUID(false)
    local v5 = Roact.mount(v3, CoreGui, v4)
    local u85 = ("game.CoreGui.%s.*[ClassName=Folder].*"):format(v4)
    local success, err = pcall(function() -- Line: 77; upvalues: a1 (val), u85 (val)
        a1(u85)
    end)

    if not success then
        print("Test instance tree:\n")
        dumpInstanceTree(CoreGui:FindFirstChild(v4))
        print()
    end

    Roact.unmount(v5)

    if not success then
        error(err)
    end
end