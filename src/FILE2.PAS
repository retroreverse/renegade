{ File copying and relocation. }
{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}

unit file2;

interface

uses crt, dos, overlay, common;

procedure copyfile(var ok,nospace:boolean; showprog:boolean;
                   srcname,destname:astr);
procedure movefile(var ok,nospace:boolean; showprog:boolean;
                   srcname,destname:astr);

implementation

{ Copy the selected file. }
procedure copyfile(var ok,nospace:boolean; showprog:boolean;
                   srcname,destname:astr);
var buffer:array[1..8192] of byte;  { I/O buffer }
    i,filedate:longint;  { Argument to getftime }
    s:string[5];
    nrec:integer;  { Destination record }
    src,dest:file;  { Stream for srcname, Destination address }

begin
  ok:=TRUE; nospace:=FALSE;
  assign(src,srcname);
  getftime(src,filedate);
  reset(src,1);
  if (ioresult <> 0) then
    begin
      ok:=FALSE;
      exit;
    end;

  if (filesize(src) >= diskfree(ExtractDriveNumber(destname))) then
    begin
      close(src);
      nospace:=TRUE;
      ok:=FALSE;
      exit;
    end
  else begin
    assign(dest,destname);
    rewrite(dest,1);
    if (ioresult <> 0) then
      begin
        ok:=FALSE;
        exit;
      end;
      if (showprog) then
        prompt('  0%');
    i := 0;
    repeat
      blockread(src,buffer,sizeof(buffer),nrec);
      blockwrite(dest,buffer,nrec);
      inc(i, nrec);
      if (showprog) and (filesize(src) > 0) then
        begin
          str(trunc(i / filesize(src) * 100):3,s);
          prompt(^H^H^H^H + s + '%');
        end;
    until (nrec < sizeof(buffer));
    if (showprog) then nl;
    close(dest); close(src);
    setftime(dest,filedate);
  end;
  Lasterror := IOResult;
end;

{ Relocate the selected file. }
procedure movefile(var ok,nospace:boolean; showprog:boolean;
                   srcname,destname:astr);
var f:file;  { Stream for srcname }
    opath:astr;  { Original directory }
begin
  ok:=TRUE; nospace:=FALSE;
  getdir(0,opath);
  assign(f,srcname);
  rename(f,destname);

  if (ioresult = 0) then
    if (showprog) then
      print('100%')
    else
  else
    begin
      copyfile(ok,nospace,showprog,srcname,destname);
      if ((ok) and (not nospace)) then
        kill(srcname);
    end;
  chdir(opath);
end;

end.
