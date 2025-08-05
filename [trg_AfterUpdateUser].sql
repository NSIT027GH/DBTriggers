USE [EMS]
GO

/****** Object:  Trigger [dbo].[trg_AfterUpdateUser]    Script Date: 05-08-2025 14:22:53 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE TRIGGER [dbo].[trg_AfterUpdateUser]
ON [EMS].[dbo].[User]
AFTER UPDATE
AS
BEGIN
    INSERT INTO dbo.UserUpdateAuditLog (UserID, OldName, NewName, ActionType, TimeStamp)
    SELECT D.UserID, D.NickName, I.NickName, 'Update',  GETDATE()
    FROM INSERTED I
    JOIN DELETED D ON I.UserID = D.UserID;
END;
GO

ALTER TABLE [dbo].[User] ENABLE TRIGGER [trg_AfterUpdateUser]
GO

