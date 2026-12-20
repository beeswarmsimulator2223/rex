-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.spacedSender
-- Decompile time: 0.55 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
return require(GameInvite.utils.createSpacedSender)({
    minIntervalSeconds = (require(GameInvite.Flags.FIntGameInviteSendSpacing)) / 1000,
    now = os.clock,
    delay = task.delay,
})