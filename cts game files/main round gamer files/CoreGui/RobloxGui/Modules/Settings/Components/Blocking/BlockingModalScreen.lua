-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Blocking.BlockingModalScreen
-- Decompile time: 2.61 ms

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local t = require(CorePackages.Packages.t)
local Roact = require(CorePackages.Packages.Roact)
local Foundation = require(CorePackages.Packages.Foundation)
local BlockingModalContainer = require(script.Parent.BlockingModalContainer)
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useOverlay = Foundation.Hooks.useOverlay
local u49 = Roact.PureComponent:extend("BlockingModalScreen")
u49.validateProps = t.interface({
    closeModal = t.callback,
    player = t.interface({DisplayName = t.string, Name = t.string, UserId = t.number}),
    translator = t.optional(t.table),
    source = t.optional(t.string),
    onBlockingSuccess = t.optional(t.callback),
    overlay = t.optional(t.instanceIsA("GuiBase2d")),
})

function u49.render(a1)
    -- Line: 33
    -- upvalues: Roact (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), BlockingModalContainer (val)
    -- upvalues: CoreGui (val), renderWithCoreScriptsStyleProvider (val)
    local overlay = a1.props.overlay
    local v1 = Roact.createElement(
        FocusRoot,
        {
            isIsolated = true,
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        },
        {
            BlockingModalContainerWrapper = Roact.createElement(BlockingModalContainer, a1.props),
        }
    )

    return renderWithCoreScriptsStyleProvider(
        if overlay == nil then
            {
                Roact.createElement(
                    Roact.Portal,
                    {target = CoreGui},
                    {
                        BlockingModalScreen = Roact.createElement(
                            "ScreenGui",
                            {IgnoreGuiInset = true, AutoLocalize = false, DisplayOrder = 6},
                            {BlockingModalContainer = v1}
                        ),
                    }
                ),
            }
        else
            {
                Roact.createElement(
                    Roact.Portal,
                    {target = overlay},
                    {BlockingModalScreen = v1}
                ),
            }
    )
end

return function(a1) -- Line: 72; upvalues: useOverlay (val), Roact (val), u49 (val)
    local v1 = useOverlay()
    local v2 = table.clone(a1)
    v2.overlay = v1

    return Roact.createElement(u49, v2)
end