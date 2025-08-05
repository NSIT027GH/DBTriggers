USE [EMS]
GO

/****** Object:  Trigger [dbo].[audit_user_insert]    Script Date: 05-08-2025 14:22:02 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

Create TRIGGER [dbo].[audit_user_insert]
ON [EMS].[dbo].[User]
AFTER INSERT
AS 
BEGIN

	INSERT INTO [dbo].[UserAudit]
    ( UserID, Firstname, Lastname, Email, MobileNo, CreateDate, UpdatedDate, Action, ChangedBy, TimeStamp)
    SELECT
      i.UserID,
      i.Firstname,
      i.Lastname,
      i.Email,
      i.MobileNo,
      i.CreateDate,
      i.UpdatedDate,
      'INSERT',
      SUSER_SNAME(),
      GETDATE()
    FROM INSERTED AS i; 

End;
GO

ALTER TABLE [dbo].[User] ENABLE TRIGGER [audit_user_insert]
GO

