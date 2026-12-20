-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ChannelUpdatePrompt
-- Decompile time: 6.46 ms

local RobloxGui = game:GetService("CoreGui").RobloxGui
local CorePackages = game:GetService("CorePackages")
local NotificationService = game:GetService("NotificationService")
local HttpService = game:GetService("HttpService")
local AppUpdateService = game:GetService("AppUpdateService")
local ErrorPrompt = require(RobloxGui.Modules.ErrorPrompt)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function translateOrFallback(a1, a2, a3) -- Line: 21; upvalues: RobloxTranslator (val)
    local success, err = pcall(function() -- Line: 22; upvalues: RobloxTranslator (upval), a1 (val), a3 (val)
        return RobloxTranslator:FormatByKey(a1, a3)
    end)
    return success and err or a2
end

local function performUpdate() -- Line: 28; upvalues: AppUpdateService (val)
    AppUpdateService:PerformManagedUpdate()
end

local function resolveUpdateName(a1, a2) -- Line: 32
    if a1 == "BetaProgram" then
        return a2.betaProgramName
    end

    if a1 == "BoundChannel" then
        return a2.channelName
    end

    return nil
end

return {
    init = function()
        -- Line: 43
        -- upvalues: ErrorPrompt (val), RobloxGui (val), RobloxTranslator (val), performUpdate (val)
        -- upvalues: NotificationService (val), HttpService (val), AppUpdateService (val)
        local u5 = ErrorPrompt.new(
            "Default",
            {MessageTextScaled = true, HideErrorCode = true, MenuIsOpenKey = "ChannelUpdatePrompt"}
        )
        u5:setParent(RobloxGui)

        local function showUpdatePrompt(a1, a2) -- Line: 57; upvalues: RobloxTranslator (upval), u5 (val)
            local v1
            local v2 = a2 or ""

            if a1 == "BetaProgram" then
                v1 = "An update is required for the Beta Program you are in: \"" .. v2 .. "\"."
                local u8 = {RBX_NAME = v2}
                local u9 = "InGame.ChannelUpdatePrompt.Message.BetaProgram"
                local success, err = pcall(function()
                    -- Line: 22
                    -- upvalues: RobloxTranslator (upval), u9 (val), u8 (val)
                    return RobloxTranslator:FormatByKey(u9, u8)
                end)

                u5:_open(success and err or v1)

                return
            end

            if a1 ~= "BoundChannel" then
                warn("ChannelUpdatePrompt: unknown updateType '" .. (tostring(a1)) .. "', skipping prompt")
                return
            end

            v1 = "An update is required for the channel you are bound to: \"" .. v2 .. "\"."
            local u21 = {RBX_NAME = v2}
            local u22 = "InGame.ChannelUpdatePrompt.Message.BoundChannel"
            local success_2, err_2 = pcall(function()
                -- Line: 22
                -- upvalues: RobloxTranslator (upval), u22 (val), u21 (val)
                return RobloxTranslator:FormatByKey(u22, u21)
            end)

            u5:_open(success_2 and err_2 or v1)
        end

        u5:updateButtons({
            {
                Text = "Restart Now",
                LocalizationKey = "InGame.CommonUI.Button.RestartNow",
                LayoutOrder = 1,
                Primary = true,
                Callback = performUpdate,
            },
        })

        u5:setErrorTitle("Update Required", "InGame.CommonUI.Title.UpdateRequired")

        local X = RobloxGui.AbsoluteSize.X
        local Y = RobloxGui.AbsoluteSize.Y

        ;(RobloxGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 95
            -- upvalues: RobloxGui (upval), X (ref), Y (ref), u5 (val)
            local X_2 = RobloxGui.AbsoluteSize.X
            local Y_2 = RobloxGui.AbsoluteSize.Y

            if X ~= X_2 or Y ~= Y_2 then
                u5:resizeWidthAndHeight(X_2, Y_2)
            end
        end)

        local X_2 = RobloxGui.AbsoluteSize.X
        local Y_2 = RobloxGui.AbsoluteSize.Y

        if X ~= X_2 or Y ~= Y_2 then
            u5:resizeWidthAndHeight(X_2, Y_2)
        end

        NotificationService.RobloxEventReceived:Connect(function(a1)
            -- Line: 108
            -- upvalues: HttpService (upval), showUpdatePrompt (val)
            if a1.namespace == "ChannelUpdateRequired" then
                local v1 = HttpService:JSONDecode(a1.detail)
                local updateType = v1.updateType

                showUpdatePrompt(v1.updateType, if updateType ~= "BetaProgram" then if updateType ~= "BoundChannel" then nil else v1.channelName else v1.betaProgramName)
            end
        end)

        local success, err = pcall(function() -- Line: 117; upvalues: AppUpdateService (upval)
            return AppUpdateService:GetProtocolLaunchUpdateType()
        end)
        local success_2, err_2 = pcall(function() -- Line: 120; upvalues: AppUpdateService (upval)
            return AppUpdateService:GetProtocolLaunchUpdateName()
        end)

        if success and err ~= "" then
            showUpdatePrompt(err, success_2 and err_2 or "")
        end
    end,
}