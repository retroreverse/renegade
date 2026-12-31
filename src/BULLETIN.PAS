{ Bulletins, caller lists and new files. }
{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}

{ Bulletin related functions }

unit Bulletin;

interface

uses crt, dos, overlay, common;

function newfiles(spec:astr; var whichones:astr):boolean;
procedure bulletins(par:astr);
procedure abbs(fn:astr);
procedure ulist(x:astr);
procedure todayscallers(x:byte; cms:astr);

implementation

uses timefunc;

{ Offer the bulletin list and display selected entries. }
procedure bulletins(par:astr);
var
  main,subs,s:astr;  { Argument to printf, Subs text }
  i:integer;
begin
  nl;
  if (par='') then
    if (general.bulletprefix='') then
      par:='bulletin;bullet'
    else
      par:='bulletin;'+general.bulletprefix;
  if (pos(';',par)<>0) then begin
    main:=copy(par,1,pos(';',par)-1);
    subs:=copy(par,pos(';',par)+1,length(par)-pos(';',par));
  end else begin
    main:=par;
    subs:=par;
  end;
  printf(main);
  if (not nofile) then
    repeat
      i:=8-length(subs); if (i<1) then i:=1;
      nl;
      prt(fstring.bulletinline);
      scaninput(s,'ABCDEFGHIJKLMNOPQRSTUVWXYZ?');
      if (not hangup) then begin
        if (s='?') then printf(main);
        if (s <> '') and not (s[1] in ['Q','?']) then
          printf(subs+s);
      end;
    until (s='Q') or (hangup);
end;

{ Scan for files added since the last check. }
function newfiles(spec:astr; var whichones:astr):boolean;
var
  dt:datetime;  { Date and time stamp }
  Found:boolean;  { Match located }
begin
  findfirst(spec,anyfile,dirinfo);
  whichones := '';
  Found := FALSE;
  while (doserror = 0) do
    begin
      unpacktime(dirinfo.time, dt);
      if (date2pd(Zeropad(cstr(dt.month)) + '/' + Zeropad(cstr(dt.day)) + '/' + Zeropad(cstr(Dt.Year - 1900))) >
         thisuser.laston) then
           begin
             Found := TRUE;
             if (pos(general.bulletprefix, spec) > 0) and (pos('BULLETIN',allcaps(dirinfo.name)) = 0) then
               begin
                 if (WhichOnes <> '') then
                   WhichOnes := WhichOnes + ', ';
                 WhichOnes := WhichOnes +
                   copy(dirinfo.name, length(general.bulletprefix) + 1,
                     pos('.',dirinfo.name) - length(general.bulletprefix) - 1);
               end;
           end;
      findnext(dirinfo);
    end;
    NewFiles := Found;
end;

{ The phone-list workflow follows Telegard 2.5 MISC2.ABBS. }
{ Display the BBS directory. }
procedure abbs(fn:astr);
var filvar:text;  { Stream for general.miscpath }
    s,i1,i2:astr;
    tf:text;  { Stream for general.miscpath }
    there:boolean;  { There flag }
begin
  if (fn='') then fn:='bbslist.asc';
  abort:=FALSE; next:=FALSE;
  if (not (ramsg in thisuser.flags)) then begin
    nl;
    if pynq('Do you want to add to the BBS list? ') then begin
      print(^M^J'^1Enter the phone number:');
      prt(':');
      inputformatted(i1,'(###)###-####',FALSE);
      assign(tf,general.miscpath+fn);
      reset(tf);
      there:=FALSE;
      if (ioresult=0) then begin
        while not eof(tf) do begin
          readln(tf,s);
          if (copy(s,1,13)=i1) then there:=TRUE;
        end;
        close(tf);
      end;
      if (there) then begin
        if (i1<>'') then print('^5It''s already in there.');
        i1:='';
      end;
      s:=i1;
      if (s<>'') then begin
        print(^M^J'^1Enter the name of the BBS:');
        prt(':'); mpl(41); inputl(i1,41);
        s:=mln(s+'  ^4'+stripcolor(i1),56);
        print(^M^J'^1Enter max speed of system (ie, 300,2400,14400).');
        prt(':'); mpl(5); input(i2,5);
        if (i2='') then s:=s+'        '
        else s:=s+'  [^3'+mrn(i2,5)+'^4]';
        if (i1<>'') then begin
          print(^M^J'^1Enter a 4-8 character BBS type.');
          prt(':'); mpl(8); input(i1,8);
          if (i1<>'') then
            s:=s+'^7 (^3'+i1+'^7)^1';
          printacr(^M^J+s+^M^J);
          if pynq('Is this correct? ') then begin
            assign(filvar,general.miscpath+fn);
            append(filvar);
            if (ioresult<>0) then rewrite(filvar);
            writeln(filvar,s);
            close(filvar);
            sysoplog('Added to BBS list:');
            sl1(s);
          end;
        end;
      end;
    end;
  end
  else print('^7You are restricted from adding to the BBS list.');
  Lasterror:=IOResult;
end;

{ List caller accounts. }
procedure ulist(x:astr);
var
  u:userrec;  { Caller account }
  s:astr;
  i,j,q:integer;
begin
  if (ruserlist in thisuser.flags) then begin
    print('You are restricted from listing users.');
    exit;
  end;
  cls;
  AllowContinue:=TRUE;
  if (pos(';',x)>0) then begin
    s:=copy(x,pos(';',x)+1,255);
    x:=copy(x,1,pos(';',x)-1);
  end else s:='';
  if (s<>'') then
    printacr(centre(#19'F'+s))
  else
    printacr(centre(#19'FThe complete user listing for '+general.bbsname));
  Abort:=FALSE;
  printacr(#19'A    ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿');
  printacr(#19'A    ³'#19'B User Name              '+
    #19'A³'#19'C Calling from                '#19'A³'#19'D Sex '#19'A³'#19'E Last on '#19'A³');
  printacr(#19'A    ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÙ');
  i:=1; j:=0;
  reset(uf);
  q:=filesize(uf);
  while (not abort) and (i<q) do begin
    loadurec(u,i);
    inc(i);
    if aacs1(u,i,x) and not (deleted in u.sflags) and not (lockedout in u.sflags) then begin
      printacr('      '#19'G'+mln(caps(u.name),24)+
        ' '#19'H'+mln(u.citystate,30)+
        #19'I '+u.sex+'    '#19'J'+pd2date(u.laston));
      inc(j);
    end;
  end;
  close(uf);
  nl;
  s:=' User';
  if (j<>1) then s:=s+'s';
  printacr('^7 ** ^5'+cstr(j)+s+'.');
  nl;
  AllowContinue:=FALSE;
  if (novice in thisuser.flags) then pausescr(FALSE);
  Lasterror:=IOResult;
end;

{ Show callers recorded today. }
procedure todayscallers(x:byte; cms:astr);
type
  CallerEntry = record
    caller:longint;  { Caller identification }
    username:string[38];  { Account name }
    location:string[30];  { Caller location }
    speed:string[5];  { Connection rate }
    login:string[8];  { Login time }
    day:word;  { Calendar fields }
    newuser:boolean;  { First call indicator }
  end;
var
  LastCallerFile:file of CallerEntry;  { File of caller entry records }
  LastCaller:CallerEntry;  { Most recent caller data }
  Year,Month,Day,DayOfWeek:word;  { Calendar fields }
  i:integer;
  flag:string[100];  { Flag text }

  { Fit caller data to a fixed column. }
  function PadCallerField(s:astr; width:byte):string;
  begin
    while length(s)<width do begin
      s:=' '+s;
      if length(s)<width then s:=s+' ';
    end;
    PadCallerField:=s;
  end;

begin
  abort:=FALSE; next:=FALSE;
  assign(LastCallerFile,general.datapath+'laston.dat');
  reset(LastCallerFile);
  if ioresult<>0 then exit;
  cls;
  printacr(#19'o'+centre(cms));
  GetDate(Year,Month,Day,DayOfWeek);
  i:=filesize(LastCallerFile);
  if (x>0) and (x<=filesize(LastCallerFile)) then
    i:=x;
  printacr(#19'dÚÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄ¿');
  printacr(#19'd³'#19'e Num#  '#19'd³'#19'f Login  '#19'd³'#19'g User Name               '+
    #19'd³'#19'h Calling from             '#19'd³'#19'i Baud  '#19'd³');
  printacr(#19'dÃÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄ´');
  AllowContinue:=TRUE;
  while (i>=1) and (not abort) do begin
    seek(LastCallerFile,i-1);
    read(LastCallerFile,LastCaller);
    if ((LastCaller.day<>DayOfWeek) and (x>0)) or
      ((LastCaller.day=DayOfWeek) and (not abort)) then
    begin
      if LastCaller.newuser then flag:=#19'p*' else flag:=' ';
      printacr(#19'd³'#19'j'+PadCallerField(cstr(LastCaller.caller),7)+
        #19'd³'#19'k'+' '+LastCaller.login+' '+#19'd³'+flag+#19'l'+
        mln(LastCaller.username,24)+#19'd³'#19'm '+mln(LastCaller.location,25)+
        #19'd³'#19'n'+PadCallerField(LastCaller.speed,7)+#19'd³');
    end;
    dec(i);
  end;
  printacr(#19'dÀÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÙ'#13#10);
  AllowContinue:=FALSE;
  close(LastCallerFile);
  Lasterror:=IOResult;
  if x=0 then pausescr(FALSE);
end;

end.
