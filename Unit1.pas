unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    Edit1: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Memo1: TMemo;
    Memo2: TMemo;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  replacedCount:integer;
implementation
uses comobj,word2000,math,MyIOUtils;

{$R *.dfm}


procedure ReplaceSelection2(selection:olevariant;oldText,NewText:string);
var
FindText, MatchCase, MatchWholeWord, MatchWildcards, MatchSoundsLike,
  MatchAllWordForms, bForward, Wrap, Format, ReplaceWith, Replace,
  MatchKashida, MatchDiacritics, MatchAlefHamza, MatchControl:olevariant;
begin

    matchcase := false;
    matchwholeword := true;
    matchwildcards := false;
    matchsoundslike := false;
    matchallwordforms := false;
    bForward := true;
    wrap := wdfindcontinue;
    format := false;
   // replace := true; //仅替换一次
    replace := wdReplaceAll; //替换全部
    MatchKashida:=True;
    MatchDiacritics:=True;
    MatchAlefHamza:=True;
    MatchControl:=True;

    findtext := oldText;
    replacewith :=NewText;

    selection.Find.Execute(Findtext, matchcase, matchwholeword,
    matchwildcards, matchsoundslike, matchallwordforms, bForward,
    wrap, format, replacewith, replace,MatchKashida, MatchDiacritics, MatchAlefHamza, MatchControl);

end;


procedure word_replace(const AFileName:string;AWordBeforeList,AWordAfterList:TStrings);
var
  wordapp, WordDoc, PageRange, PgphContext, lineContext: Variant;
  i,nLineCounts,nStart:integer;

begin
//  https://docs.microsoft.com/en-us/office/vba/api/word.document.activewindow
   try

    try
     wordapp:=CreateOleObject('word.Application');
     wordapp.DisplayAlerts:=false;
     wordapp.visible:=false;
    except
      VarClear(wordapp);
      showmessage('您的电脑中尚未安装好 Ms Word 软件或者您用的 Ms Word软件是绿色版，请重新安装 !');
      Exit;
    end;


   // wordapp.width:=0;
   // wordapp.height:=0;

   { wordapp.UsableHeight:=0;
    wordapp.UsableWidth:=0; }

    //载入要进行替换操作的目标文件
    WordDoc:=wordapp.documents.open(AFileName);
    wordapp.visible:=false;
  //    showmessage(wordapp.StartupPath); //c:\users\yls\appdata\roaming\microsoft\word\startup
  //  showmessage(wordapp.Creator);   //可用

  //  showmessage(wordapp.Version);  // 12.0
   // showmessage(wordapp.Application.Version);  // 12.0


   // showmessage(WordDoc.ActiveWindow.Caption);  //可用
    //showmessage(WordDoc.Creator);   //可用
   // showmessage(WordDoc.FullName);  //可用
   // showmessage(booltostr(WordDoc.HasPassword,true)); //可用
   // showmessage(booltostr(WordDoc.ReadOnly,true)); //可用

    // showmessage(WordDoc.Password);  //可用



    for i := 0 to AWordBeforeList.Count-1 do
    begin
       application.ProcessMessages;
       ReplaceSelection2(wordapp.Selection,AWordBeforeList[i],AWordAfterList[i]);
    end;

    //wordapp.Options.AllowFastSave := False;
    wordapp.documents.save(True); //修改完后进行保存操作
   // wordapp.documents.close(SaveChanges:=wdSaveChanges);//关闭
  finally
     wordapp.Quit;
     WordDoc:=Unassigned;
     wordapp:=Unassigned;
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
 wordfiles:TStrings;
 i,wordcount:integer;
begin
  replacedCount:=0; Label2.caption:='';
  Label2.font.Color:=clBlue;
  Label2.Font.size:=9;
  wordcount:=0;
  Button1.Enabled:=false; Button1.Caption:='正在替换';
  memo1.Enabled:=false; memo2.Enabled:=false;  edit1.Enabled:=false;
  wordfiles:=TStringList.Create;
  try
    if ''=trim(Edit1.Text) then
    begin
      showmessage('请填写word文件的所在位置。');
      edit1.Enabled:=true;
      Edit1.SetFocus;
      Exit;
    end;

    if not directoryExists(Edit1.Text) then
    begin
      showmessage('请填写word文件的所在正确的位置。');
      edit1.Enabled:=true;
      Edit1.SetFocus;
      Exit;
    end;



    MyIOUtils.FindFiles(Edit1.Text,wordfiles,'*.doc');
    if Memo1.Lines.Count<>Memo2.Lines.Count then
    begin
      showmessage('请确保替换前的字符串列表项与替换后的字符串列表项的个数保持一致！');
      Exit;
    end;

    if ''=trim(Memo1.Lines[Memo1.Lines.Count-1]) then
    begin
       showmessage('替换前的字符串列表最后一项不能为空！');
       Exit;
    end;

    if ''=trim(Memo2.Lines[Memo1.Lines.Count-1]) then
    begin
       showmessage('替换后的字符串列表最后一项不能为空！');
       Exit;
    end;

    wordcount:=wordfiles.Count;
    for i := 0 to wordfiles.Count-1 do
    begin
      application.ProcessMessages;
      word_replace(wordfiles[i],Memo1.Lines,Memo2.Lines);
      inc(replacedCount);
      Label2.Caption:='共 '+inttostr(wordcount)+' / 已处理：'+inttostr(replacedCount)+'  ';
    end;

    showmessage('替换完毕！');



  finally
     freeandnil(wordfiles);
     Button1.Enabled:=true; Button1.Caption:='开始替换';
     memo1.Enabled:=true; memo2.Enabled:=true;  edit1.Enabled:=true;
  end;

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
Edit1.Clear;
replacedCount:=0; Label2.caption:='';
end;

end.
