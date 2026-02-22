

alter FUNCTION [dbo].[incript] (@mystring varchar(100))  
RETURNS varchar(200) 
WITH ENCRYPTION
AS 
BEGIN 
	declare  @y varchar(100),@x as varchar(200)  
    set @x=''  
    declare  @i int  
    set @i=1  
     while @i <= DATALENGTH(@mystring)  
     begin  
      set @y =  convert(varchar(10),Char(ASCII(SUBSTRING(@mystring, @i, 1)) + 25))  
      set @x=@x+@y  
      set @i=@i+1  
     END  
    return (@x) 
END




ALTER FUNCTION [dbo].[decript] (@mystring varchar(400))  
RETURNS  varchar(400) 
WITH ENCRYPTION
AS  
BEGIN 
	declare  @y varchar(100),@x as varchar(400)  
  
    set @x=''  
    declare  @i int  
    set @i=1  
     while @i <= DATALENGTH(@mystring)  
     begin  
      set @y =  convert(varchar(10),Char(ASCII(SUBSTRING(@mystring, @i, 1)) - 25))  
      set @x=@x+@y  
      set @i=@i+1  
     END  
    return (@x)
END