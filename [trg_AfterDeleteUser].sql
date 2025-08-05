USE [EMS]
GO

/****** Object:  Trigger [dbo].[trg_AfterDeleteUser]    Script Date: 05-08-2025 14:22:22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE  TRIGGER [dbo].[trg_AfterDeleteUser]
ON [dbo].[User]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    --DELETE FROM [dbo].[User] WHERE UserID IN (SELECT UserID FROM DELETED);

    -- Optionally you can add audit logging or set DeletedAt, DeletedBy here
     -- Log hard-deleted users (non-VIP only got deleted, VIPs were soft-deleted earlier)
    INSERT INTO dbo.UserInsertAuditLog (UserId, Firstname, ActionType, TimeStamp)
    SELECT D.UserID, D.Firstname, 'HARD_DELETE', GETDATE()
    FROM deleted AS D;
END;
GO

ALTER TABLE [dbo].[User] ENABLE TRIGGER [trg_AfterDeleteUser]
GO

