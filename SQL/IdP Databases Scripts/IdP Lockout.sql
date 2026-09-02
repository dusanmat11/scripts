  --[dbo].[AspNetUsers] -> select, pogledati LockoutEnd
  
  update AspNetUsers
  set LockoutEnd = NULL
  where id = '2d12cf8f5-6608-4f7f-b416-73f767aff902'