-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceClickout.InExperienceClickout.starterScript
-- Decompile time: 5.07 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WebViewService = game:GetService("WebViewService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local Loggers = require(Parent_2.Loggers)
local ClickoutTelemetry = require(Parent.ClickoutTelemetry)
local flaggedMutedError = Loggers.flaggedMutedError
local u35 = game:DefineFastFlag("LuaAppIsClickoutEnabledUniverse", false)
local u41 = game:DefineFastFlag("InExperienceClickoutAvoidInfiniteYield", false)
local GetFFlagEnableUnifiedWebViews = (require(Parent_2.SharedFlags)).GetFFlagEnableUnifiedWebViews

return function()
    -- Line: 20
    -- upvalues: u35 (val), u41 (val), ReplicatedStorage (val), flaggedMutedError (val), HttpService (val)
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), WebViewService (val), ClickoutTelemetry (val)
    -- upvalues: BrowserService (val)
    if not u35 then
        return
    end

    if u41 then
        while not ReplicatedStorage:FindFirstChild("AdClickoutEvent") do
            ReplicatedStorage.ChildAdded:Wait()
        end
    end

    ;(ReplicatedStorage:WaitForChild("AdClickoutEvent")).Event:Connect(function(a1)
        -- Line: 36
        -- upvalues: flaggedMutedError (upval), HttpService (upval), GetFFlagEnableUnifiedWebViews (upval)
        -- upvalues: WebViewService (upval), ClickoutTelemetry (upval), BrowserService (upval)
        -- types: a1: string
        if string.find(a1, "[<>]") then
            flaggedMutedError("InExperienceClickout_InvalidURL", (("AdClickoutEvent received invalid URL: %*"):format(a1)))
            return
        end

        if not string.match(a1, "^https://") then
            flaggedMutedError("InExperienceClickout_InvalidURL", (("AdClickoutEvent received URL with invalid scheme: %*"):format(a1)))
            return
        end

        if #a1 == 0 then
            flaggedMutedError("InExperienceClickout_InvalidURL", "AdClickoutEvent received empty URL.")
            return
        end

        if #a1 > 512 then
            flaggedMutedError("InExperienceClickout_InvalidURL", (("AdClickoutEvent received URL exceeding max length: %*"):format(a1)))
            return
        end

        local u44 = HttpService:GenerateGUID(false)
        local u45 = nil
        u45 = if not GetFFlagEnableUnifiedWebViews() then
            (BrowserService.BrowserWindowClosed:Connect(function()
                -- Line: 78
                -- upvalues: ClickoutTelemetry (upval), u44 (val), a1 (val), u45 (ref)
                ClickoutTelemetry.logWebviewToggled(false, u44, a1)

                if u45 then
                    u45:Disconnect()

                    u45 = nil
                end
            end))
        else
            (WebViewService.OnWindowClosed:Connect(function()
                -- Line: 69
                -- upvalues: ClickoutTelemetry (upval), u44 (val), a1 (val), WebViewService (upval), u45 (ref)
                ClickoutTelemetry.logWebviewToggled(false, u44, a1)
                WebViewService:CloseWindow()

                if u45 then
                    u45:Disconnect()

                    u45 = nil
                end
            end))

        ClickoutTelemetry.logWebviewToggled(true, u44, a1)

        if GetFFlagEnableUnifiedWebViews() then
            WebViewService:OpenWindow(a1, nil, true, nil, nil, true)
            return
        end

        local success, err = pcall(function() -- Line: 99; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONEncode({
                command = "open",
                visible = true,
                isGenericWebview = true,
                showDomainAsTitle = true,
                url = a1,
            })
        end)

        if not success then
            flaggedMutedError("InExperienceClickout_JSONEncodeFailed", (("AdClickoutEvent failed to JSON encode command for URL: %*"):format(a1)))
            return
        end

        BrowserService:SendCommand(err)
    end)
end