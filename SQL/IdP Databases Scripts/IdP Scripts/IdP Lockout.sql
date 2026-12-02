  --[dbo].[AspNetUsers] -> select, pogledati LockoutEnd
  
  update AspNetUsers
  set LockoutEnd = NULL
  where id = 'user_id here'