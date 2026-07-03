unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, VCLTee.TeEngine,
  VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, Vcl.StdCtrls, math, dspinterface,
  Vcl.ComCtrls, Vcl.ButtonGroup, VCLTee.TeeSurfa;

type
arraybaru = array[-99999..999999] of extended;
arraymat= array[0..3000,0..1000] of extended;

  TForm1 = class(TForm)
    Button1: TButton;
    Chart1: TChart;
    Series1: TLineSeries;
    OpenDialog1: TOpenDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    Chart2: TChart;
    Series3: TLineSeries;
    Chart3: TChart;
    zero: TPointSeries;
    ScrollBar1: TScrollBar;
    ScrollBar2: TScrollBar;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Chart4: TChart;
    Series5: TLineSeries;
    Series4: TPointSeries;
    Series6: TLineSeries;
    Series7: TLineSeries;
    GroupBox2: TGroupBox;
    Button3: TButton;
    Chart5: TChart;
    Series8: TLineSeries;
    LabeledEdit1: TLabeledEdit;
    Label2: TLabel;
    Label4: TLabel;
    CheckBox1: TCheckBox;
    GroupBox3: TGroupBox;
    Chart6: TChart;
    GroupBox4: TGroupBox;
    Chart7: TChart;
    Series9: TLineSeries;
    Series10: TLineSeries;
    ScrollBar3: TScrollBar;
    Label8: TLabel;
    Series11: TLineSeries;
    Series12: TLineSeries;
    ScrollBar4: TScrollBar;
    Label9: TLabel;
    Series13: TLineSeries;
    Series14: TLineSeries;
    GroupBox5: TGroupBox;
    Button2: TButton;
    ScrollBar6: TScrollBar;
    Label10: TLabel;
    Label11: TLabel;
    Series15: TLineSeries;
    ScrollBar5: TScrollBar;
    Chart8: TChart;
    Button4: TButton;
    Series16: TLineSeries;
    Series17: TLineSeries;
    Series18: TLineSeries;
    Series19: TLineSeries;
    Series20: TLineSeries;
    Series21: TLineSeries;
    Series22: TLineSeries;
    Series23: TLineSeries;
    Series24: TPointSeries;
    ListBox1: TListBox;
    Button5: TButton;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Series2: TBarSeries;
    TabSheet5: TTabSheet;
    Button9: TButton;
    Chart9: TChart;
    Series25: TLineSeries;
    Button10: TButton;
    Chart10: TChart;
    Series26: TAreaSeries;
    Series27: TAreaSeries;
    Series28: TAreaSeries;
    Series29: TAreaSeries;
    GroupBox9: TGroupBox;
    Label7: TLabel;
    Button11: TButton;
    GroupBox11: TGroupBox;
    Label19: TLabel;
    Button12: TButton;
    Image1: TImage;
    GroupBox6: TGroupBox;
    Label16: TLabel;
    Button6: TButton;
    GroupBox7: TGroupBox;
    Label17: TLabel;
    Button7: TButton;
    GroupBox8: TGroupBox;
    Label18: TLabel;
    Button8: TButton;
    TabSheet6: TTabSheet;
    Chart11: TChart;
    GroupBox10: TGroupBox;
    Button13: TButton;
    Label20: TLabel;
    Button14: TButton;
    Series30: TPointSeries;
    Chart12: TChart;
    Series31: TBarSeries;
    Button15: TButton;
    procedure Button1Click(Sender: TObject);
    procedure datafile(nm_file:string);
    procedure datafiletest(nm_file:string);
    procedure FormCreate(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
    procedure pole;
    procedure bpf;
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure dftmanual;
    procedure lfr;
    procedure invers(orde:integer);
    procedure ScrollBar3Change(Sender: TObject);
    procedure MAV;
    procedure ScrollBar4Change(Sender: TObject);
    procedure window;
    procedure ScrollBar6Change(Sender: TObject);
    procedure ScrollBar5Change(Sender: TObject);
    procedure rtorprocess;
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure prosesdft(ndata: integer; siginp: vektor);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
   //iterasi
  i, n, j, k, w: integer;
  //SINYAL
  jmldata: integer;
  input, sample, xbuang: arraybaru;
  filename, filename2:textfile;
  fs, t: extended;
  sl: tstringlist;
  //DOWN SAMPLING
  fsbaru, jmldatabaru: integer;
  poin: integer;
  //bpf
  xp, yp, xp1, yp1, xp11, yp11: extended;
  ybpf, num3, denum3, magnitude3: arraybaru;
  rr, tetaa, fcut, r2, teta2, fcut2: extended;
  //dft
  maginp: arraybaru;
  magnitudo2, ril2, imag2: arraybaru;
  hasildft: matrik;
  re, im, mag: vektor;
  //LFR
  aa, m1: integer;
  outlfr, noiselfr: arraybaru;
  b, mat, basis: arraymat;
  asigma,a,c,p:arraybaru;
  mlfr:integer;
  temp, jum:extended;
  rat: integer = 10;
  //MAV
  Mmav: integer;
  ymavfd, ymavfd1, ymavbk, ymavbk1: arraybaru;
  //windowing qrs
  wham1, wham11, wham: vektor;
  //r to r process
  outddt, outsqr, th, outp, outfil: arraybaru;
  y11, y22, ybackward, yforward: arraybaru;
  ordemav: integer;
  lp, ln, thr: arraybaru;
  maxx: extended;
  bpm1, bpm2, bpmfix, jarakr: arraybaru;
  bpmfix1: vektor; //analisis domain frekuensi
  jumlahrr: integer;
  //analisis
  rmssd: extended;
  sqrrmssd, sqrsdann, sqrsdnn: arraybaru;
  powerdb, powerdb1: arraybaru;
  totalpower, vlf, lf, hf: extended;

implementation

{$R *.dfm}

procedure TForm1.Button10Click(Sender: TObject);
begin
series26.Clear;
series27.Clear;
series28.Clear;
series29.Clear;
  prosesdft(jumlahrr, bpmfix1);
  totalpower:= 0;
  for i := 0 to jumlahrr-1 do
  begin
    totalpower:= totalpower + (mag[i]/jumlahrr);
  end;
  for i := 0 to (fsbaru div 2) do
  begin
      for i := round(0.0001*fsbaru) to round(0.003*fsbaru) do
      begin
         series26.AddXY(i/fsbaru, mag[i]/jumlahrr);
      end;
      for i := round(0.003*fsbaru) to round(0.04*fsbaru) do
      begin
         VLF:= VLF + (mag[i]/jumlahrr);
         series27.AddXY(i/fsbaru, mag[i]/jumlahrr);
      end;
      for i := round(0.04*fsbaru) to round(0.15*fsbaru) do
      begin
         LF:= LF + (mag[i]/jumlahrr);
         series28.AddXY(i/fsbaru, mag[i]/jumlahrr);
      end;
      for i := round(0.15*fsbaru) to round(0.4*fsbaru) do
      begin
         HF:= HF + (mag[i]/jumlahrr);
         series29.AddXY(i/fsbaru, mag[i]/jumlahrr);
      end;
  end;

    //series26.AddXY(i/jumlahrr, mag[i]);
    //series27.AddXY(i/jumlahrr, mag[i]);
     //listbox1.Items.add(floattostr(magnitudo2[i]));
  end;

procedure TForm1.Button11Click(Sender: TObject);
begin
  label7.Caption:=FloatToStr((lf/(lf+hf))*100);
end;

procedure TForm1.Button12Click(Sender: TObject);
begin
  label19.Caption:=FloatToStr((hf/(lf+hf))*100);
end;

procedure TForm1.Button13Click(Sender: TObject);
begin
  label20.Caption:=FloatToStr(rat*(hf/lf));
  Image1.Picture.LoadFromFile('D:\ITS\SEM 6\ASN BISMILLAH YA ALLAH\Tugas 4. Analisis ECG\hflf.jpg');
end;

procedure TForm1.Button14Click(Sender: TObject);
begin
series30.Clear;
  for i := 0 to jumlahrr-1 do
  begin
     series30.Addxy(bpmfix[i], bpmfix[i+1]);
  end;
end;

procedure TForm1.Button15Click(Sender: TObject);
var
k,l,j: Integer;
temp:array[0..1000] of Double;
begin
series31.Clear;
  for k:=0 to jumlahrr-1 do
  begin
    temp[k]:=0;
  end;
  for k:=0 to jumlahrr-1 do
  begin
    l:=0;
    temp[k]:=1;
    for j:=1 to jumlahrr-1 do
    begin
      if round(bpmfix[k])=round(bpmfix[j]) then
      begin
        l:=l+1;
        temp[j]:=1;
      end;
    end;
    series31.AddXY(bpmfix[k],l);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);            //OPEN FILE//
begin
series1.Clear;
 if checkbox1.Checked= true then
 begin
    if opendialog1.Execute then
      begin
      datafiletest(opendialog1.FileName);
        for i:= 0 to (jmldata-1) do begin
          series1.AddXY(i/fs,input[i]);
        end;
      label1.Caption:= 'N = '+inttostr(round(jmldata));
      label3.Caption:= 'Fs = '+inttostr(round(fs));
      series1.Title:= 'ECG Signal';
      end;
 end;

 if checkbox1.Checked= false then
 begin
    if opendialog1.Execute then
      begin
      datafile(opendialog1.FileName);
        for i:= 0 to (jmldata-1) do begin
          series1.AddXY(i/fs,input[i]);
        end;
      label1.Caption:= 'N = '+inttostr(round(jmldata));
      label3.Caption:= 'Fs = '+inttostr(round(fs));
      series1.Title:= 'ECG Signal';
      end;
 end;

end;

procedure TForm1.Button2Click(Sender: TObject);         //DFT INPUT CHECK//
begin
series2.Clear;
  prosesdft(jmldatabaru, wham);
  for i := 1 to ((jmldatabaru -1)div 2) do
  begin
    series2.AddXY(i*fsbaru/jmldatabaru,mag[i]);
     //listbox1.Items.add(floattostr(magnitudo2[i]));
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);       //DOWN SAMPLING//
begin
series8.Clear;
series13.Clear;
 poin:= strtoint(labelededit1.Text);
 jmldatabaru:= round(jmldata div poin);
 fsbaru:= round(fs / poin);

 label2.Caption:= 'N new = '+inttostr(jmldatabaru);
 label4.Caption:= 'Fs new ='+inttostr(fsbaru);

 for i := 0 to jmldatabaru-1 do
 begin
   series8.AddXY(i/fsbaru, input[i]);
   series13.AddXY(i, input[i]);
 end;

end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  rtorprocess;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
rrinterval, rrintervalnew, temp, bpm22, bpm: extended;
begin
listbox1.Clear;
bpm:= 0;
bpm22:= 0;

   for i:=0 to 10000 do begin
    bpm1[i]:=0;
    bpm2[i]:=0;
    bpmfix[i]:=0;
   end;

   k:= 1;
   for i := 0 to jmldatabaru-1 do
   begin
     if (outp[i]=1) and (outp[i+1]=0) then
     begin
       bpm1[k]:= i+1;
       for j := i+1 to jmldatabaru-1 do
       begin
         if (outp[j]= 1) and (outp[j+1]=0) then
         begin
           bpm2[k]:= j;
           inc(k);
           break;
         end;
       end;
     end;
   end;

   jumlahrr:= k;
   listbox1.Items.Add('----R to R----');
   bpm:= 0;
   rrinterval:= 0;
   for i := 1 to jumlahrr-1 do
   begin
     bpmfix1[i]:= 60/((bpm2[i]-bpm1[i])/fsbaru);
     bpmfix[i]:= 60/((bpm2[i]-bpm1[i])/fsbaru);
     listbox1.Items.Add('RtoR['+inttostr(i)+']= '+floattostr(bpmfix[i]));
     bpm:=(bpm + bpmfix[i]);
   end;

   if jumlahrr>1 then bpm:=bpm/(jumlahrr);
   bpm22:= 60/(jmldatabaru/fsbaru)*(jumlahrr-1);
   label13.caption:= floattostr(round(bpm22));
   label15.caption:= inttostr(jumlahrr);
end;



procedure TForm1.Button6Click(Sender: TObject);
var
jumlahrmssd: extended;
begin
jumlahrmssd:= 0;
  for i := 0 to jumlahrr-1 do
  begin
    sqrrmssd[i]:=  sqr(bpmfix[i+1]-bpmfix[i]);
    jumlahrmssd:= jumlahrmssd + sqrrmssd[i]
  end;
  rmssd:= sqrt(jumlahrmssd/jumlahrr);
  label16.Caption:= floattostr(rmssd);
end;

procedure TForm1.Button7Click(Sender: TObject);
var
sdnn, jumlahsdnn: extended;
begin
jumlahsdnn:= 0;
    for i := 0 to jumlahrr-1 do
    begin
      sqrsdnn[i]:=  sqr(bpmfix[i]);
      jumlahsdnn:= jumlahsdnn + sqrsdnn[i]
    end;
    sdnn:= sqrt(jumlahsdnn/jumlahrr);
    label17.Caption:= floattostr(sdnn);
    //sdnn:= StdDev(bpmfix);
end;

procedure TForm1.Button8Click(Sender: TObject);
var
sdann, jumlahsdann: extended;
begin
    jumlahsdann:= 0;
    for i := 0 to (jumlahrr div 5) do
    begin
      sqrsdann[i]:=  sqr(bpmfix[i]);
      jumlahsdann:= jumlahsdann + sqrsdann[i]
    end;
    sdann:= sqrt(jumlahsdann/(jumlahrr div 5));
    label18.Caption:= floattostr(sdann);
end;

procedure TForm1.Button9Click(Sender: TObject);
begin
series25.Clear;
  for i := 0 to jumlahrr-1 do
  begin
    series25.AddXY(i, bpmfix[i]);
  end;
end;

procedure Tform1.datafile(nm_file:string);          //DATA INPUT
var
  i: integer;
begin
  i:=0;
  assignfile(filename,nm_file);
  reset(filename);
  while not eof(filename) do
  begin
    readln(filename,input[i]);
    inc(i);
  end;
  jmldata:= i;
  fs:= 150;
end;

procedure Tform1.datafiletest(nm_file:string);          //DATA INPUT ECG TEST
var
  buang1: string;
  buang2: string;
  i: integer;
begin
  sl:= tstringlist.Create;
  i:=0;
  assignfile(filename2,nm_file);
  reset(filename2);
  readln(filename2, buang1);
  sl.delimiter:= '(';
  readln(filename2, buang2);
  sl.delimitedtext:= buang2;
  t:= (strtofloat(sl[1]));
  while not eof(filename2) do
  begin
    readln(filename2,sample[i], xbuang[i], input[i]);
    inc(i);
  end;
  jmldata:= i;
  fs:= 1/t;
end;


procedure TForm1.FormCreate(Sender: TObject);
begin
    for w:=-1000 to 1000 do
   begin
   series4.AddXY(w/1000, abs(sqrt(1- power(w/1000,2))));
   end;

   for w:=1000 downto -1000 do
   begin
   series4.AddXY(w/1000, -abs(sqrt(1- power(w/1000,2))));
   end;

   zero.AddXY(1,0);
   zero.AddXY(-1,0);
end;

procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  rr:= 0.001*scrollbar1.Position;
  tetaa:= scrollbar2.Position*pi/180;
  label5.Caption:= 'R = '+floattostr(rr);
  label6.Caption:= 'Teta = '+floattostr(tetaa);
  pole;
  bpf;
end;

procedure TForm1.ScrollBar2Change(Sender: TObject);
begin
   rr:= 0.001*scrollbar1.Position;
   tetaa:= scrollbar2.Position*pi/180;
   label5.Caption:= 'R = '+floattostr(rr);
   label6.Caption:= 'Teta = '+floattostr(tetaa)+' rad';
   pole;
   bpf;
end;

procedure TForm1.ScrollBar3Change(Sender: TObject);
begin
   lfr;
end;

procedure TForm1.ScrollBar4Change(Sender: TObject);
begin
  label9.caption:= 'ORDE = '+inttostr(scrollbar4.position);
  Mmav:= scrollbar4.position;
  mav;
end;

procedure TForm1.ScrollBar5Change(Sender: TObject);
begin
  label10.Caption:= 'Scale = '+inttostr(scrollbar5.Position);
  window;
end;

procedure TForm1.ScrollBar6Change(Sender: TObject);
begin
 label11.Caption:= 'Shift = '+inttostr(scrollbar6.Position);
 window;
end;

procedure Tform1.pole;             //PLOT POLE
begin
   series6.Clear;
   series7.Clear;
   xp1:=rr*cos(tetaa);
   yp1:=rr*sin(tetaa);
   xp11:=rr*cos(-tetaa);
   yp11:=rr*sin(-tetaa);
   series6.AddXY(0,0); //pole positif
   series6.AddXY(xp1,yp1);
   series7.AddXY(0,0); //pole negatif
   series7.AddXY(xp11,yp11);
end;

procedure Tform1.bpf;                  //B P F
begin
series5.Clear;
series3.Clear;
series16.Clear;

   for i:= 0 downto -9999 do
   begin
   ybpf[i] := ybpf[0];
   ymavbk[i] := ymavbk[0];
   end;

   for i:= 0 to 9999 do
   begin
   ybpf[i] := 0;
   end;

   for n:= 0 to (jmldatabaru-1) do
   begin
    ybpf[n]:= ymavbk[n] - ymavbk[n-2]+ (2*cos(tetaa)*rr*ybpf[n-1]) - sqr(rr)*ybpf[n-2];
    series5.AddXY(n, ybpf[n]);
    series16.AddXY(n, ybpf[n]);
   end;


   for j:= 0 to round(fsbaru div 2) do
   begin
    num3[j]:= sqr(cos(4*pi*j/fsbaru) - 1) + sqr(sin(4*pi*j/fsbaru));
    denum3[j]:= sqr(cos(4*pi*j/fsbaru) - (2*rr*cos(tetaa)*cos(2*pi*j/fsbaru)) + sqr(rr)) + sqr(sin(4*pi*j/fsbaru) - (2*rr*cos(tetaa)*sin(2*pi*j/fsbaru)));
    magnitude3[j]:= (sqrt(num3[j]/ denum3[j]));
    series3.AddXY(j, magnitude3[j]);
   end;
end;

procedure TForm1.dftmanual;             // D F T  I N P U T //
begin
  for i:=0 to (jmldatabaru-1) do
  begin
    ril2[i]:= 0;
    imag2[i]:= 0;
    for n:=0 to (jmldatabaru-1) do
    begin
      ril2[i]:=ril2[i]+(wham[i]*cos(2*pi*i*n/jmldatabaru));
      imag2[i]:=imag2[i]-(wham[i]*sin(2*pi*i*n/jmldatabaru));
      magnitudo2[i]:=(Sqrt(Sqr(ril2[i])+Sqr(imag2[i])))/ jmldatabaru;
    end;
  end;
end;

                        /////  L F R  //////
procedure TForm1.lfr;
begin
  series9.Clear;
  series10.Clear;
  series11.Clear;
  mlfr:=scrollbar3.Position;
  label8.caption:='ORDE = '+inttostr(scrollbar3.position);

 for i:= 0 to 99 do
  begin
    for j:= 0 to 99 do
    begin
    basis[i,j]:= 0;
  end;
    asigma[i]:= 0;
    c[i]:= 0;
    p[i]:= 0;
    outlfr[i]:= 0;
    noiselfr[i]:= 0;
  end;

  //matriks a
  for i:=1 to (mlfr+1)*2 do begin
    temp:=0;
    for j:=0 to jmldatabaru-1 do begin
      temp:=temp+power(j,i);
    end;
    asigma[i]:=temp;
  end;
  asigma[0]:=jmldatabaru;

  for i:=1 to (mlfr+1) do begin
    for j:=1 to (mlfr+1) do begin
      mat[i,j]:=asigma[i+j-2];
    end;
  end;
  invers(mlfr);

  //matriks c
  temp:=0;
  jum:= 0;
  for i:=1 to mlfr+1 do
  begin
    for j:=0 to jmldatabaru do
    begin
      jum:= temp + power(j,i-1)*input[j];
      temp:= jum;
    end;
    c[i]:= jum;
    temp:=0;
    jum:=0;
  end;

  //multiply
  temp:=0;
  jum:=0;
  for i:=1 to mlfr+1 do
  begin
    for j:=1 to mlfr+1 do
    begin
      jum:= temp + b[i,j]*c[j] ;
      temp:= jum;
    end;
    a[i-1]:= jum;
    jum:= 0;
    temp:= 0;
  end;

  //find am
  temp:=a[0];
  for i:=0 to jmldatabaru do begin
    for j:=1 to mlfr do begin
      jum:=temp+a[j]*power(i,j);
      temp:= jum;
    end;
    p[i]:=jum;
    temp:=a[0];
    series10.addXY(i/fsbaru,p[i]);
  end;

  for i:=1 to jmldatabaru do begin
    outlfr[i]:=input[i]-p[i];
    series9.addXY(i/fsbaru,outlfr[i]);
  end;

  //plot noise
  for i:=1 to jmldatabaru-1 do
  begin
    noiselfr[i]:=input[i]-outlfr[i];
    series11.AddXY(i/fsbaru,noiselfr[i]);
  end;
end;

procedure TForm1.invers(orde:integer);           //inverse matrix
var
  j: Integer;
  i,n,ll: Integer;
begin
for i := 1 to orde+1 do
begin
  for j := 1 to orde+1 do
  begin
    if i=j then
    begin
      b[i,j]:=1;
    end
    else
    begin
      b[i,j]:=0;
    end;
  end;
end;

  for j := 1 to orde+1 do
  begin
    for i := 1 to orde+1 do
    begin
      if mat[i,j]<>0 then
      begin
        t:=1/mat[j,j];  //app
        for n := 1 to orde+1 do
        begin
          mat[j,n]:=t*mat[j,n];
          b[j,n]:=t*b[j,n];
        end;
        for ll := 1 to orde+1 do
        begin
          if ll<>j then
          begin
            t:=-mat[ll,j];
            for n := 1 to orde+1 do
            begin
              mat[ll,n]:=mat[ll,n]+t*mat[j,n];
              b[ll,n]:=b[ll,n]+t*b[j,n];
            end;
          end;
        end;
      end;
      break;
    end;
  end;
end;

                   /////  M A V  /////
procedure Tform1.MAV;
begin
series12.clear;
//series13.Clear;
Mmav :=scrollbar4.position;

     for i:= 0 to 9999 do
        begin
          ymavfd[jmldatabaru +i] := ymavfd[jmldatabaru-1];
          ymavfd1[i]:= 0;
          ymavfd[i]:= 0;
          ymavbk[i]:= 0;
          ymavbk1[i]:= 0;
        end;

     for i := 0 downto -9999 do
     begin
        outlfr[i]:= input[0];
     end;

    for i:=0 to (jmldatabaru-1) do
        begin
          for k:=0 to (Mmav-1)do
              begin
                ymavfd1[i]:=ymavfd1[i]+outlfr[i-k];   //forward
              end;
           ymavfd[i]:=ymavfd1[i]/Mmav;
        end;

    for n:=0 to (jmldatabaru-1) do
        begin
            for j:=0 to (Mmav-1)do
                begin
                   ymavbk1[n]:= ymavbk1[n]+ ymavfd[n+j];  //backward
                end;
             ymavbk[n]:=ymavbk1[n]/Mmav;
             series12.addxy(n/fsbaru,ymavbk[n]); //final output plot
             //series13.AddXY(n, ymavbk[n]); //plot gabungan
        end;
end;

// WINDOWING QRS ///
procedure Tform1.window;
var
scale2, temp2, sc2, sh2, n: integer;
begin
series14.Clear;
series15.Clear;
  for i := 0 to jmldatabaru do
    begin
      wham1[i]:=0;
      wham11[i]:= 0;
      wham[i]:= 0;
    end;

sc2:= scrollbar5.Position;
sh2:= scrollbar6.Position;
scale2:= sc2 div 2;

  for n:= 0 to sc2 do
  begin
     wham1[n]:=(0.54-((0.46*cos(n*pi/scale2))));
  end;

  for n := 0 to jmldatabaru-1 do
  begin
    temp2:= (n-sh2);
    wham11[n]:= wham1[temp2];
    series14.AddXY(n,wham11[n]);
    wham[n]:= wham11[n] * input[n];
    series15.AddXY(n, wham[n]);
  end;
end;

procedure Tform1.rtorprocess;
var
rpeak, rpeak2: extended;
begin
series17.Clear;
series18.Clear;
series19.Clear;
series20.Clear;
series21.Clear;
series22.Clear;
series23.Clear;
series24.Clear;

   for i := 0 to 5000 do
   begin
     outsqr[i]:= 0;
     outddt[i]:= 0;
     y11[i]:= 0;
     y22[i]:= 0;
     yforward[i]:= 0;
     ybackward[i]:= 0;
     outp[i]:= 0;
   end;
   for i := 0 downto -5000 do
   begin
     outsqr[i]:= 0;
     outddt[i]:= 0;
     y11[i]:= 0;
     y22[i]:= 0;
     yforward[i]:= 0;
     ybackward[i]:= 0;
     outp[i]:= 0;
   end;

   for i := 0 to jmldatabaru-1 do
   begin
     outfil:=ybpf;
     outddt[i]:= ((2*outfil[i]) + outfil[i-1]- outfil[i-3]-(2*outfil[i-4]))/8;
     series17.AddXY(i, outddt[i]);
   end;

    for i :=0 to jmldatabaru-1 do
   begin
     outsqr[i]:= sqr(outddt[i]);
     series18.AddXY(i, outsqr[i]);
   end;

   ordemav:=32;
   for i := 0 to jmldatabaru-1 do
   begin
     for j:= 0 to ordemav-1 do
     begin
       y11[i]:= y11[i] + outsqr[i-j];
     end;
     ybackward[i]:= y11[i]/ordemav;
   end;
   for i := 0 to jmldatabaru-1 do
   begin
     for j:= 0 to ordemav-1 do
     begin
       y22[i]:= y22[i] +ybackward[i+j];
     end;
     yforward[i]:= y22[i]/ordemav;
     series19.AddXY(i, yforward[i]);
   end;

   maxx:= (yforward[0]);
   rpeak:= maxvalue(ymavbk);
   rpeak2:= maxvalue(yforward);

   for i := 0 to jmldatabaru-1 do
   begin
     if yforward[i]>= maxx then maxx:= yforward[i];
   end;

    for i := 0 to jmldatabaru-1 do
   begin
      lp[i]:= 0.98*lp[i-1]+(1-0.98)*maxx;
      series20.AddXY(i, lp[i]);
      ln[i]:= 0.98*ln[i-1]+(1-0.98)*0.015;
      series21.AddXY(i, ln[i]);
      thr[i]:= ln[i] + (0.05*(lp[i]-ln[i]));
      series22.AddXY(i, thr[i]);
   end;

   for i := 0 to jmldatabaru do
   begin
     if yforward[i]> thr[i] then outp[i]:= 1 else outp[i]:= 0;
     series23.AddXY(i,outp[i]);
   end;


   for i := 0 to jmldatabaru-1 do
   begin
      if ymavbk[i]>= rpeak/1.8 then
      series24.AddXY(i,ymavbk[i]);
   end;
end;

procedure Tform1.prosesdft(ndata: integer; siginp: vektor);
begin
    for i := 0 to ndata do
      begin
        mag[i]:= 0;
        re[i]:= 0;
        im[i]:= 0;
      end;

   hasildft:=dft(ndata, siginp);
    for i:=0 to ndata do begin
      re[i]:=hasildft[i,1];
      im[i]:=hasildft[i,2];
      mag[i]:=sqrt(sqr(re[i])+sqr(im[i]));
    end;
end;

end.
