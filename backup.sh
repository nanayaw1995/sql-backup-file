DECLARE @name NVARCHAR(128);
DECLARE @file NVARCHAR(260);

DECLARE db_cursor CURSOR FOR
SELECT name FROM sys.databases
WHERE name NOT IN ('tempdb');

OPEN db_cursor;
FETCH NEXT FROM db_cursor INTO @name;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @file = 'C:\Backups\' + @name + '_FULL_' 
                + REPLACE(CONVERT(VARCHAR(19), GETDATE(), 120), ':', '-') 
                + '.bak';

    BACKUP DATABASE @name
    TO DISK = @file
    WITH INIT, STATS = 10;

    FETCH NEXT FROM db_cursor INTO @name;
END

CLOSE db_cursor;
DEALLOCATE db_cursor;

