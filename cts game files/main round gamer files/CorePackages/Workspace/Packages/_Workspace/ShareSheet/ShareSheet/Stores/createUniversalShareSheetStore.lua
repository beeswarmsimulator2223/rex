-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Stores.createUniversalShareSheetStore
-- Decompile time: 3.34 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Signals = require(Parent.Signals)
local RecipientSource = require(ShareSheet.Recipients.RecipientSource)
local ShareSheetTelemetry = require(ShareSheet.telemetry.ShareSheetTelemetry)

return function() -- Line: 38; upvalues: Signals (val), ShareSheetTelemetry (val), RecipientSource (val)
    local v1, u4 = Signals.createSignal(false)
    local u8, u9 = Signals.createSignal(nil)

    local function hide(a1) -- Line: 43; upvalues: u4 (val), u8 (val), u9 (val), ShareSheetTelemetry (upval)
        u4(false)

        local v1 = u8(false)

        if v1 == nil then
            return
        end

        u9(nil)

        ShareSheetTelemetry.logLifecycle({
            context = v1.context,
            telemetryId = v1.telemetryId or "",
            lifecycleType = ShareSheetTelemetry.LifecycleType.Close,
            closeReason = a1 or ShareSheetTelemetry.CloseReason.Programmatic,
            recipientSource = v1.recipientSource,
        })

        if v1.onHidden then
            v1.onHidden()
        end
    end

    return {
        getIsPeoplePickerDisplayed = v1,
        getRequest = u8,
        setIsPeoplePickerDisplayed = u4,
        show = function(a1)
            -- Line: 63
            -- upvalues: RecipientSource (upval), hide (val), ShareSheetTelemetry (upval), u9 (val)
            -- types: a1: table
            if a1.recipientSource ~= nil
                and not RecipientSource.isValidRecipientSource(a1.recipientSource) then
                error((("Invalid recipient source %*"):format(a1.recipientSource)))
            end

            hide(ShareSheetTelemetry.CloseReason.Replaced)
            u9(table.clone(a1))

            ShareSheetTelemetry.logLifecycle({
                context = a1.context,
                telemetryId = a1.telemetryId or "",
                lifecycleType = ShareSheetTelemetry.LifecycleType.Open,
                recipientSource = a1.recipientSource,
            })

            if a1.onShown then
                a1.onShown()
            end
        end,
        hide = hide,
    }
end