{ Session accounting and daily maintenance. }
{$A+,B-,D-,E-,F+,I-,L-,N-,O+,R-,S+,V-}

{ Maintenance functions }

unit Maint;

interface

uses crt, dos, overlay, common, timefunc;

procedure LogonMaint;
procedure LogoffMaint;
procedure DailyMaint;
procedure UpdateGeneral;

implementation

uses Email, Bulletin, mail7, ShortMsg, cuser, Vote, Event, Automsg;

type
  CallerEntry = record
    Caller:longint;  { Caller identification }
    UserName:string[36];  { Account name }
    UserID:integer;  { Caller identifier }
    Location:string[30];  { Caller location }
    Speed:string[5];  { Connection rate }
    Login:string[8];  { Login time }
    Day:word;  { Calendar fields }
    NewUser:boolean;  { First call indicator }
  end;

{ Update account data at login. }
procedure LogonMaint;
var
  LastCallerFile:file of CallerEntry;  { File of caller entry records }
  LastCaller:CallerEntry;  { Most recent caller data }
  lcts,vna,z:integer;  { Last call timestamp }
  Year,Month,Day,DayOfWeek:word;  { Calendar fields }
  bsince:boolean;  { Birthday since last call }
  c:char;
  s:astr;

  { Check the caller birthday. }
  function CheckBirthday:boolean;
  var
    x:longint;
  begin
    x := date2pd(copy(pd2date(Thisuser.Birthdate), 1, 6) + copy(date, 7, 2));
    if (x > thisuser.laston) and (x <= Thisuser.Birthdate) then
      begin
        CheckBirthday := TRUE;
        bsince := (x < Thisuser.Birthdate);
      end
    else
      CheckBirthday := FALSE;
  end;

  { Display birthday information. }
  procedure showbday(s:astr);
  begin
    if (bsince) then printf('bdys'+s);      {* birthday occured SINCE laston *}
    if (nofile) then printf('bday'+s);      {* birthday TODAY *}
  end;

  { Compute time reserved for upcoming events. }
  procedure findchoptime;
  var lng,lng2,lng3:longint;  { Data length, Intermediate totals }
      eventnum:byte;  { Selected event }

    { Calculate time spent online. }
    procedure onlinetime;
    begin
      printf('revent'+cstr(eventnum));
      if nofile then
        begin
          print(^G^M^J);
          print('^8Note: ^5System event approaching.');
          print('System will be shut down in ' + FormattedTime(nsl));
          print(^M^J^G);
          pausescr(FALSE);
        end;
    end;

  begin
    if (exteventtime <> 0) then begin
      lng:=exteventtime;
      if (lng < nsl div 60) then
      begin
        choptime:=(nsl-(lng*60))+120; onlinetime; exit;
      end;
    end;
    lng:=1; lng2:=nsl div 60;
    if (lng2>180) then lng2:=180;
    while (lng<=lng2) do
    begin
      lng3:=lng*60;
      eventnum := checkevents(lng3);
      if (eventnum <> 0) then begin
        choptime:=(nsl-(lng*60))+60;
        onlinetime;
        exit;
      end;
      inc(lng,2);
    end;
  end;

begin
  if general.multinode then
    begin
      loadnode(node);
      if aacs(general.Invisible) and pynq('Invisible login? ') then
        begin
          Invisible := TRUE;
          sysoplog('Selected invisible mode.');
          noder.status := noder.status + [NInvisible];
        end
      else
        Invisible := FALSE;
      fillchar(noder.Invited,sizeof(noder.invited),0);
      fillchar(noder.Booted,sizeof(noder.booted),0);
      fillchar(noder.Forget,sizeof(noder.forget),0);
      noder.status := noder.status + [NAvail];
      savenode(node);
      update_node(0);

      for z := 1 to MaxNodes do
        begin
          loadnode(z);
          Noder.Forget[Node div 8] := Noder.Forget[Node div 8] - [Node mod 8];
          savenode(z);
        end;

    end;

  confsystem:=TRUE;
  if thisuser.lastconf in ['@'..'Z'] then
    currentconf:=thisuser.lastconf
  else
    currentconf:='@';

  mread:=0;
  extratime:=0;
  freetime:=0;
  credittime := 0;
  timeon := getpackdatetime;
  useron:=TRUE;
  com_flush_rx;

  status_screen(100,'Cleaning up work areas...',FALSE,s);
  purgedir(tempdir + 'ARC\', FALSE);
  purgedir(tempdir + 'QWK\', FALSE);
  purgedir(tempdir + 'UP\' , FALSE);
  purgedir(tempdir + 'CD\' , FALSE);

  DailyMaint;

  if ((CoSysOp) and (not fastLogon) and (Speed > 0)) then
    begin
      if pynq('Fast Logon? ') then fastLogon:=TRUE;
      nl;
    end;

  assign(LastCallerFile, general.datapath + 'laston.dat');
  reset(LastCallerFile);
  if (ioresult <> 0) then
    rewrite(LastCallerFile);

  if general.lcallinlogon and not fastlogon then
    begin
      if CoSysOp then lcts:=10 else lcts:=5;
      if filesize(LastCallerFile)>0 then begin
        nl;
        if lcts>filesize(LastCallerFile) then lcts:=filesize(LastCallerFile);
        close(LastCallerFile);
        todayscallers(lcts,'|15Last few callers to '+general.bbsname);
        reset(LastCallerFile);
        pausescr(FALSE);
      end;
    end;

  GetDate(Year,Month,Day,DayOfWeek);
  if (Speed > 0) and (not Invisible) then begin
    lcts:=0;
    for z:=1 to filesize(LastCallerFile) do begin
      seek(LastCallerFile,z-1);
      read(LastCallerFile,LastCaller);
      if (DayOfWeek=LastCaller.Day) then lcts:=z;
    end;
    if (lcts<10) and (filesize(LastCallerFile)>9) then lcts:=10;
    if (lcts<filesize(LastCallerFile)) and (lcts>0) then begin
      seek(LastCallerFile,lcts);
      truncate(LastCallerFile);
    end;
    for z:=lcts downto 1 do begin
      seek(LastCallerFile,z-1);
      read(LastCallerFile,LastCaller);
      seek(LastCallerFile,z);
      write(LastCallerFile,LastCaller);
    end;
    LastCaller.Caller:=general.callernum;
    LastCaller.UserName:=caps(thisuser.name);
    LastCaller.UserID:=usernum;
    LastCaller.Location:=thisuser.citystate;
    if Speed<>0 then LastCaller.Speed:=cstr(ActualSpeed)
    else LastCaller.Speed:=' Keyb';
    LastCaller.Day:=DayOfWeek;
    LastCaller.NewUser:=WasNewUser;
    LastCaller.Login:=copy(time,1,pos(' ',time)-1);
    if length(LastCaller.Login)<5 then LastCaller.Login:='0'+LastCaller.Login;
    LastCaller.Login:=LastCaller.Login+copy(time,length(time)-1,1);
    seek(LastCallerFile,0);
    write(LastCallerFile,LastCaller);
  end;
  close(LastCallerFile);
  Lasterror := IOResult;

  if ((not fastLogon) and (not hangup)) then
    begin
      printf('Logon');
      if not nofile then
        pausescr(FALSE)
      else
        nofile:=FALSE;
      z:=0;
      repeat
        inc(z); printf('Logon'+cstr(z));
      until (z=9) or (nofile) or (hangup);

      printf('sl'+cstr(thisuser.sl));
      printf('dsl'+cstr(thisuser.dsl));
      for c:='A' to 'Z' do
        if (c in thisuser.ar) then printf('arlevel'+c);
      printf('user'+cstr(usernum));

      if newfiles(general.miscpath + 'onceonly.*',s) then
        printf('onceonly');

      if (CheckBirthday) then begin
        showbday(cstr(usernum));
        if nofile then showbday('');
        if nofile then
          if bsince then
            begin
              print('^3Happy Birthday, '+caps(thisuser.name)+' !!!');
              print('(a little late, but it''s the thought that counts!)'^M^J);
            end
          else
            begin
              print('Happy Birthday, '+caps(thisuser.name)+' !!!');
              print('You turned '+cstr(Common.ageuser(thisuser.birthdate))+' today!!'^M^J);
            end;
        pausescr(FALSE);
        cls;
      end;
      nl;
      if (general.autominLogon) then
        readamsg;
      nl;
    end;

  savegeneral(TRUE);

  with thisuser do begin
    if ((not fastLogon) and (not hangup)) then
      begin

        if (general.yourinfoinLogon) then
          begin
            printf('yourinfo');
            nl;
          end;

        lil := 0;

        if (general.bullinLogon) and newfiles(general.miscpath + general.bulletprefix + '*.ASC',s) then
          if pynq('^5New bulletins: ' + s + '. Read them? ') then
            bulletins('')
          else
            nl;

       vna := unvotedtopics;
        if (vna>0) then
          prompt(^M^J'^5You have not voted on ^9'+cstr(vna)+'^5 voting question' + Plural(vna) + ^M^J);

         if (lil <> 0) then pausescr(FALSE);

        nl;
        update_screen;
      end;
  end;
  findchoptime;

  with thisuser do
    begin
      if (smw in flags) then
        begin
          rsm;
          nl;
        end;
    flags:=flags-[smw];
    if ((alert in flags) and (sysopavailable)) then chatcall:=TRUE;
    if (waiting<>0) then
      begin
        if (rmsg in thisuser.flags) then
          begin
            readmail
          end
        else
          begin
            dyny:=TRUE;
            if pynq('Read your Email? ') then readmail;
          end;
        nl;
      end;
  end;

  if general.passwordchange>0 then
     if daynum(date)-thisuser.passwordchanged>=general.passwordchange then begin
        printf('pwchange');
        if nofile then
          begin
            print(^M^J'You must select a new password every '+cstr(general.passwordchange)+' days.'^M^J);
          end;
        cstuff(9,3,thisuser);
     end;

  fastLogon:=FALSE;
end;

{ Update account data at logout. }
procedure LogoffMaint;
var
  i,tt:integer;  { Transfer time }
begin
  com_flush_tx;

  loadnode(node);
  noder.user:=0;
  noder.status := [NActive];
  savenode(node);

  if (usernum > 0) then
    begin
      purgedir(tempdir + 'ARC\', FALSE);
      purgedir(tempdir + 'QWK\', FALSE);
      purgedir(tempdir + 'UP\' , FALSE);
      purgedir(tempdir + 'CD\' , FALSE);

      slogging:=TRUE;

      if (trapping) then
        begin
          if (hungup) then
            begin
              writeln(trapfile);
              writeln(trapfile,'NO CARRIER');
            end;
          close(trapfile); trapping:=FALSE;
        end;

      tt := (getpackdatetime - timeon) div 60;

      thisuser.laston:= date2pd(date); inc(thisuser.loggedon);

      (* if not logged in, but logged on *)

      thisuser.illegal:=0;
      thisuser.ttimeon:=thisuser.ttimeon + tt;
      thisuser.tltoday := nsl div 60;

      if (choptime <> 0) then
        inc(thisuser.tltoday,choptime div 60);

      thisuser.lastmbase:=board; thisuser.lastfbase:=fileboard;

      if ((usernum>=1) and (usernum<=maxusers-1)) then
        saveurec(thisuser,usernum);

      if (Speed > 0) then inc(HistoryToday.active,tt);
      inc(HistoryToday.feedback,ftoday);
      inc(HistoryToday.email,etoday);
      savegeneral(TRUE);

      for i:=1 to hiubatchv do
        release(ubatchv[i]); {* release dynamic memory *}

      if (hungup) then sl1('^7-= Hung Up =-');
      sl1('^4Read: ^3'+cstr(mread)+'^4 / Time on: ^3'+cstr(tt));
    end;
  Lasterror := IOResult;

end;

{ Run the daily rollover. }
procedure DailyMaint;
var ul:text;  { Stream for general.logspath }
    hf:file of historyrec;  { File of history records }
    s,s1:astr;
    n,d:integer;
    x:smr;

begin
  if ( general.lastdate <> date ) then
    begin
      general.lastdate := date;

      if general.multinode then savegeneral(FALSE);

      status_screen(100,'Updating data files ...',FALSE,s);

      reset(smf);
      if (ioresult = 0) then
        begin
          if (filesize(smf) > 1) then
            begin
              n:=0; d:=0;
              while (n < filesize(smf)) do
                begin
                  seek(smf, n); read(smf, x);
                  if (x.destin <> -1) then
                    if (n = d) then
                      inc(d)
                    else
                      begin
                        seek(smf, d); write(smf, x);
                        inc(d);
                      end;
                  inc(n);
                end;
              seek(smf, d);
              truncate(smf);
            end;
          close(smf);
        end;
      Lasterror := IOResult;

      assign(hf,general.datapath+'history.dat');
      reset(hf);
      if (ioresult = 2) then
        rewrite(hf)
      else
        begin
          seek(hf, filesize(hf) - 1);
          read(hf, HistoryYesterday);
          inc(general.Daysonline);
          inc(general.Totalcalls, HistoryYesterday.callers);
          inc(general.Totalusage, HistoryYesterday.active);
          inc(general.Totalposts, HistoryYesterday.posts);
          inc(general.Totaldloads, HistoryYesterday.downloads);
          inc(general.Totaluloads, HistoryYesterday.uploads);
        end;

      if (HistoryYesterday.date <> date) then
        begin
          if exist(general.logspath+'sysop'+cstr(general.backsysoplogs)+'.log') then
             kill(general.logspath+'sysop'+cstr(general.backsysoplogs)+'.log');

          for n:=general.backsysoplogs-1 downto 1 do
            if (exist(general.logspath+'sysop'+cstr(n)+'.log')) then
              begin
                assign(ul,general.logspath+'sysop'+cstr(n)+'.log');
                rename(ul,general.logspath+'sysop'+cstr(n+1)+'.log');
              end;

          sl1('');
          sl1('Total mins active..: '+cstr(HistoryYesterday.active));
          sl1('Percent of activity: '+sqoutsp(ctp(HistoryYesterday.active,1440))+' ('+
                                        cstr(HistoryYesterday.callers)+' calls)');
          sl1('New users..........: '+cstr(HistoryYesterday.newusers));
          sl1('Public posts.......: '+cstr(HistoryYesterday.posts));
          sl1('Private mail sent..: '+cstr(HistoryYesterday.email));
          sl1('Feedback sent......: '+cstr(HistoryYesterday.feedback));
          sl1('Critical errors....: '+cstr(HistoryYesterday.errors));
          sl1('Downloads today....: '+cstr(HistoryYesterday.downloads)+'-'+cstr(HistoryYesterday.dk)+'k');
          sl1('Uploads today......: '+cstr(HistoryYesterday.uploads)+'-'+cstr(HistoryYesterday.uk)+'k');

          fillchar(HistoryYesterday,sizeof(HistoryYesterday),0);
          HistoryYesterday.Date := Date;

          seek(hf,filesize(hf));
          write(hf,HistoryYesterday);
          close(hf);

          if general.multinode and exist(tempdir+'templog.'+cstr(node)) then
            begin
              assign(ul,general.logspath+'sysop.log');
              append(ul);
              if (ioresult <> 0) then
                rewrite(ul);
              reset(sysopf);
              while not eof(sysopf) do
                begin
                  readln(sysopf,s);
                  writeln(ul,s);
                end;
              close(sysopf); close(ul);
              erase(sysopf);
            end;

          assign(sysopf,general.logspath+'sysop.log');
          rename(sysopf,general.logspath+'sysop1.log');

          assign(sysopf,general.logspath+'sysop.log');

          rewrite(sysopf);
          close(sysopf);

          sl1(^M^J'              Renegade SysOp log for '+date+^M^J);

          if general.multinode then
            assign(sysopf,tempdir+'templog.'+cstr(node))
          else
            assign(sysopf,general.logspath+'sysop.log');

          append(sysopf);
          if (ioresult <> 0) then
            rewrite(sysopf);
          close(sysopf);
        end
      else
        close(hf);
    end;

  if (Speed > 0) then begin
    inc(Todaycallers);
    inc(HistoryToday.callers);
  end;

  if (slogseparate in thisuser.sflags) then
    begin
      assign(sysopf1,general.logspath+'slog'+cstr(usernum)+'.log');
      append(sysopf1);
      if (ioresult <> 0) then begin
        rewrite(sysopf1);
        append(sysopf1);
        s:=''; s1:='';
        for n:=1 to 26+length(thisuser.name) do begin s:=s+'_'; s1:=s1+' '; end;
        writeln(sysopf1,'');
        writeln(sysopf1,'  '+s);
        writeln(sysopf1,'>>'+s1+'<<');
        writeln(sysopf1,'>> Renegade SysOp Log for '+caps(thisuser.name)+': <<');
        writeln(sysopf1,'>>'+s+'<<');
        writeln(sysopf1,'');
      end;
      writeln(sysopf1);
      s:='^3Logon ^5['+dat+']^4 (';
      if (Speed > 0) then
        s := s + cstr(ActualSpeed) + ' baud)'
      else
        s := s + 'Keyboard)';
      if (general.stripclog) then s:=stripcolor(s);
      writeln(sysopf1,s);
      close(sysopf1);
    end;

  s:='^3'+cstr(general.callernum)+'^4 -- ^0'+caps(thisuser.name)+'^4 -- ^3'+
     'Today '+cstr(thisuser.ontoday);
  if (trapping) then s:=s+'^0*';
  sl1(s);
  nl;
  savegeneral(FALSE);
  Lasterror := IOResult;
end;

{ Persist updated system totals. }
procedure UpdateGeneral;
var hf:file of historyrec;  { File of history records }
    history:historyrec;  { Daily totals }
    i:integer;
begin
    assign(hf,general.datapath+'history.dat');
    reset(hf);
    if (ioresult <> 0) then
      rewrite(hf);
    general.daysonline:=filesize(hf);
    general.totalusage:=0; general.totalposts:=0;
    general.totaldloads:=0; general.totaluloads:=0;
    general.totalcalls:=0;
    for i:=1 to filesize(hf) - 1 do begin
        read(hf,history);
        inc(general.totalcalls,history.callers);
        inc(general.totalusage,history.active);
        inc(general.totalposts,history.posts);
        inc(general.totaldloads,history.downloads);
        inc(general.totaluloads,history.uploads);
    end;
    if general.totalusage<1 then general.totalusage:=1;
    if general.daysonline<1 then general.daysonline:=1;
    savegeneral(FALSE);
    close(hf);
end;

end.
