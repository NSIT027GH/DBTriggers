USE [EMS]
GO

/****** Object:  Trigger [dbo].[trg_PreventVIPDelete]    Script Date: 05-08-2025 14:23:06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER [dbo].[trg_PreventVIPDelete]
ON [dbo].[User]
INSTEAD OF DELETE
AS
BEGIN
    --IF EXISTS (SELECT 1 FROM DELETED WHERE IsVIP = 1)
    --BEGIN
        --RAISERROR ('Cannot delete VIP User.', 16, 1);
        --RETURN;
    --END

    -- DELETE FROM [dbo].[User] WHERE UserID IN (SELECT UserID FROM DELETED);

    SET NOCOUNT ON;

    -- 1. Soft delete VIP users
    UPDATE U
    SET U.Status = 0
    FROM dbo.[User] AS U
    INNER JOIN deleted AS D ON U.UserID = D.UserID
    WHERE D.IsVIP = 1;

    -- 2. Delete non-VIP users (manually)
    DELETE FROM dbo.[User]
    WHERE UserID IN (
        SELECT D.UserID FROM deleted D WHERE D.IsVIP = 0
    );

    -- 3. Log soft-deleted VIPs
    INSERT INTO dbo.UserInsertAuditLog (UserId, Firstname, ActionType, TimeStamp)
    SELECT D.UserID, D.Firstname, 'SOFT_DELETE', GETDATE()
    FROM deleted AS D
    WHERE D.IsVIP = 1;

END;
GO

ALTER TABLE [dbo].[User] ENABLE TRIGGER [trg_PreventVIPDelete]
GO

